require_relative '../structures/primatives.rb'
require_relative '../structures/serializer.rb'
require_relative '../structures/evaluator.rb'
require_relative '../structures/arithmetic.rb'
require_relative '../structures/to_functions.rb'
require_relative '../structures/grid_runtime.rb'

cereal = Serializer.new()
evaluator = Evaluator.new()
g = Grid.new()
runtime = Runtime.new(g)
grid = runtime.grid

#to int
toInt1 = To_IntegerP.new(FloatP.new(4.45))
puts toInt1.traverse(cereal, nil)
puts toInt1.traverse(evaluator, grid).value
puts "\n"

toInt2 = To_IntegerP.new(Addition.new(FloatP.new(3.32), FloatP.new(2.121)))
puts toInt2.traverse(cereal, nil)
puts toInt2.traverse(evaluator, grid).value
puts "\n"

toInt3 = Division.new(To_IntegerP.new(Multiplication.new(IntegerP.new(30), IntegerP.new(-3))), IntegerP.new(2))
puts toInt3.traverse(cereal, nil)
puts toInt3.traverse(evaluator, grid).value
puts "\n"

begin
    toIntBAD = To_IntegerP.new(StringP.new("jerome"))
    puts toIntBAD.traverse(cereal, nil)
    puts toIntBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#to float
toFloat1 = To_FloatP.new(IntegerP.new(4))
puts toFloat1.traverse(cereal, nil)
puts toFloat1.traverse(evaluator, grid).value
puts "\n"

toFloat2 = To_FloatP.new(Multiplication.new(IntegerP.new(30), IntegerP.new(-3)))
puts toFloat2.traverse(cereal, nil)
puts toFloat2.traverse(evaluator, grid).value
puts "\n"

toFloat3 = Division.new(To_FloatP.new(Multiplication.new(IntegerP.new(30), IntegerP.new(-3))), IntegerP.new(2))
puts toFloat3.traverse(cereal, nil)
puts toFloat3.traverse(evaluator, grid).value
puts "\n"

begin
    toFloatBAD = To_FloatP.new(StringP.new("jerome"))
    puts toFloatBAD.traverse(cereal, nil)
    puts toFloatBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"
