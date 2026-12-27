# Command-line demo for ARA 5201 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5201"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5201.summary(lang)
puts Ara5201.privacy_note(lang)
puts
puts "== Ideas =="
Ara5201::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5201.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5201.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5201.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5201::Task.new("venue", true), Ara5201::Task.new("cake")]
guests = [Ara5201::Guest.new("Ana", 1, true), Ara5201::Guest.new("Bob", 1)]
moments = [Ara5201::Moment.new("19:00", "arrival"), Ara5201::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5201.tasks_done(tasks)}/#{tasks.size} (#{Ara5201.progress(Ara5201.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5201.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5201.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5201.budget_share(195.5, guests.size)}"
puts Ara5201.retrospective(moments, lang)
puts Ara5201.welcome("Allyson", lang)
