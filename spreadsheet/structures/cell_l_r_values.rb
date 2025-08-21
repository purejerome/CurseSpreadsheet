#CELL LVALUE CLASS-------------------------------------
class CellLValue
  attr_reader :row, :column
  
  def initialize(row, column)
    @row = row
    @column = column
  end
  
  def traverse(visitor, payload)
    visitor.visit_cell_l_val(self, payload)
  end
end

#CELL RVALUE CLASS-------------------------------------
class CellRValue
  attr_reader :row, :column
  
  def initialize(row, column)
    @row = row
    @column = column
  end
  
  def traverse(visitor, payload)
    visitor.visit_cell_r_val(self, payload)
  end
end
