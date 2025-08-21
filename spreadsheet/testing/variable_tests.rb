require_relative '../structures/primatives.rb'
require_relative '../structures/serializer.rb'
require_relative '../structures/evaluator.rb'
require_relative '../structures/arithmetic.rb'
require_relative '../structures/to_functions.rb'
require_relative '../structures/logical_ops.rb'
require_relative '../structures/bitwise_ops.rb'
require_relative '../structures/relational_ops.rb'
require_relative '../structures/cell_l_r_values.rb'
require_relative '../structures/statistical_functions.rb'
require_relative '../structures/grid_runtime.rb'
require_relative '../structures/variables.rb'
require_relative '../interpreter/lexer.rb'
require_relative '../interpreter/parser.rb'

cereal = Serializer.new()
evalu = Evaluator.new()
g = Grid.new()
runtime = Runtime.new(g)
grid = runtime.grid

# varA = AssignVariable.new("new_me", IntegerP.new(1))
# var = Variable.new("new_me")
# p varA.traverse(cereal, nil)
# p varA.traverse(evalu, runtime)
# p var.traverse(cereal, nil)
# p var.traverse(evalu, runtime)

# source_text = "new_me = 200 + 18 - 3\n_l3ha_rris = 13 + new_me\n"
# lexer = Lexer.new(source_text)
# parser = Parser.new(lexer.lex)
# node = parser.parse

# puts node.traverse(cereal, nil)
# p node.traverse(evalu, runtime)

# source_text = "if (1 == 0) 1 + 1 + 2 elsif (100 == 1) 2 + 3 else true end"
# source_text = "if (1 == 0) 1 + 1 + 2 elsif (100 == 1) 2 + 3 else true end if (1 == 1) \"hello\" end"
# lexer = Lexer.new(source_text)
# parser = Parser.new(lexer.lex)
# node = parser.parse

# p node.expressions[0].if_block
# puts "\n"
# p node.expressions[0].condition
# puts "\n"
# p node.expressions[0].else_block
# puts "\n"
# p node.traverse(evalu, runtime)

# puts node.traverse(cereal, nil)
# p node.traverse(evalu, runtime)

grid.setCell(CellAddressP.new(0,0),"test", IntegerP.new(10), runtime)
grid.setCell(CellAddressP.new(0,1),"test", IntegerP.new(100), runtime)

source_text = "
count = 0
for value in [0, 0]..[0, 1]
  if (count < 1)
    count = count + 1
  end
  count
end"
lexer = Lexer.new(source_text)
parser = Parser.new(lexer.lex)
node = parser.parse
# p node
p node.traverse(evalu, runtime)

