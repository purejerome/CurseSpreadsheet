class Conditional
  attr_reader :if_block, :else_block, :condition
  
  def initialize(if_block, condition, else_block)
    @if_block = if_block
    @else_block = else_block
    @condition = condition
  end
  
  def traverse(visitor, payload)
    visitor.visit_conditional(self, payload)
  end
end

class ForLoop
  attr_reader :variable, :cell1, :cell2, :block
  
  def initialize(variable, cell1, cell2, block)
    @variable = variable
    @cell1 = cell1
    @cell2 = cell2
    @block = block
  end
  
  def traverse(visitor, payload)
    visitor.visit_for_loop(self, payload)
  end
end
