# frozen_string_literal: true

class FixMartiguaClubName < ActiveRecord::Migration[8.1]
  def up
    safety_assured do
      execute "UPDATE clubs SET name = REPLACE(name, 'Martigua SLC', 'Martigua SCL') WHERE name LIKE '%Martigua SLC%'"
    end
  end

  def down; end
end
