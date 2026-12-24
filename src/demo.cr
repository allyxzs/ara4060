# Command-line demo for ARA 4060 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4060"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4060.summary(lang)
puts Ara4060.privacy_note(lang)
puts
puts "== Ideas =="
Ara4060::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4060.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4060.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4060.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4060::Task.new("venue", true), Ara4060::Task.new("cake")]
guests = [Ara4060::Guest.new("Ana", 1, true), Ara4060::Guest.new("Bob", 1)]
moments = [Ara4060::Moment.new("19:00", "arrival"), Ara4060::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4060.tasks_done(tasks)}/#{tasks.size} (#{Ara4060.progress(Ara4060.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4060.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4060.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4060.budget_share(195.5, guests.size)}"
puts Ara4060.retrospective(moments, lang)
puts Ara4060.welcome("Allyson", lang)
