json.extract! review, :id, :about, :movie_id, :created_at, :updated_at
json.url movie_review_url(review.movie, review, format: :json)
