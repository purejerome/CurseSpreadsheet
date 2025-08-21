require_relative '../structures/primatives.rb'
require_relative '../structures/serializer.rb'
require_relative '../structures/evaluator.rb'
require_relative '../structures/arithmetic.rb'
require_relative '../structures/grid_runtime.rb'

cereal = Serializer.new()
evaluator = Evaluator.new()
g = Grid.new()
runtime = Runtime.new(g)
grid = runtime.grid

# simple addition tests
addTest1 = Addition.new(IntegerP.new(2), IntegerP.new(-12)) 
puts addTest1.traverse(cereal, nil)
puts addTest1.traverse(evaluator, grid).value
puts "\n"

addTest2 = Addition.new(IntegerP.new(2), FloatP.new(230.3746)) 
puts addTest2.traverse(cereal, nil)
puts addTest2.traverse(evaluator, grid).value
puts "\n"

addTestS = Addition.new(StringP.new("Jerome "), StringP.new("Donfack")) 
puts addTestS.traverse(cereal, nil)
puts addTestS.traverse(evaluator, grid).sValue
puts "\n"

begin
    addTestBAD = Addition.new(BooleanP.new(true), FloatP.new(230.3746))
    puts addTestBAD.traverse(cereal, nil)
    puts addTestBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

# simple subtraction tests
subTest1 = Subtraction.new(IntegerP.new(2), IntegerP.new(-12)) 
puts subTest1.traverse(cereal, nil)
puts subTest1.traverse(evaluator, grid).value
puts "\n"

subTest2 = Subtraction.new(IntegerP.new(200), FloatP.new(100.0)) 
puts subTest2.traverse(cereal, nil)
puts subTest2.traverse(evaluator, grid).value
puts "\n"

subTest3 = Subtraction.new(FloatP.new(3.12), FloatP.new(6.0)) 
puts subTest3.traverse(cereal, nil)
puts subTest3.traverse(evaluator, grid).value
puts "\n"

begin
    subTestBAD = Subtraction.new(StringP.new("Jerome"), FloatP.new(230.3746))
    puts subTestBAD.traverse(cereal, nil)
    puts subTestBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end

puts "----------------------------------------------------"

# simple multiplication tests
multiTest1 = Multiplication.new(IntegerP.new(2), IntegerP.new(-12)) 
puts multiTest1.traverse(cereal, nil)
puts multiTest1.traverse(evaluator, grid).value
puts "\n"

multiTest2 = Multiplication.new(IntegerP.new(200), FloatP.new(100.0)) 
puts multiTest2.traverse(cereal, nil)
puts multiTest2.traverse(evaluator, grid).value
puts "\n"

multiTest3 = Multiplication.new(FloatP.new(3.12), FloatP.new(6.0)) 
puts multiTest3.traverse(cereal, nil)
puts multiTest3.traverse(evaluator, grid).value
puts "\n"

begin
    multiTestBAD = Multiplication.new(StringP.new("Jerome"), FloatP.new(230.3746))
    puts multiTestBAD.traverse(cereal, nil)
    puts multiTestBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end

puts "----------------------------------------------------"

# simple division tests
divTest1 = Division.new(IntegerP.new(2), IntegerP.new(-12))
puts divTest1.traverse(cereal, nil)
puts divTest1.traverse(evaluator, grid).value
puts "\n"

divTest2 = Division.new(IntegerP.new(200), FloatP.new(100.0))
puts divTest2.traverse(cereal, nil)
puts divTest2.traverse(evaluator, grid).value
puts "\n"

divTest3 = Division.new(FloatP.new(3.12), FloatP.new(6.0)) 
puts divTest3.traverse(cereal, nil)
puts divTest3.traverse(evaluator, grid).value
puts "\n"

begin
    divTestBAD = Division.new(CellAddressP.new(0,1), StringP.new("Jerome"))
    puts divTestBAD.traverse(cereal, nil)
    puts divTestBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end

puts "\n"

