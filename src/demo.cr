# Command-line demo for ARA 5515 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5515"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5515.summary(lang)
puts Ara5515.privacy_note(lang)
puts
puts "== Ideas =="
Ara5515::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5515.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5515.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5515.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5515::Task.new("venue", true), Ara5515::Task.new("cake")]
guests = [Ara5515::Guest.new("Ana", 1, true), Ara5515::Guest.new("Bob", 1)]
moments = [Ara5515::Moment.new("19:00", "arrival"), Ara5515::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5515.tasks_done(tasks)}/#{tasks.size} (#{Ara5515.progress(Ara5515.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5515.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5515.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5515.budget_share(195.5, guests.size)}"
puts Ara5515.retrospective(moments, lang)
puts Ara5515.welcome("Allyson", lang)
