#!/usr/bin/ruby
# Draws jasper-helpers' README art into docs/brand/: hero, badges, link-preview card source.
require_relative "art_kit"
ArtKit.setup(ARGV[0], ARGV[1], File.expand_path("..", __dir__))
K = ArtKit

# The call on top turns into the HTML below it; a bright sweep marks the hand-off.
def motif(p)
  call = K.text_at("FiraMono-Medium", 17, 'link_to("Docs", "/docs")', left: 24, baseline: 62, fill: "#ECE7DD")
  html = K.text_at("FiraMono-Medium", 17, '<a href="/docs">Docs</a>', left: 24, baseline: 62, fill: "#DAB56E")
  call2 = K.text_at("FiraMono-Medium", 17, 'text_field(:email)', left: 24, baseline: 112, fill: "#ECE7DD")
  html2 = K.text_at("FiraMono-Medium", 15, '<input type="text" name="email" id="email"/>', left: 24, baseline: 112, fill: "#DAB56E")
  <<-M
<g transform="translate(0 30)">
  <rect width="480" height="150" rx="14" fill="#{p[:ink]}" stroke="#{p[:edge]}" stroke-width="1.5"/>
  <rect x="0" y="0" width="480" height="150" rx="14" fill="none"/>
  <g class="before">#{call}#{call2}</g>
  <g class="after">#{html}#{html2}</g>
  <rect x="0" y="34" width="14" height="96" rx="7" fill="#{p[:accent]}" class="sweep" opacity="0"/>
</g>
<g transform="translate(0 210)">
  <rect width="480" height="96" rx="14" fill="#{p[:panel]}" stroke="#{p[:edge]}" stroke-width="1.5"/>
  <rect x="24" y="22" width="150" height="26" rx="6" fill="#{p[:track]}" stroke="#{p[:edge]}"/>
  #{K.text_at("FiraSans-Medium", 15, "ada@example.com", left: 34, baseline: 41, fill: p[:text])}
  <rect x="190" y="22" width="76" height="26" rx="13" fill="#{p[:accent]}"/>
  #{K.text_at("FiraSans-SemiBold", 14, "Docs", left: 228, baseline: 40, fill: p[:ground], anchor: :middle)}
  #{K.text_at("FiraMono-Medium", 12, "RENDERED BY THE BROWSER", left: 24, baseline: 78, fill: p[:muted], tracking: 0.1)}
</g>
  M
end

CSS = <<-CSS
  .before { animation: out 7s ease-in-out .6s infinite; }
  .after { opacity: 0; animation: into 7s ease-in-out .6s infinite; }
  .sweep { animation: sweep 7s ease-in-out .6s infinite; }
  @keyframes out { 0%, 40% { opacity: 1; } 50%, 90% { opacity: 0; } 100% { opacity: 1; } }
  @keyframes into { 0%, 40% { opacity: 0; } 50%, 90% { opacity: 1; } 100% { opacity: 0; } }
  @keyframes sweep { 0%, 38% { opacity: 0; transform: translateX(0); } 45% { opacity: .9; } 55% { opacity: 0; transform: translateX(466px); } 100% { opacity: 0; } }
CSS

ArtKit::PALETTES.each do |mode, p|
  body = K.ground(p, 1280, 440) +
    K.hero_text(p, name: "Jasper Helpers", kicker: "Crystal shard  /  HTML helpers", headline: ["Write Crystal.", "Get clean HTML."],
                subline: ["Links, forms, inputs and Markdown", "for your views."]) +
    %(<g transform="translate(700 50)">#{motif(p)}</g>)
  K.write("hero-#{mode}.svg", K.svg(1280, 440, "Jasper Helpers",
    "A Crystal helper call such as link_to turns into the HTML anchor tag it writes, then a text field call turns into an input tag.", CSS, body))
  K.write("badges-#{mode}.svg", K.badge_row(p, [["language", "Crystal"], ["output", "HTML"], ["markdown", "markd"], ["license", "MIT"]],
    "Jasper Helpers facts", "Crystal shard, HTML output, Markdown through markd, MIT license."))
end
K.write("social.svg", K.social(ArtKit::PALETTES["dark"], name: "Jasper Helpers", line1: "Write Crystal.", line2: "Get clean HTML.", motif: motif(ArtKit::PALETTES["dark"])))
