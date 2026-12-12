# frozen_string_literal: true

FactoryBot.define do
  factory :club_event do
    title { 'Soirée du club' }
    category { 'Soirée' }
    location { 'Gymnase Riquet' }
    starts_at { 5.days.from_now }
  end

  factory :club_announcement do
    title { 'Fermeture du gymnase' }
    body { 'Le gymnase est fermé jeudi prochain.' }
  end
end
