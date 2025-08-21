require_relative '../structures/primatives.rb'
require_relative '../structures/serializer.rb'
require_relative '../structures/evaluator.rb'
require_relative '../structures/arithmetic.rb'
require_relative '../structures/bitwise_ops.rb'
require_relative '../structures/logical_ops.rb'
require_relative '../structures/grid_runtime.rb'

cereal = Serializer.new()
evaluator = Evaluator.new()
g = Grid.new()
runtime = Runtime.new(g)
grid = runtime.grid

#bit and test
bitAnd1 = BitAnd.new(IntegerP.new(4), IntegerP.new(4))
puts bitAnd1.traverse(cereal, nil)
puts bitAnd1.traverse(evaluator, grid).value
puts "\n"

bitAnd2 = BitAnd.new(Addition.new(IntegerP.new(3), IntegerP.new(2)), IntegerP.new(2))
puts bitAnd2.traverse(cereal, nil)
puts bitAnd2.traverse(evaluator, grid).value
puts "\n"

bitAnd3 = BitAnd.new(Multiplication.new(IntegerP.new(30), IntegerP.new(-3)), IntegerP.new(2))
puts bitAnd3.traverse(cereal, nil)
puts bitAnd3.traverse(evaluator, grid).value
puts "\n"

begin
    bitAndBAD = BitAnd.new(FloatP.new(3.2), FloatP.new(1.2))
    puts bitAndBAD.traverse(cereal, nil)
    puts bitAndBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#bit or test
bitOr1 = BitOr.new(IntegerP.new(4), IntegerP.new(4))
puts bitOr1.traverse(cereal, nil)
puts bitOr1.traverse(evaluator, grid).value
puts "\n"

bitOr2 = BitOr.new(Addition.new(IntegerP.new(3), IntegerP.new(2)), IntegerP.new(2))
puts bitOr2.traverse(cereal, nil)
puts bitOr2.traverse(evaluator, grid).value
puts "\n"

bitOr3 = BitOr.new(Multiplication.new(IntegerP.new(30), IntegerP.new(-3)), IntegerP.new(2))
puts bitOr3.traverse(cereal, nil)
puts bitOr3.traverse(evaluator, grid).value
puts "\n"

begin
    bitOrBAD = BitOr.new(FloatP.new(3.2), FloatP.new(1.2))
    puts bitOrBAD.traverse(cereal, nil)
    puts bitOrBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#bit not test
bitNot1 = BitNot.new(IntegerP.new(4))
puts bitNot1.traverse(cereal, nil)
puts bitNot1.traverse(evaluator, grid).value
puts "\n"

bitNot2 = BitNot.new(Addition.new(IntegerP.new(3), IntegerP.new(2)))
puts bitNot2.traverse(cereal, nil)
puts bitNot2.traverse(evaluator, grid).value
puts "\n"

bitNot3 = BitNot.new(Multiplication.new(IntegerP.new(30), IntegerP.new(-3)))
puts bitNot3.traverse(cereal, nil)
puts bitNot3.traverse(evaluator, grid).value
puts "\n"

begin
    bitNotBAD = BitNot.new(FloatP.new(3.2))
    puts bitNotBAD.traverse(cereal, nil)
    puts bitNotBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#bit xor test
bitXor1 = BitXor.new(IntegerP.new(4), IntegerP.new(4))
puts bitXor1.traverse(cereal, nil)
puts bitXor1.traverse(evaluator, grid).value
puts "\n"

bitXor2 = BitXor.new(Addition.new(IntegerP.new(3), IntegerP.new(2)), IntegerP.new(2))
puts bitXor2.traverse(cereal, nil)
puts bitXor2.traverse(evaluator, grid).value
puts "\n"

bitXor3 = BitXor.new(Multiplication.new(IntegerP.new(30), IntegerP.new(-3)), IntegerP.new(2))
puts bitXor3.traverse(cereal, nil)
puts bitXor3.traverse(evaluator, grid).value
puts "\n"

begin
    bitXorBAD = BitXor.new(FloatP.new(3.2), FloatP.new(1.2))
    puts bitXorBAD.traverse(cereal, nil)
    puts bitXorBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#bit lshift test
bitLShift1 = BitLShift.new(IntegerP.new(4), IntegerP.new(4))
puts bitLShift1.traverse(cereal, nil)
puts bitLShift1.traverse(evaluator, grid).value
puts "\n"

bitLShift2 = BitLShift.new(Addition.new(IntegerP.new(3), IntegerP.new(2)), IntegerP.new(2))
puts bitLShift2.traverse(cereal, nil)
puts bitLShift2.traverse(evaluator, grid).value
puts "\n"

bitLShift3 = BitLShift.new(Multiplication.new(IntegerP.new(30), IntegerP.new(-3)), IntegerP.new(2))
puts bitLShift3.traverse(cereal, nil)
puts bitLShift3.traverse(evaluator, grid).value
puts "\n"

begin
    bitLShiftBAD = BitLShift.new(FloatP.new(3.2), FloatP.new(1.2))
    puts bitLShiftBAD.traverse(cereal, nil)
    puts bitLShiftBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#bit rshift test
bitRShift1 = BitRShift.new(IntegerP.new(4), IntegerP.new(4))
puts bitRShift1.traverse(cereal, nil)
puts bitRShift1.traverse(evaluator, grid).value
puts "\n"

bitRShift2 = BitRShift.new(Addition.new(IntegerP.new(3), IntegerP.new(2)), IntegerP.new(2))
puts bitRShift2.traverse(cereal, nil)
puts bitRShift2.traverse(evaluator, grid).value
puts "\n"

bitRShift3 = BitRShift.new(Multiplication.new(IntegerP.new(30), IntegerP.new(-3)), IntegerP.new(2))
puts bitRShift3.traverse(cereal, nil)
puts bitRShift3.traverse(evaluator, grid).value
puts "\n"

begin
    bitRShiftBAD = BitRShift.new(FloatP.new(3.2), FloatP.new(1.2))
    puts bitRShiftBAD.traverse(cereal, nil)
    puts bitRShiftBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"
