require "rails_helper"

RSpec.describe "Review and comment pages", type: :request do
  let(:user) { create(:user) }
  let(:movie) { create(:movie, user: user, name: "Arrival") }
  let(:review) { create(:review, movie: movie, user: user, about: "Quiet and clever") }
  let!(:comment) { create(:user_review_comment, review: review, user: user, comment: "Loved the ending") }

  before { sign_in user }

  it "lists only the movie's own reviews" do
    create(:review, about: "About another movie")

    get movie_reviews_path(movie)

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Quiet and clever", movie_review_path(movie, review))
    expect(response.body).not_to include("About another movie")
  end

  it "lists only the review's own comments" do
    create(:user_review_comment, comment: "About another review")

    get movie_review_user_review_comments_path(movie, review)

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Loved the ending")
    expect(response.body).not_to include("About another review")
  end

  it "shows a review and a comment" do
    get movie_review_path(movie, review)
    expect(response).to have_http_status(:ok)

    get movie_review_user_review_comment_path(movie, review, comment)
    expect(response).to have_http_status(:ok)
    expect(response.body).to include(edit_movie_review_user_review_comment_path(movie, review, comment))
  end

  it "shows the new review and new comment forms" do
    get new_movie_review_path(movie)
    expect(response).to have_http_status(:ok)

    get new_movie_review_user_review_comment_path(movie, review)
    expect(response).to have_http_status(:ok)
  end

  it "creates a review and a comment through JSON" do
    post movie_reviews_path(movie), params: { review: { about: "Great" } }, as: :json
    expect(response).to have_http_status(:created)
    expect(response.location).to eq(movie_review_url(movie, Review.last))

    post movie_review_user_review_comments_path(movie, review),
         params: { user_review_comment: { comment: "Agreed" } }, as: :json
    expect(response).to have_http_status(:created)
    expect(response.parsed_body["comment"]).to eq("Agreed")
  end
end
