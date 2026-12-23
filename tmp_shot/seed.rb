# Invented films and sample accounts, for the README screenshot only.
require "tempfile"
pw = "password123"
me, *others = %w[demo asha ravi meena].map { |n| User.create!(email: "#{n}@example.com", password: pw, first_name: n.capitalize) }
art = {
  "The Last Lighthouse" => ["#0b2545", "#f4a259", '<circle cx="450" cy="150" r="60" fill="B"/><path d="M280 400 L300 140 h40 L360 400Z" fill="#fff"/><path d="M320 130 L600 60 V200Z" fill="B" opacity=".45"/>', "2023-05-12", "Drama, Mystery", [5,4,5,4]],
  "Orbit of Glass" => ["#1b1035", "#8ecae6", '<circle cx="300" cy="200" r="90" fill="B"/><ellipse cx="300" cy="200" rx="190" ry="40" fill="none" stroke="#fff" stroke-width="8" transform="rotate(-18 300 200)"/>', "2024-02-09", "Sci-Fi", [5,5,4]],
  "Monsoon Express" => ["#14532d", "#fde047", '<path d="M0 300 h600 v12 h-600z" fill="#fff"/><rect x="90" y="190" width="420" height="100" rx="20" fill="B"/><g fill="#14532d"><rect x="120" y="215" width="70" height="35"/><rect x="215" y="215" width="70" height="35"/><rect x="310" y="215" width="70" height="35"/><rect x="405" y="215" width="70" height="35"/></g>', "2022-08-19", "Comedy, Family", [4,4,3]],
  "Paper Mountains" => ["#fb923c", "#7c2d12", '<path d="M0 400 L180 140 L330 400Z" fill="B"/><path d="M200 400 L400 90 L600 400Z" fill="B" opacity=".75"/><circle cx="110" cy="90" r="40" fill="#fff"/>', "2021-11-05", "Adventure", [4,3,4]],
  "Midnight at Platform 9" => ["#111827", "#f43f5e", '<circle cx="300" cy="190" r="110" fill="#fff"/><path d="M300 190 V105 M300 190 L350 215" stroke="B" stroke-width="12" stroke-linecap="round"/>', "2023-10-27", "Thriller", [3,4,3]],
  "A Garden for Two" => ["#fdf2f8", "#be185d", '<path d="M300 400 V210" stroke="#166534" stroke-width="14"/><g fill="B"><circle cx="300" cy="120" r="45"/><circle cx="245" cy="165" r="45"/><circle cx="355" cy="165" r="45"/><circle cx="268" cy="215" r="45"/><circle cx="332" cy="215" r="45"/></g><circle cx="300" cy="172" r="30" fill="#fde047"/>', "2020-02-14", "Romance", [3,3,4]]
}
art.each do |name, (bg, fg, shapes, date, tags, stars)|
  svg = %(<svg xmlns="http://www.w3.org/2000/svg" width="600" height="400"><rect width="600" height="400" fill="#{bg}"/>#{shapes.gsub('"B"', %("#{fg}"))}</svg>)
  File.write("/tmp/p.svg", svg); system("rsvg-convert /tmp/p.svg -o /tmp/p.png") or abort "svg"
  m = Movie.new(name: name, released_at: date, user: me, tag_list: tags)
  m.avatar.attach(io: StringIO.new(File.binread("/tmp/p.png")), filename: "poster.png", content_type: "image/png")
  m.save!
  stars.each_with_index { |s, i| m.movie_ratings.create!(user: [me, *others][i], rating: s) }
  m.update_columns(average_rating: m.movie_ratings.average(:rating))
end
m = Movie.find_by!(name: "The Last Lighthouse")
r = m.reviews.create!(user: others[0], about: "Slow to start, but the final act is worth the wait.")
m.reviews.create!(user: me, about: "Beautiful camera work and a great score.")
r.user_review_comments.create!(user: others[1], comment: "Agreed, that ending stayed with me.")
