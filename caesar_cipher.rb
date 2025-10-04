def caesar_cipher(str, shift)
  str.tr('A-Za-z', ('A'..'Z').to_a.rotate(shift % 26).join + ('a'..'z').to_a.rotate(shift % 26).join)
end

if __FILE__ == $PROGRAM_NAME
  print 'Enter text: '
  text = $stdin.gets&.chomp.to_s

  shift = begin
    print 'Enter shift value: '
    input = $stdin.gets&.strip
    Integer(input || '0')
  rescue ArgumentError
    warn 'Shift must be an integer; using 0'
    0
  end

  puts "Result: #{caesar_cipher(text, shift)}"
end
