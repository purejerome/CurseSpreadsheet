require_relative '../structures/primatives.rb'
require_relative '../structures/arithmetic.rb'
require_relative '../structures/to_functions.rb'
require_relative '../structures/logical_ops.rb'
require_relative '../structures/bitwise_ops.rb'
require_relative '../structures/relational_ops.rb'
require_relative '../structures/cell_l_r_values.rb'
require_relative '../structures/statistical_functions.rb'
require_relative '../interpreter/lexer.rb'
require_relative '../interpreter/parser.rb'
require_relative '../structures/grid_runtime.rb'
require_relative '../structures/serializer.rb'
require_relative '../structures/evaluator.rb'

cereal = Serializer.new()
evalu = Evaluator.new()
g = Grid.new()
runtime = Runtime.new(g)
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


# program = "(3 * 2) * 2"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value

# puts "--------------------------------------------------------"
# program = "3 << 2"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value

# puts "--------------------------------------------------------"

# program = "33 >> 2"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value

# puts "--------------------------------------------------------"

# program = "SUM[ [0,0 * 10], [2,2.0] ]"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value

# puts "--------------------------------------------------------"

# program = "[0, 0 + 10 - 3]"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).row
# puts ast.traverse(evalu, grid).column
# puts "--------------------------------------------------------"
# program = "SUM[ [0,0 * 10], [(2 ** 2 * 0 + 2929933 - 2929933),2.0] ]"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"
# program = "MEAN[ [0,0 * 10], [(2 ** 2 * 0 + 2929933 - 2929933),2.0] ]"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"
# program = "MAX[ [0,0 * 10], [(2),2.0] ]"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"
# program = "MIN[ [0,0 * 10], [(2 ** 2 * 0 + 2929933 - 2929933),2.0] ]"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"

# program = "((3 + 2))"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"
# program = "-  23"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"

# program = "\"heyyy\" + \"       \\\"\'ok\\\"\""

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).sValue
# puts "--------------------------------------------------------"
# program = "true == false"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool
# puts "--------------------------------------------------------"
# program = "true != false"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool
# puts "--------------------------------------------------------"
# program = "340303.08845 < 46"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool
# puts "--------------------------------------------------------"
# program = "340303.08845 > 46"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool
# puts "--------------------------------------------------------"
# program = "340303.08845 <= 46"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool
# puts "--------------------------------------------------------"
# program = "340303.08845 >= 46"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool
# puts "--------------------------------------------------------"
# program = "int(3.20320 * 6.7) + 18"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"
# program = "float(3 * 2) + 18.9 ** 2 ** 6"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"
# program = "!(3 > 8)"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool
# puts "--------------------------------------------------------"
# begin
#   program = "!((3 > 8)"

#   lexer = Lexer.new(program)

#   tokens = lexer.lex

#   parser = Parser.new(tokens)

#   ast = parser.parse
# rescue Exception => e
#   puts e
# end
# puts "--------------------------------------------------------"
# begin
#   program = "!(3 > 8))"

#   lexer = Lexer.new(program)

#   tokens = lexer.lex

#   parser = Parser.new(tokens)

#   ast = parser.parse
# rescue Exception => e
#   puts e
# end
# puts "--------------------------------------------------------"
# begin
#   program = "!((3 > 8))]"

#   lexer = Lexer.new(program)

#   tokens = lexer.lex

#   parser = Parser.new(tokens)

#   ast = parser.parse
# rescue Exception => e
#   puts e
# end
# puts "--------------------------------------------------------"
# begin
#   program = "!(\"hello\")"

#   lexer = Lexer.new(program)

#   tokens = lexer.lex

#   parser = Parser.new(tokens)

#   ast = parser.parse
#   ast.traverse(evalu, grid).bool
# rescue Exception => e
#   puts e
# end
# puts "--------------------------------------------------------"
# begin
#   program = "\"hello\" > 3.0"

#   lexer = Lexer.new(program)

#   tokens = lexer.lex

#   parser = Parser.new(tokens)

#   ast = parser.parse
#   ast.traverse(evalu, grid).bool
# rescue Exception => e
#   puts e
# end
# puts "--------------------------------------------------------"
# begin
#   program = "int(\"hello\")"

#   lexer = Lexer.new(program)

#   tokens = lexer.lex

#   parser = Parser.new(tokens)

#   ast = parser.parse
#   ast.traverse(evalu, grid).value
# rescue Exception => e
#   puts e
# end
# puts "--------------------------------------------------------"
# program = "0 & 3 | 5 ^ 3"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"
# program = "true && true"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool
# puts "--------------------------------------------------------"
# program = "false || true"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool
# puts "--------------------------------------------------------"
# program = "(5 + 2) * 3 % 4"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"
# program = "#[0, 0] + 3"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"
# program = "#[1 - 1, 0] < #[1 * 1, 1]"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool
# puts "--------------------------------------------------------"
# program = "(5 > 3) && !(2 > 8)"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool
# puts "--------------------------------------------------------"
# program = "1 + SUM[[0, 0], [2, 1]]"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"
# program = "float(10) / 4.0"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value
# puts "--------------------------------------------------------"
# program = "!(3 > 2)"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool

# puts "--------------------------------------------------------"
# program = "!!true"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).bool

# puts "--------------------------------------------------------"
# program = "~3"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value

# puts "--------------------------------------------------------"
# program = "~~3"

# lexer = Lexer.new(program)

# tokens = lexer.lex

# parser = Parser.new(tokens)

# ast = parser.parse

# tokens.each do |token|
#     puts "This token #{token.source_text}, of type \"#{token.type}\" starts at #{token.start_index}, and ends at #{token.end_index}"
# end

# puts "\n"
# p ast
# puts ast.traverse(cereal, nil)
# puts ast.traverse(evalu, grid).value

# puts "--------------------------------------------------------"


