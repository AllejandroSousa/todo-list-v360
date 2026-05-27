FactoryBot.define do
  factory :project do
    name { "My Project" }
    color { "#ff0000" }
    user
  end
end
