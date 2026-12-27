# Command-line demo for ARA 5491 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5491"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5491.summary(lang)
puts Ara5491.privacy_note(lang)
puts
puts "== Ideas =="
Ara5491::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5491.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5491.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5491.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5491::Task.new("venue", true), Ara5491::Task.new("cake")]
guests = [Ara5491::Guest.new("Ana", 1, true), Ara5491::Guest.new("Bob", 1)]
moments = [Ara5491::Moment.new("19:00", "arrival"), Ara5491::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5491.tasks_done(tasks)}/#{tasks.size} (#{Ara5491.progress(Ara5491.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5491.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5491.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5491.budget_share(195.5, guests.size)}"
puts Ara5491.retrospective(moments, lang)
puts Ara5491.welcome("Allyson", lang)
