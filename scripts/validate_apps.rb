#!/usr/bin/env ruby
# Validates every _apps/*.md file. Run: ruby scripts/validate_apps.rb
# Exits non-zero and prints every problem if anything is wrong.
# Uses only the Ruby standard library so it works anywhere Ruby does.
require "yaml"
require "date"

ROOT = File.expand_path("..", __dir__)
APPS_DIR = File.join(ROOT, "_apps")
TAXONOMIES = YAML.safe_load_file(File.join(ROOT, "_data", "taxonomies.yml"))
CATEGORIES = TAXONOMIES.fetch("categories").map { |c| c["label"] }
AGE_GROUPS = TAXONOMIES.fetch("age_groups").map { |a| a["slug"] }
PRICING    = TAXONOMIES.fetch("pricing").map { |p| p["slug"] }
REQUIRED   = %w[title description categories age_groups pricing].freeze

errors = []
warnings = []
seen_titles = {}
seen_packages = {}
seen_play_urls = {}

extract_front_matter = lambda do |path|
  raw = File.read(path)
  unless raw.start_with?("---")
    errors << "#{path}: file must start with YAML front matter (---)"
    next nil
  end
  parts = raw.split(/^---\s*$/, 3)
  begin
    doc = YAML.safe_load(parts[1].to_s)
  rescue Psych::Exception => e
    errors << "#{path}: invalid YAML — #{e.message.lines.first.to_s.strip}"
    next nil
  end
  unless doc.is_a?(Hash)
    errors << "#{path}: front matter must be a YAML mapping"
    next nil
  end
  body = parts[2].to_s.strip
  warnings << "#{path}: body (long description) is empty" if body.empty?
  doc
end

check_list = lambda do |path, field, value, allowed|
  unless value.is_a?(Array) && !value.empty?
    errors << "#{path}: `#{field}` must be a non-empty list"
    next
  end
  value.each do |v|
    errors << "#{path}: `#{field}` value #{v.inspect} is not one of: #{allowed.join(', ')}" unless allowed.include?(v.to_s)
  end
end

Dir.glob(File.join(APPS_DIR, "*.md")).sort.each do |path|
  rel = path.sub("#{ROOT}/", "")
  slug = File.basename(path, ".md")
  errors << "#{rel}: filename must be kebab-case slug" unless slug =~ /\A[a-z0-9]+(-[a-z0-9]+)*\z/
  doc = extract_front_matter.call(path)
  next unless doc

  REQUIRED.each { |f| errors << "#{rel}: missing required field `#{f}`" if doc[f].nil? || (doc[f].is_a?(String) && doc[f].strip.empty?) }

  check_list.call(rel, "categories", doc["categories"], CATEGORIES)
  check_list.call(rel, "age_groups", doc["age_groups"]&.map(&:to_s), AGE_GROUPS)
  errors << "#{rel}: `pricing` must be one of #{PRICING.join(', ')} (got #{doc['pricing'].inspect})" if doc["pricing"] && !PRICING.include?(doc["pricing"].to_s)

  if doc["title"]
    key = doc["title"].downcase.strip
    errors << "#{rel}: duplicate title #{doc['title'].inspect} (also in #{seen_titles[key]})" if seen_titles.key?(key)
    seen_titles[key] = rel
  end

  # Ads policy: ad-free, or ads removable via an in-app purchase.
  # Paid apps that show ads are never listed.
  if doc["ads"] == true
    if doc["pricing"].to_s == "paid"
      errors << "#{rel}: paid apps that show ads are never listed (`ads: true` with `pricing: paid`)"
    end
    unless doc["price_note"].to_s.downcase.include?("ads")
      errors << "#{rel}: `price_note` must explain the ads (e.g. 'In-app purchases remove ads') when `ads: true`"
    end
  elsif doc["ads"] != false
    errors << "#{rel}: `ads` must be true or false (got #{doc['ads'].inspect}) — false means the app is ad-free"
  end

  if doc["play_store_url"]
    url = doc["play_store_url"].to_s
    unless url =~ %r{\Ahttps://play\.google\.com/store/apps/details\?id=[\w.]+}
      errors << "#{rel}: `play_store_url` must be a Google Play details URL, e.g. https://play.google.com/store/apps/details?id=com.example.app"
    end
    errors << "#{rel}: duplicate play_store_url #{url} (also in #{seen_play_urls[url]})" if seen_play_urls.key?(url)
    seen_play_urls[url] = rel
  end

  if doc["package_id"]
    errors << "#{rel}: duplicate package_id #{doc['package_id']} (also in #{seen_packages[doc['package_id']]})" if seen_packages.key?(doc["package_id"])
    seen_packages[doc["package_id"]] = rel
  end

  icon = doc["icon"]
  if icon && icon.to_s.include?("://")
    errors << "#{rel}: `icon` must be a local file under assets/icons/ — hotlinking Play CDN URLs causes HTTP 429 errors"
  end
  if icon && !icon.to_s.include?("://")
    icon_path = File.join(ROOT, icon.to_s.sub(%r{\A/}, ""))
    errors << "#{rel}: icon file not found: #{icon} (add it under assets/icons/ or use an https URL)" unless File.exist?(icon_path)
  end
  warnings << "#{rel}: no `icon` — a letter tile will be shown instead" if icon.nil?

  reviews = doc["reviews"]
  if reviews
    unless reviews.is_a?(Array)
      errors << "#{rel}: `reviews` must be a list"
    else
      reviews.each_with_index do |r, i|
        if r.is_a?(Hash)
          errors << "#{rel}: reviews[#{i}] needs a `text` field" if r["text"].to_s.strip.empty?
          unless %w[parent kid].include?(r["type"].to_s)
            errors << "#{rel}: reviews[#{i}] must have `type: parent` or `type: kid` (got #{r['type'].inspect})"
          end
        elsif r.is_a?(String) && !r.strip.empty?
          warnings << "#{rel}: reviews[#{i}] is untyped plain text (treated as a parent review) — prefer {type: parent, text: ...}"
        else
          errors << "#{rel}: reviews[#{i}] must be a {type:, text:, author:} mapping"
        end
      end
    end
  end

  if doc["listed_on"]
    begin
      Date.parse(doc["listed_on"].to_s)
    rescue Date::Error
      errors << "#{rel}: `listed_on` must be a date like 2026-01-31"
    end
  end
end

warnings.each { |w| puts "warning: #{w}" }
if errors.empty?
  puts "OK: all app files are valid (#{Dir.glob(File.join(APPS_DIR, '*.md')).size} apps)"
else
  errors.each { |e| puts "error: #{e}" }
  puts "#{errors.size} error(s) found"
  exit 1
end