begin
    divTestBAD2 = Division.new(FloatP.new(3.12), FloatP.new(0.0)) 
    puts divTestBAD2.traverse(cereal, nil)
    puts divTestBAD2.traverse(evaluator, grid).value
rescue ZeroDivisionError => e
    puts "#{e.message}"
end

puts "----------------------------------------------------"

# simple modulo tests
modTest1 = Modulo.new(IntegerP.new(20), IntegerP.new(10)) 
puts modTest1.traverse(cereal, nil)
puts modTest1.traverse(evaluator, grid).value
puts "\n"

modTest2 = Modulo.new(IntegerP.new(200), FloatP.new(100.0))
puts modTest2.traverse(cereal, nil)
puts modTest2.traverse(evaluator, grid).value
puts "\n"

modTest3 = Modulo.new(FloatP.new(3.12), FloatP.new(1.12))
puts modTest3.traverse(cereal, nil)
puts modTest3.traverse(evaluator, grid).value
puts "\n"

begin
    modTestBAD = Modulo.new(StringP.new("hello"), StringP.new("Jerome"))
    puts modTestBAD.traverse(cereal, nil)
    puts modTestBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end

puts "----------------------------------------------------"

# simple exponent tests
expTest1 = Exponent.new(IntegerP.new(2), IntegerP.new(-12))
puts expTest1.traverse(cereal, nil)
puts expTest1.traverse(evaluator, grid).value
puts "\n"

expTest2 = Exponent.new(IntegerP.new(200), FloatP.new(100.0))
puts expTest2.traverse(cereal, nil)
puts expTest2.traverse(evaluator, grid).value
puts "\n"

expTest3 = Exponent.new(FloatP.new(3.12), FloatP.new(6.0)) 
puts expTest3.traverse(cereal, nil)
puts expTest3.traverse(evaluator, grid).value
puts "\n"

begin
    expTestBAD = Exponent.new(CellAddressP.new(0,1), StringP.new("Jerome"))
    puts expTestBAD.traverse(cereal, nil)
    puts expTestBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end

puts "----------------------------------------------------"

# simple negation tests
negTest1 = Negation.new(IntegerP.new(-12))
puts negTest1.traverse(cereal, nil)
puts negTest1.traverse(evaluator, grid).value
puts "\n"

negTest2 = Negation.new(FloatP.new(100.0))
puts negTest2.traverse(cereal, nil)
puts negTest2.traverse(evaluator, grid).value
puts "\n"

negTest3 = Negation.new(FloatP.new(3.12))
puts negTest3.traverse(cereal, nil)
puts negTest3.traverse(evaluator, grid).value
puts "\n"

begin
    negTestBAD = Negation.new(StringP.new("Jerome"))
    puts negTestBAD.traverse(cereal, nil)
    puts negTestBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end

puts "----------------------------------------------------"

# compund tests
compundTest1 = Modulo.new(Addition.new(Multiplication.new(IntegerP.new(7), IntegerP.new(4)), IntegerP.new(3)), IntegerP.new(12))
puts compundTest1.traverse(cereal, nil)
puts compundTest1.traverse(evaluator, grid).value
puts "\n"

compundTest2 = Negation.new(Addition.new(Subtraction.new(IntegerP.new(202), IntegerP.new(200)), FloatP.new(12.4)))
puts compundTest2.traverse(cereal, nil)
puts compundTest2.traverse(evaluator, grid).value
puts "\n"

compundTest3 = Exponent.new(Addition.new(IntegerP.new(1), IntegerP.new(1)), IntegerP.new(20))
puts compundTest3.traverse(cereal, nil)
puts compundTest3.traverse(evaluator, grid).value
puts "\n"

begin
    compundTestBAD = Negation.new(Addition.new(StringP.new("Jerome "), StringP.new("Donfack")))
    puts compundTestBAD.traverse(cereal, nil)
    puts compundTestBAD.traverse(evaluator, grid).value
rescue ArgumentError => e
    puts "#{e.message}"
end

puts "----------------------------------------------------"
