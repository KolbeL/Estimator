# Download TestFlight crash reports for the app from App Store Connect.
# Usage (with fastlane's Ruby on PATH): ruby scripts/asc_crash_logs.rb [output_dir]
# Needs fastlane/asc/AuthKey_<KEY_ID>.p8 and fastlane/asc/issuer_id.txt (both git-ignored).
require 'spaceship'

KEY_ID = "34R38SS655"
BUNDLE_ID = "com.sodamoney.quickprojectestimator"
dir = File.expand_path("../fastlane/asc", __dir__)
out = ARGV[0] || "."

Spaceship::ConnectAPI.token = Spaceship::ConnectAPI::Token.create(
  key_id: KEY_ID,
  issuer_id: File.read("#{dir}/issuer_id.txt").strip,
  key: File.read("#{dir}/AuthKey_#{KEY_ID}.p8")
)
client = Spaceship::ConnectAPI.tunes_request_client
app = Spaceship::ConnectAPI::App.find(BUNDLE_ID)
subs = client.get("v1/apps/#{app.id}/betaFeedbackCrashSubmissions", { limit: 50 }).body["data"]
puts "#{subs.size} crash submission(s)"
subs.each_with_index do |s, i|
  a = s["attributes"]
  puts "#{i}: #{a['createdDate']} #{a['deviceModel']} iOS #{a['osVersion']} #{a['comment']}"
  log = client.get("v1/betaFeedbackCrashSubmissions/#{s['id']}/crashLog").body["data"]["attributes"]["logText"]
  File.write(File.join(out, "crash#{i}.txt"), log)
end
