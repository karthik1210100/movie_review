FactoryBot.define do
  factory :movie do
    user
    sequence(:name) { |n| "Movie #{n}" }
    released_at { Date.new(2024, 1, 1) }
  end

  factory :review do
    user
    movie
    about { "Worth watching" }
  end

  factory :user_review_comment do
    user
    review
    comment { "Agreed" }
  end
end
