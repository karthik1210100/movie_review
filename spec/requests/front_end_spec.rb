require 'rails_helper'

RSpec.describe "Front end", type: :request do
  # A single import that isn't pinned stops application.js from loading, which
  # takes Turbo, the star rating and the delete confirmations down with it.
  it "only imports modules that the importmap pins" do
    imports = Rails.root.join("app/javascript/application.js").read.scan(/^import "([^"]+)"/).flatten
    pins = JSON.parse(Rails.application.importmap.to_json(resolver: ApplicationController.helpers))["imports"].keys

    expect(imports).to include("@hotwired/turbo-rails")
    expect(imports - pins).to be_empty
  end

  describe "signing out" do
    before { sign_in create(:user) }

    it "works with DELETE" do
      delete destroy_user_session_path

      expect(response).to have_http_status(:see_other)
      get movies_path
      expect(response).to redirect_to(new_user_session_path)
    end

    it "isn't possible with a plain link" do
      expect { get "/users/sign_out" }.to raise_error(ActionController::RoutingError)
    end
  end

  it "asks for confirmation before deleting a movie" do
    user = create(:user)
    movie = create(:movie, user: user)
    sign_in user

    get movie_path(movie)

    expect(response.body).to match(/<form[^>]+data-turbo-confirm="Are you sure\?"[^>]+action="#{movie_path(movie)}"/)
  end
end
