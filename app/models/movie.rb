class Movie < ApplicationRecord
  acts_as_taggable_on :tags

  TRAILER_EMBED_URL = %r{\Ahttps://www\.youtube\.com/embed/[\w-]+\z}

  belongs_to :user
  has_many :movie_ratings, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_one_attached :avatar, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  validates :trailer_url, format: { with: TRAILER_EMBED_URL, message: "must be a YouTube video link" },
                          allow_blank: true, if: :will_save_change_to_trailer_url?

  scope :name_search, ->(query) { where("LOWER(name) LIKE ?", "%#{query.downcase}%") if query.present? }
  scope :movie_filter, ->(start_date = Date.yesterday, end_date = Date.today) { where(released_at: start_date..end_date) }

  before_validation :normalize_tags, :normalize_trailer_url

  %w[recent popular].each do |filter_type|
    scope "#{filter_type}_movies", -> {
      case filter_type
      when 'recent' then order(released_at: :desc)
      when 'popular' then order(average_rating: :desc)
      end
    }
  end

  def group_by_rating
    movie_ratings.group(:rating).count
  end

  # Rows saved before the format validation may still hold unsafe URLs.
  def embeddable_trailer?
    trailer_url.to_s.match?(TRAILER_EMBED_URL)
  end

  private

  def normalize_trailer_url
    return if trailer_url.blank?

    video_id = extract_youtube_id(trailer_url)
    self.trailer_url = "https://www.youtube.com/embed/#{video_id}" if video_id.present?
  end

  def extract_youtube_id(url)
    uri = URI.parse(url.strip)

    case uri.host
    when /youtu\.be/ then uri.path.delete_prefix("/")
    when /youtube\.com/
      uri.path[%r{\A/(?:embed|shorts|live)/([\w-]+)}, 1] || CGI.parse(uri.query.to_s)['v'].first
    end
  rescue URI::InvalidURIError
    nil
  end

  def normalize_tags
    self.tag_list = case tag_list
                    when Array then tag_list.map(&:strip).reject(&:blank?)
                    when String then tag_list.split(',').map(&:strip).reject(&:blank?)
                    else tag_list
                    end
  end

  %w[highest lowest average].each do |stat|
    define_method("#{stat}_rating") do
      movie_ratings.send("#{stat}", :rating)
    end
  end

  def average_rating
    self[:average_rating]
  end
end
