FactoryBot.define do
  factory :task do
    content { "Do laundry" }
    description { "Wash and dry clothes" }
    priority { 1 }
    due_date { nil }
    completed_at { nil }
    user
    project { nil }
  end
end
