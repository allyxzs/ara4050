# Command-line demo for ARA 4050 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4050"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4050.summary(lang)
puts Ara4050.privacy_note(lang)
puts
puts "== Ideas =="
Ara4050::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4050.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4050.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4050.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4050::Task.new("venue", true), Ara4050::Task.new("cake")]
guests = [Ara4050::Guest.new("Ana", 1, true), Ara4050::Guest.new("Bob", 1)]
moments = [Ara4050::Moment.new("19:00", "arrival"), Ara4050::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4050.tasks_done(tasks)}/#{tasks.size} (#{Ara4050.progress(Ara4050.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4050.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4050.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4050.budget_share(195.5, guests.size)}"
puts Ara4050.retrospective(moments, lang)
puts Ara4050.welcome("Allyson", lang)
