require_relative '../structures/primatives.rb'
require_relative '../structures/serializer.rb'
require_relative '../structures/evaluator.rb'
require_relative '../structures/arithmetic.rb'
require_relative '../structures/logical_ops.rb'
require_relative '../structures/relational_ops.rb'
require_relative '../structures/grid_runtime.rb'

cereal = Serializer.new()
evaluator = Evaluator.new()
g = Grid.new()
runtime = Runtime.new(g)
grid = runtime.grid


#simple and tests
andTest1 = And.new(BooleanP.new(true), BooleanP.new(true)) 
puts andTest1.traverse(cereal, nil)
puts andTest1.traverse(evaluator, grid).bool
puts "\n"

andTest2 = And.new(BooleanP.new(false), BooleanP.new(true)) 
puts andTest2.traverse(cereal, nil)
puts andTest2.traverse(evaluator, grid).bool
puts "\n"

andTest3 = And.new(BooleanP.new(true), BooleanP.new(false))
puts andTest3.traverse(cereal, nil)
puts andTest3.traverse(evaluator, grid).bool
puts "\n"

andTest4 = And.new(BooleanP.new(false), BooleanP.new(false)) 
puts andTest4.traverse(cereal, nil)
puts andTest4.traverse(evaluator, grid).bool
puts "\n"

andTest5 = And.new(BooleanP.new(0), BooleanP.new(0.0)) 
puts andTest5.traverse(cereal, nil)
puts andTest5.traverse(evaluator, grid).bool
puts "\n"

begin
    andTestBAD = And.new(BooleanP.new(true), FloatP.new(230.3746))
    puts andTestBAD.traverse(cereal, nil)
    puts andTestBAD.traverse(evaluator, grid).bool
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#simple or tests
orTest1 = Or.new(BooleanP.new(true), BooleanP.new(true)) 
puts orTest1.traverse(cereal, nil)
puts orTest1.traverse(evaluator, grid).bool
puts "\n"

orTest2 = Or.new(BooleanP.new(false), BooleanP.new(true)) 
puts orTest2.traverse(cereal, nil)
puts orTest2.traverse(evaluator, grid).bool
puts "\n"

orTest3 = Or.new(BooleanP.new(true), BooleanP.new(false))
puts orTest3.traverse(cereal, nil)
puts orTest3.traverse(evaluator, grid).bool
puts "\n"

orTest4 = Or.new(BooleanP.new(false), BooleanP.new(false)) 
puts orTest4.traverse(cereal, nil)
puts orTest4.traverse(evaluator, grid).bool
puts "\n"

orTest5 = Or.new(BooleanP.new(10), BooleanP.new(0.0)) 
puts orTest5.traverse(cereal, nil)
puts orTest5.traverse(evaluator, grid).bool
puts "\n"

begin
    orTestBAD = Or.new(BooleanP.new(true), FloatP.new(230.3746))
    puts orTestBAD.traverse(cereal, nil)
    puts orTestBAD.traverse(evaluator, grid).bool
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#simple not tests
notTest1 = Not.new(BooleanP.new(true)) 
puts notTest1.traverse(cereal, nil)
puts notTest1.traverse(evaluator, grid).bool
puts "\n"

notTest2 = Not.new(BooleanP.new(false)) 
puts notTest2.traverse(cereal, nil)
puts notTest2.traverse(evaluator, grid).bool
puts "\n"

notTest3 = Not.new(BooleanP.new(0)) 
puts notTest3.traverse(cereal, nil)
puts notTest3.traverse(evaluator, grid).bool
puts "\n"

notTest4 = Not.new(BooleanP.new(1.2)) 
puts notTest4.traverse(cereal, nil)
puts notTest4.traverse(evaluator, grid).bool
puts "\n"

begin
    notTestBAD = Not.new(FloatP.new(230.3746))
    puts notTestBAD.traverse(cereal, nil)
    puts notTestBAD.traverse(evaluator, grid).bool
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#simple equals tests
equalTest1 = Equals.new(BooleanP.new(true), BooleanP.new(false)) 
puts equalTest1.traverse(cereal, nil)
puts equalTest1.traverse(evaluator, grid).bool
puts "\n"

equalTest2 = Equals.new(IntegerP.new(10), IntegerP.new(10)) 
puts equalTest2.traverse(cereal, nil)
puts equalTest2.traverse(evaluator, grid).bool
puts "\n"

equalTest3 = Equals.new(Addition.new(IntegerP.new(10), IntegerP.new(10)), Subtraction.new(IntegerP.new(30), IntegerP.new(10))) 
puts equalTest3.traverse(cereal, nil)
puts equalTest3.traverse(evaluator, grid).bool
puts "\n"

equalTest4 = Equals.new(FloatP.new(10.0), FloatP.new(10.1)) 
puts equalTest4.traverse(cereal, nil)
puts equalTest4.traverse(evaluator, grid).bool
puts "\n"

