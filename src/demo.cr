# Command-line demo for ARA 4446 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4446"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4446.summary(lang)
puts Ara4446.privacy_note(lang)
puts
puts "== Ideas =="
Ara4446::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4446.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4446.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4446.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4446::Task.new("venue", true), Ara4446::Task.new("cake")]
guests = [Ara4446::Guest.new("Ana", 1, true), Ara4446::Guest.new("Bob", 1)]
moments = [Ara4446::Moment.new("19:00", "arrival"), Ara4446::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4446.tasks_done(tasks)}/#{tasks.size} (#{Ara4446.progress(Ara4446.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4446.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4446.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4446.budget_share(195.5, guests.size)}"
puts Ara4446.retrospective(moments, lang)
puts Ara4446.welcome("Allyson", lang)
