# Command-line demo for ARA 5631 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5631"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5631.summary(lang)
puts Ara5631.privacy_note(lang)
puts
puts "== Ideas =="
Ara5631::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5631.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5631.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5631.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5631::Task.new("venue", true), Ara5631::Task.new("cake")]
guests = [Ara5631::Guest.new("Ana", 1, true), Ara5631::Guest.new("Bob", 1)]
moments = [Ara5631::Moment.new("19:00", "arrival"), Ara5631::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5631.tasks_done(tasks)}/#{tasks.size} (#{Ara5631.progress(Ara5631.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5631.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5631.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5631.budget_share(195.5, guests.size)}"
puts Ara5631.retrospective(moments, lang)
puts Ara5631.welcome("Allyson", lang)
