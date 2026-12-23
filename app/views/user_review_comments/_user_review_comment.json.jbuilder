json.extract! user_review_comment, :id, :comment, :review_id, :created_at, :updated_at
json.url movie_review_user_review_comment_url(@movie, @review, user_review_comment, format: :json)
