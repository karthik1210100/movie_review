require "rails_helper"

RSpec.describe "Content ownership", type: :request do
  let(:owner) { create(:user) }
  let(:other_user) { create(:user) }
  let!(:movie) { create(:movie, user: owner, name: "Original") }
  let!(:review) { create(:review, movie: movie, user: owner, about: "Original") }
  let!(:comment) { create(:user_review_comment, review: review, user: owner, comment: "Original") }

  resources = {
    "movie" => {
      path: -> { movie_path(movie) },
      edit_path: -> { edit_movie_path(movie) },
      record: -> { movie }, attribute: :name, param: :movie
    },
    "review" => {
      path: -> { movie_review_path(movie, review) },
      edit_path: -> { edit_movie_review_path(movie, review) },
      record: -> { review }, attribute: :about, param: :review
    },
    "comment" => {
      path: -> { movie_review_user_review_comment_path(movie, review, comment) },
      edit_path: -> { edit_movie_review_user_review_comment_path(movie, review, comment) },
      record: -> { comment }, attribute: :comment, param: :user_review_comment
    }
  }

  resources.each do |name, config|
    describe "a #{name}" do
      let(:path) { instance_exec(&config[:path]) }
      let(:edit_path) { instance_exec(&config[:edit_path]) }
      let(:record) { instance_exec(&config[:record]) }
      let(:changes) { { config[:param] => { config[:attribute] => "Changed" } } }
      let(:value) { record.reload.public_send(config[:attribute]) }

      it "can be updated by its owner" do
        sign_in owner
        patch path, params: changes

        expect(value).to eq("Changed")
      end

      it "can be deleted by its owner" do
        sign_in owner
        delete path

        expect(record.class.exists?(record.id)).to be(false)
      end

      it "cannot be edited, updated or deleted by another user" do
        sign_in other_user

        get edit_path
        expect(response).to redirect_to(root_path)

        patch path, params: changes
        expect(response).to redirect_to(root_path)
        expect(value).to eq("Original")

        delete path
        expect(response).to redirect_to(root_path)
        expect(record.class.exists?(record.id)).to be(true)
      end

      it "returns 403 to another user's JSON request" do
        sign_in other_user
        delete path, as: :json

        expect(response).to have_http_status(:forbidden)
        expect(record.class.exists?(record.id)).to be(true)
      end

      it "sends signed-out visitors to sign in" do
        patch path, params: changes
        expect(response).to redirect_to(new_user_session_path)
        expect(value).to eq("Original")

        delete path
        expect(response).to redirect_to(new_user_session_path)
        expect(record.class.exists?(record.id)).to be(true)
      end
    end
  end

  it "does not find a review through a different movie" do
    sign_in owner

    expect { delete movie_review_path(create(:movie), review) }
      .to raise_error(ActiveRecord::RecordNotFound)
  end
end
