class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_movie
  before_action :set_review, only: %i[show edit update destroy]
  before_action :authorize_review, only: %i[edit update destroy]

  def index
    @reviews = @movie.reviews
  end

  def show
  end

  def new
    @review = @movie.reviews.new
  end

  def edit
  end

  def create
    @review = @movie.reviews.new(review_params)
    @review.user = current_user

    respond_to do |format|
      if @review.save
        handle_success(format, :created, "Review created.")
      else
        handle_error(format, :new)
      end
    end
  end

  def update
    respond_to do |format|
      if @review.update(review_params)
        handle_success(format, :ok, "Review updated.")
      else
        handle_error(format, :edit)
      end
    end
  end

  def destroy
    @review.destroy
    respond_to do |format|
      format.html { redirect_to [ @movie ], notice: "Review destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def handle_success(format, status, notice)
    format.html { redirect_to [ @movie ], notice: notice }
    format.json { render :show, status: status, location: [ @movie, @review ] }
  end

  def handle_error(format, render_action)
    format.html { render render_action, status: :unprocessable_content }
    format.json { render json: @review.errors, status: :unprocessable_content }
  end

  def set_review
    @review = @movie.reviews.find(params[:id])
  end

  def authorize_review
    authorize! action_name.to_sym, @review
  end

  def set_movie
    @movie = Movie.find(params[:movie_id])
  end

  def review_params
    params.require(:review).permit(:about)
  end
end