equalTest5 = Equals.new(StringP.new("hello"), StringP.new("hello")) 
puts equalTest5.traverse(cereal, nil)
puts equalTest5.traverse(evaluator, grid).bool
puts "\n"

begin
    equalTestBAD = Equals.new(CellAddressP.new(1,2), StringP.new("hello"))
    puts equalTestBAD.traverse(cereal, nil)
    puts equalTestBAD.traverse(evaluator, grid).bool
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#simple not equals tests
notEqualTest1 = NotEquals.new(BooleanP.new(true), BooleanP.new(false)) 
puts notEqualTest1.traverse(cereal, nil)
puts notEqualTest1.traverse(evaluator, grid).bool
puts "\n"

notEqualTest2 = NotEquals.new(IntegerP.new(10), IntegerP.new(10)) 
puts notEqualTest2.traverse(cereal, nil)
puts notEqualTest2.traverse(evaluator, grid).bool
puts "\n"

notEqualTest3 = NotEquals.new(Addition.new(IntegerP.new(10), IntegerP.new(10)), Subtraction.new(IntegerP.new(30), IntegerP.new(10))) 
puts notEqualTest3.traverse(cereal, nil)
puts notEqualTest3.traverse(evaluator, grid).bool
puts "\n"

notEqualTest4 = NotEquals.new(FloatP.new(10.0), FloatP.new(10.1)) 
puts notEqualTest4.traverse(cereal, nil)
puts notEqualTest4.traverse(evaluator, grid).bool
puts "\n"

notEqualTest5 = NotEquals.new(StringP.new("hello"), StringP.new("hello")) 
puts notEqualTest5.traverse(cereal, nil)
puts notEqualTest5.traverse(evaluator, grid).bool
puts "\n"

begin
    notEqualTestBAD = NotEquals.new(CellAddressP.new(1,2), StringP.new("hello"))
    puts notEqualTestBAD.traverse(cereal, nil)
    puts notEqualTestBAD.traverse(evaluator, grid).bool
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#simple less than tests
lessTest1 = LessThan.new(IntegerP.new(1), IntegerP.new(10)) 
puts lessTest1.traverse(cereal, nil)
puts lessTest1.traverse(evaluator, grid).bool
puts "\n"

lessTest2 = LessThan.new(IntegerP.new(10), IntegerP.new(10)) 
puts lessTest2.traverse(cereal, nil)
puts lessTest2.traverse(evaluator, grid).bool
puts "\n"

lessTest3 = LessThan.new(Addition.new(IntegerP.new(10), IntegerP.new(10)), Subtraction.new(IntegerP.new(30), IntegerP.new(10))) 
puts lessTest3.traverse(cereal, nil)
puts lessTest3.traverse(evaluator, grid).bool
puts "\n"

lessTest4 = LessThan.new(FloatP.new(10.0), FloatP.new(10.1)) 
puts lessTest4.traverse(cereal, nil)
puts lessTest4.traverse(evaluator, grid).bool
puts "\n"

lessTest5 = LessThan.new(StringP.new("hello"), StringP.new("hellos")) 
puts lessTest5.traverse(cereal, nil)
puts lessTest5.traverse(evaluator, grid).bool
puts "\n"

begin
    lessTestBAD = LessThan.new(BooleanP.new(true), BooleanP.new(true))
    puts lessTestBAD.traverse(cereal, nil)
    puts lessTestBAD.traverse(evaluator, grid).bool
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#simple less than equals tests
lessEqualsTest1 = LessThanEquals.new(IntegerP.new(1), IntegerP.new(10)) 
puts lessEqualsTest1.traverse(cereal, nil)
puts lessEqualsTest1.traverse(evaluator, grid).bool
puts "\n"

lessEqualsTest2 = LessThanEquals.new(IntegerP.new(10), IntegerP.new(10)) 
puts lessEqualsTest2.traverse(cereal, nil)
puts lessEqualsTest2.traverse(evaluator, grid).bool
puts "\n"

lessEqualsTest3 = LessThanEquals.new(Addition.new(IntegerP.new(10), IntegerP.new(10)), Subtraction.new(IntegerP.new(30), IntegerP.new(10))) 
puts lessEqualsTest3.traverse(cereal, nil)
puts lessEqualsTest3.traverse(evaluator, grid).bool
puts "\n"

lessEqualsTest4 = LessThanEquals.new(FloatP.new(10.0), FloatP.new(10.1)) 
puts lessEqualsTest4.traverse(cereal, nil)
puts lessEqualsTest4.traverse(evaluator, grid).bool
puts "\n"

lessEqualsTest5 = LessThanEquals.new(StringP.new("hello"), StringP.new("hellos")) 
puts lessEqualsTest5.traverse(cereal, nil)
puts lessEqualsTest5.traverse(evaluator, grid).bool
puts "\n"

