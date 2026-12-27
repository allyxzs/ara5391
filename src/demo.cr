# Command-line demo for ARA 5391 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5391"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5391.summary(lang)
puts Ara5391.privacy_note(lang)
puts
puts "== Ideas =="
Ara5391::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5391.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5391.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5391.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5391::Task.new("venue", true), Ara5391::Task.new("cake")]
guests = [Ara5391::Guest.new("Ana", 1, true), Ara5391::Guest.new("Bob", 1)]
moments = [Ara5391::Moment.new("19:00", "arrival"), Ara5391::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5391.tasks_done(tasks)}/#{tasks.size} (#{Ara5391.progress(Ara5391.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5391.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5391.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5391.budget_share(195.5, guests.size)}"
puts Ara5391.retrospective(moments, lang)
puts Ara5391.welcome("Allyson", lang)
