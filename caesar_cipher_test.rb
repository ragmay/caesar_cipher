require "minitest/autorun"
require_relative "caesar_cipher"

class CaesarCipherTest < Minitest::Test
  def test_shifts_letters_by_given_amount
    assert_equal "Bmfy f xywnsl!", caesar_cipher("What a string!", 5)
  end

  def test_preserves_case
    assert_equal "Cbc", caesar_cipher("Aza", 2)
  end

  def test_wraps_around_the_alphabet
    assert_equal "a", caesar_cipher("z", 1)
    assert_equal "A", caesar_cipher("Z", 1)
  end

  def test_leaves_non_letters_unchanged
    assert_equal "Khoor, Zruog! 123", caesar_cipher("Hello, World! 123", 3)
  end

  def test_handles_shift_larger_than_26
    assert_equal caesar_cipher("Hello", 1), caesar_cipher("Hello", 27)
  end

  def test_zero_shift_returns_same_string
    assert_equal "Hello", caesar_cipher("Hello", 0)
  end
end
