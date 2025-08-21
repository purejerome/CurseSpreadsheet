require_relative '../structures/primatives.rb'
require_relative '../structures/serializer.rb'
require_relative '../structures/evaluator.rb'
require_relative '../structures/arithmetic.rb'
require_relative '../structures/bitwise_ops.rb'
require_relative '../structures/logical_ops.rb'
require_relative '../structures/relational_ops.rb'
require_relative '../structures/cell_l_r_values.rb'
require_relative '../structures/statistical_functions.rb'
require_relative '../structures/to_functions.rb'
require_relative '../structures/grid_runtime.rb'

cereal = Serializer.new()
evaluator = Evaluator.new()
# g = Grid.new()
runtime = Runtime.new
grid = runtime.grid

# (0,0) (0,1) (0,2)
# (1,0) (1,1) (1,2)
# (2,0) (2,1) (2,2)
grid.setCell(CellAddressP.new(0,0),"test", IntegerP.new(10))
grid.setCell(CellAddressP.new(0,1),"test", IntegerP.new(100))
grid.setCell(CellAddressP.new(0,2),"test", FloatP.new(39.34))
grid.setCell(CellAddressP.new(1,0),"test", BooleanP.new(false))
grid.setCell(CellAddressP.new(1,1),"test", Multiplication.new(IntegerP.new(1), IntegerP.new(10)))
grid.setCell(CellAddressP.new(1,2),"test", And.new(BooleanP.new(false), BooleanP.new(true)))
grid.setCell(CellAddressP.new(2,0),"test", To_IntegerP.new(FloatP.new(4.45)))
grid.setCell(CellAddressP.new(2,1),"test", IntegerP.new(1000))
grid.setCell(CellAddressP.new(2,2),"test", IntegerP.new(30))

cL1 = CellLValue.new(IntegerP.new(0), Multiplication.new(IntegerP.new(0), IntegerP.new(10)))
cL2 = CellLValue.new(IntegerP.new(2), FloatP.new(2.0))

cL12 = CellLValue.new(IntegerP.new(0), Multiplication.new(IntegerP.new(0), IntegerP.new(10)))
cL22 = CellLValue.new(IntegerP.new(0), FloatP.new(2.0))

cL13 = CellLValue.new(IntegerP.new(0), Multiplication.new(IntegerP.new(1), IntegerP.new(2)))
cL23 = CellLValue.new(IntegerP.new(2), FloatP.new(1.0))

#Sum
sum = Sum.new(cL1, cL2)
puts sum.traverse(cereal, nil)
puts "\n"

puts sum.traverse(evaluator, grid).value
puts "\n"

sum2 = Sum.new(cL12, cL22)
puts sum2.traverse(cereal, nil)
puts "\n"

puts sum2.traverse(evaluator, grid).value
puts "\n"

sum3 = Sum.new(cL13, cL23)
puts sum3.traverse(cereal, nil)
puts "\n"

puts sum3.traverse(evaluator, grid).value
puts "----------------------------------------------------"

#Mean
mean = Mean.new(cL1, cL2)
puts mean.traverse(cereal, nil)
puts "\n"

puts mean.traverse(evaluator, grid).value
puts "\n"

mean2 = Mean.new(cL12, cL22)
puts mean2.traverse(cereal, nil)
puts "\n"

puts mean2.traverse(evaluator, grid).value
puts "\n"

mean3 = Mean.new(cL13, cL23)
puts mean3.traverse(cereal, nil)
puts "\n"

puts mean3.traverse(evaluator, grid).value
puts "----------------------------------------------------"

#Max
max = Max.new(cL1, cL2)
puts max.traverse(cereal, nil)
puts "\n"

puts max.traverse(evaluator, grid).value
puts "\n"

max2 = Max.new(cL12, cL22)
puts max2.traverse(cereal, nil)
puts "\n"

puts max2.traverse(evaluator, grid).value
puts "\n"

max3 = Max.new(cL13, cL23)
puts max3.traverse(cereal, nil)
puts "\n"

puts max3.traverse(evaluator, grid).value
puts "----------------------------------------------------"

#Min
min = Min.new(cL1, cL2)
puts min.traverse(cereal, nil)
puts "\n"

puts min.traverse(evaluator, grid).value
puts "\n"

min2 = Min.new(cL12, cL22)
puts min2.traverse(cereal, nil)
puts "\n"

puts min2.traverse(evaluator, grid).value
puts "\n"

min3 = Min.new(cL13, cL23)
puts min3.traverse(cereal, nil)
puts "\n"

puts min3.traverse(evaluator, grid).value
puts "----------------------------------------------------"

#Working with grid
multiNeg = Multiplication.new(CellRValue.new(IntegerP.new(0), IntegerP.new(1)), Negation.new(CellRValue.new(IntegerP.new(0), IntegerP.new(0))))
puts multiNeg.traverse(cereal, nil)
puts "\n"

puts multiNeg.traverse(evaluator, grid).value
puts "\n"

leftShift = BitLShift.new(CellRValue.new(Addition.new(IntegerP.new(1), IntegerP.new(1)), IntegerP.new(2)), IntegerP.new(4))
puts leftShift.traverse(cereal, nil)
puts "\n"

puts leftShift.traverse(evaluator, grid).value
puts "\n"

comparison = LessThan.new(CellRValue.new(IntegerP.new(0), IntegerP.new(0)), CellRValue.new(IntegerP.new(0), IntegerP.new(1)))
puts comparison.traverse(cereal, nil)
puts "\n"

puts comparison.traverse(evaluator, grid).bool
puts "----------------------------------------------------"
