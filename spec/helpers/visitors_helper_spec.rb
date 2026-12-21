# frozen_string_literal: true

require 'rails_helper'

RSpec.describe VisitorsHelper do
  describe '#weekend_label' do
    it { expect(helper.weekend_label(Date.new(2027, 1, 16))).to eq('16-17 janvier') }
    it { expect(helper.weekend_label(Date.new(2027, 5, 1))).to eq('1er-2 mai') }
    it { expect(helper.weekend_label(Date.new(2027, 7, 31))).to eq('31 juil. – 1er août') }
  end
end
