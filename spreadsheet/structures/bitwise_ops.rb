require_relative "u_b_superclass.rb"
#BITWISE AND CLASS-------------------------------------
class BitAnd < Binary
  
  def traverse(visitor, payload)
    visitor.visit_bit_and(self, payload)
  end
end

#BITWISE OR CLASS-------------------------------------
class BitOr < Binary

  def traverse(visitor, payload)
    visitor.visit_bit_or(self, payload)
  end
end

#BITWISE NOT CLASS-------------------------------------
class BitNot < Unary

  def traverse(visitor, payload)
    visitor.visit_bit_not(self, payload)
  end
end

#BITWISE XOR CLASS-------------------------------------
class BitXor < Binary

  def traverse(visitor, payload)
    visitor.visit_bit_xor(self, payload)
  end
end

#BITWISE LEFT SHIFT CLASS-------------------------------------
class BitLShift < Binary

  def traverse(visitor, payload)
    visitor.visit_bit_l_shift(self, payload)
  end
end

#BITWISE LEFT SHIFT CLASS-------------------------------------
class BitRShift < Binary

  def traverse(visitor, payload)
    visitor.visit_bit_r_shift(self, payload)
  end
end
