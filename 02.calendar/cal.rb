#!/usr/bin/env ruby

require 'date'
require 'optparse'

class Calendar
  def initialize(m, y)
    @month = m
    @year = y

    puts "#{@month} #{@year}".center(20)
    puts '日 月 火 水 木 金 土'
    fill_days
  end

  def fill_days
    if Date.new(@year, @month, 1).cwday == 7
      weekday_num = 0
    else
      weekday_num = Date.new(@year, @month, 1).cwday
    end
    
    date = Date.new(@year, @month, -1)
    last_day = date.to_s.split('-').last.to_i    
    days = (1..last_day).to_a

    weekday_num.times do
      days.unshift("   ")
    end

    n = 0

    while n < days.length
      if (n + 1) % 7 == 0
        print days[n]
        puts
        n = n + 1
      else
        case
        when days[n].class == String
          print days[n]
          n = n + 1
        when days[n] < 10
          print days[n]
          print "  "          
          n = n + 1
        when days[n] >= 10
          print days[n]
          print " "
          n = n + 1
        end
      end
    end
  end
end

opts = OptionParser.new
m = nil
y = nil

opts.on("-m MONTH"){|month| m = month.to_i}
opts.on("-y YEAR"){|year| y = year.to_i}
opts.parse(ARGV)

if m == nil && y == nil
  today = Date.today
  m = today.month
  y = today.year
end

Calendar.new(m, y)
