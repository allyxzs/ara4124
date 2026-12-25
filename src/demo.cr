# Command-line demo for ARA 4124 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4124"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4124.summary(lang)
puts Ara4124.privacy_note(lang)
puts
puts "== Ideas =="
Ara4124::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4124.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4124.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4124.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4124::Task.new("venue", true), Ara4124::Task.new("cake")]
guests = [Ara4124::Guest.new("Ana", 1, true), Ara4124::Guest.new("Bob", 1)]
moments = [Ara4124::Moment.new("19:00", "arrival"), Ara4124::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4124.tasks_done(tasks)}/#{tasks.size} (#{Ara4124.progress(Ara4124.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4124.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4124.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4124.budget_share(195.5, guests.size)}"
puts Ara4124.retrospective(moments, lang)
puts Ara4124.welcome("Allyson", lang)
