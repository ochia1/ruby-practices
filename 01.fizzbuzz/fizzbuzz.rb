(1..20).each do |n|
  if n % 3 == 0
    if n % 5 == 0
      puts 'FizzBuzz'
    else
      puts 'Fizz'
    end
  elsif n % 5 == 0
    puts 'Buzz'
  else
    puts n
  end
end
