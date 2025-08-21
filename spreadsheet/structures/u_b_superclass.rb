class Binary
  attr_reader :operandL, :operandR

  def initialize(value1, value2)
    @operandL = value1
    @operandR = value2
  end
end

class Unary
  attr_reader :operand

  def initialize(value1)
    @operand = value1
  end
end
