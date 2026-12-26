# Command-line demo for ARA 4353 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4353"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4353.summary(lang)
puts Ara4353.privacy_note(lang)
puts
puts "== Ideas =="
Ara4353::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4353.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4353.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4353.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4353::Task.new("venue", true), Ara4353::Task.new("cake")]
guests = [Ara4353::Guest.new("Ana", 1, true), Ara4353::Guest.new("Bob", 1)]
moments = [Ara4353::Moment.new("19:00", "arrival"), Ara4353::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4353.tasks_done(tasks)}/#{tasks.size} (#{Ara4353.progress(Ara4353.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4353.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4353.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4353.budget_share(195.5, guests.size)}"
puts Ara4353.retrospective(moments, lang)
puts Ara4353.welcome("Allyson", lang)
