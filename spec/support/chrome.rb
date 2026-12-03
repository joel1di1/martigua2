# frozen_string_literal: true

# chromedriver raises UnknownError "Node with given id does not belong to the document" when a page
# swap lands mid-lookup. Capybara only retries stale-element errors, so retry this exact message too
# (the node was never acted on, so retrying a click or a fill is safe). Other UnknownErrors still fail fast.
module RetryDetachedNode
  DETACHED_NODE = 'Node with given id does not belong to the document'

  def catch_error?(error, errors = nil)
    super || (error.is_a?(Selenium::WebDriver::Error::UnknownError) && error.message.include?(DETACHED_NODE))
  end
end
Capybara::Node::Base.prepend(RetryDetachedNode)

# Chrome 158+ rejects origin: '*' in Storage.clearDataForOrigin (teamcapybara/capybara#2865).
# shortcut: remove once capybara > 3.40.0 ships with PR #2868
Capybara::Selenium::Driver::ChromeDriver.prepend(Module.new do
  def reset!
    origin = current_origin if @browser
    super
  rescue Selenium::WebDriver::Error::InvalidArgumentError => e
    raise unless e.message.include?('* is not a valid URL')

    execute_cdp('Network.clearBrowserCookies')
    return unless origin && clear_all_storage?

    execute_cdp('Storage.clearDataForOrigin', origin:, storageTypes: 'local_storage')
  end

  private

  def current_origin
    origin = Addressable::URI.parse(current_url)&.origin
    origin if origin&.start_with?('http')
  rescue Selenium::WebDriver::Error::WebDriverError
    nil
  end
end)

RSpec.configure do |_config|
  Capybara.register_driver :selenium_chrome do |app|
    options = Selenium::WebDriver::Chrome::Options.new

    options.add_argument('--headless') if ENV['SHOW_BROWSER'].blank?
    options.add_argument('--disable-gpu')
    options.add_argument('--disable-search-engine-choice-screen')
    options.add_argument('--window-size=1280,800')

    Capybara::Selenium::Driver.new(app, browser: :chrome, options:)
  end

  Capybara.javascript_driver = :selenium_chrome
end
