FactoryBot.define do
  factory :task_activity do
    task { nil }
    user { nil }
    action_name { "MyString" }
    metadata { "" }
  end
end
