require "rails_helper"

RSpec.describe Movie do
  embed_url = "https://www.youtube.com/embed/dQw4w9WgXcQ"

  describe "trailer_url" do
    [
      "https://www.youtube.com/watch?v=dQw4w9WgXcQ",
      "https://youtu.be/dQw4w9WgXcQ",
      "https://www.youtube.com/shorts/dQw4w9WgXcQ",
      embed_url
    ].each do |url|
      it "stores #{url} as an embed link" do
        expect(create(:movie, trailer_url: url).trailer_url).to eq(embed_url)
      end
    end

    [ "javascript:alert(1)", "https://example.com/video", "not a url" ].each do |url|
      it "rejects #{url}" do
        movie = build(:movie, trailer_url: url)

        expect(movie).not_to be_valid
        expect(movie.errors[:trailer_url]).to include("must be a YouTube video link")
      end
    end

    it "can be blank" do
      expect(build(:movie, trailer_url: "")).to be_valid
    end

    it "does not embed an unsafe link saved before validation existed" do
      movie = create(:movie)
      movie.update_columns(trailer_url: "javascript:alert(1)")

      expect(movie).not_to be_embeddable_trailer
      expect(movie).to be_valid
    end
  end

  it "deletes its reviews and their comments" do
    comment = create(:user_review_comment)

    expect { comment.review.movie.destroy }
      .to change(Review, :count).by(-1)
      .and change(UserReviewComment, :count).by(-1)
  end
end
