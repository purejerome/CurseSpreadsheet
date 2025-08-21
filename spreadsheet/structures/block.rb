class Block
  attr_reader :expressions
  def initialize(expressions)
    @expressions = expressions
  end
  
  def traverse(visitor, payload)
    visitor.visit_block(self, payload)
  end
end