begin
    lessEqualsTestBAD = LessThanEquals.new(BooleanP.new(true), BooleanP.new(true))
    puts lessEqualsTestBAD.traverse(cereal, nil)
    puts lessEqualsTestBAD.traverse(evaluator, grid).bool
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#simple less than tests
greaterTest1 = GreaterThan.new(IntegerP.new(1), IntegerP.new(10)) 
puts greaterTest1.traverse(cereal, nil)
puts greaterTest1.traverse(evaluator, grid).bool
puts "\n"

greaterTest2 = GreaterThan.new(IntegerP.new(10), IntegerP.new(10)) 
puts greaterTest2.traverse(cereal, nil)
puts greaterTest2.traverse(evaluator, grid).bool
puts "\n"

greaterTest3 = GreaterThan.new(Addition.new(IntegerP.new(10), IntegerP.new(10)), Subtraction.new(IntegerP.new(30), IntegerP.new(10))) 
puts greaterTest3.traverse(cereal, nil)
puts greaterTest3.traverse(evaluator, grid).bool
puts "\n"

greaterTest4 = GreaterThan.new(FloatP.new(10.0), FloatP.new(10.1)) 
puts greaterTest4.traverse(cereal, nil)
puts greaterTest4.traverse(evaluator, grid).bool
puts "\n"

greaterTest5 = GreaterThan.new(StringP.new("hello"), StringP.new("hellos")) 
puts greaterTest5.traverse(cereal, nil)
puts greaterTest5.traverse(evaluator, grid).bool
puts "\n"

begin
    greaterTestBAD = GreaterThan.new(BooleanP.new(true), BooleanP.new(true))
    puts greaterTestBAD.traverse(cereal, nil)
    puts greaterTestBAD.traverse(evaluator, grid).bool
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#simple greater than equals tests
greaterEqualsTest1 = GreaterThanEquals.new(IntegerP.new(1), IntegerP.new(10)) 
puts greaterEqualsTest1.traverse(cereal, nil)
puts greaterEqualsTest1.traverse(evaluator, grid).bool
puts "\n"

greaterEqualsTest2 = GreaterThanEquals.new(IntegerP.new(10), IntegerP.new(10)) 
puts greaterEqualsTest2.traverse(cereal, nil)
puts greaterEqualsTest2.traverse(evaluator, grid).bool
puts "\n"

greaterEqualsTest3 = GreaterThanEquals.new(Addition.new(IntegerP.new(10), IntegerP.new(10)), Subtraction.new(IntegerP.new(30), IntegerP.new(10))) 
puts greaterEqualsTest3.traverse(cereal, nil)
puts greaterEqualsTest3.traverse(evaluator, grid).bool
puts "\n"

greaterEqualsTest4 = GreaterThanEquals.new(FloatP.new(10.0), FloatP.new(10.1)) 
puts greaterEqualsTest4.traverse(cereal, nil)
puts greaterEqualsTest4.traverse(evaluator, grid).bool
puts "\n"

greaterEqualsTest5 = GreaterThanEquals.new(StringP.new("hello"), StringP.new("hellos")) 
puts greaterEqualsTest5.traverse(cereal, nil)
puts greaterEqualsTest5.traverse(evaluator, grid).bool
puts "\n"

begin
    greaterEqualsTestBAD = GreaterThanEquals.new(BooleanP.new(true), BooleanP.new(true))
    puts greaterEqualsTestBAD.traverse(cereal, nil)
    puts greaterEqualsTestBAD.traverse(evaluator, grid).bool
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"

#simple compund tests
compundTest1 = Not.new(GreaterThanEquals.new(IntegerP.new(1), IntegerP.new(10))) 
puts compundTest1.traverse(cereal, nil)
puts compundTest1.traverse(evaluator, grid).bool
puts "\n"

compundTest2 = Not.new(LessThanEquals.new(Addition.new(IntegerP.new(10), IntegerP.new(10)), Subtraction.new(IntegerP.new(30), IntegerP.new(10))))
puts compundTest2.traverse(cereal, nil)
puts compundTest2.traverse(evaluator, grid).bool
puts "\n"

compundTest3 = Not.new(Or.new(BooleanP.new(false), BooleanP.new(true)) ) 
puts compundTest3.traverse(cereal, nil)
puts compundTest3.traverse(evaluator, grid).bool
puts "\n"

begin
    compundTestBAD = Not.new(GreaterThanEquals.new(BooleanP.new(true), BooleanP.new(true)))
    puts compundTestBAD.traverse(cereal, nil)
    puts compundTestBAD.traverse(evaluator, grid).bool
rescue ArgumentError => e
    puts "#{e.message}"
end
puts "----------------------------------------------------"


