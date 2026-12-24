require "rails_helper"

RSpec.describe "Movie ratings", type: :request do
  let(:movie) { create(:movie) }

  def rate(value)
    post movie_rating_movie_path(movie), params: { movie: { rating: value } }
  end

  before { sign_in create(:user) }

  it "saves a first rating, then updates it" do
    rate(4)
    expect(flash[:notice]).to eq("Rated successfully.")

    rate(2)
    expect(flash[:notice]).to eq("Rating updated.")
    expect(movie.movie_ratings.pluck(:rating)).to eq([ 2 ])
    expect(movie.reload[:average_rating]).to eq(2.0)
  end

  [ "", "0", "6", "999", "3.5", "abc" ].each do |value|
    it "rejects #{value.inspect}" do
      expect { rate(value) }.not_to change(MovieRating, :count)

      expect(response).to redirect_to(movie_path(movie))
      expect(flash[:alert]).to eq("Choose a rating from 1 to 5.")
    end
  end
end
