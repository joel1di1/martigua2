# frozen_string_literal: true

require 'kramdown'
require 'yaml'

class EditorialContent
  CONTENT_ROOT = Rails.root.join('content')
  FRONTMATTER_RE = /\A---\s*\n(.*?)\n---\s*\n?(.*)\z/m

  Document = Struct.new(:data, :body, :html, keyword_init: true) do
    delegate :[], to: :data
  end

  class << self
    def load(name)
      parse_file(CONTENT_ROOT.join("#{name}.md"))
    end

    def products
      Dir.glob(CONTENT_ROOT.join('boutique/*.md'))
         .map { |path| parse_file(Pathname.new(path)) }
         .reject { |doc| doc[:available] == false }
         .sort_by { |doc| doc[:order].to_i }
    end

    def find_product(slug)
      products.find { |doc| doc[:slug] == slug.to_s }
    end

    def render_markdown(text)
      return '' if text.blank?

      Kramdown::Document.new(text.to_s).to_html
    end

    private

    def parse_file(path)
      raw = File.read(path)
      if (match = raw.match(FRONTMATTER_RE))
        frontmatter = YAML.safe_load(match[1], permitted_classes: [Date, Time]) || {}
        body = match[2].strip
      else
        frontmatter = {}
        body = raw.strip
      end

      Document.new(
        data: frontmatter.with_indifferent_access,
        body:,
        html: render_markdown(body)
      )
    end
  end
end
