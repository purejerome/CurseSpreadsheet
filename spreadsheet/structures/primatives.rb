
#INTEGER CLASS-------------------------------------
class IntegerP
  attr_reader :value
  
  def initialize(value)
    @value = value
  end
  
  def traverse(visitor, payload)
    visitor.visit_intp(self, payload)
  end
end

#FLOAT CLASS-------------------------------------
class FloatP
  attr_reader :value
  
  def initialize(value)
    @value = value
  end
  
  def traverse(visitor, payload)
    visitor.visit_floatp(self, payload)
  end
end

#BOOLEAN CLASS-------------------------------------
class BooleanP
  attr_reader :bool
  
  def initialize(bool)
    @bool = bool
  end
  
  def traverse(visitor, payload)
    visitor.visit_boolp(self, payload)
  end
end


#STRING CLASS-------------------------------------
class StringP
  attr_reader :sValue
  
  def initialize(value)
    @sValue = value.to_s
  end
  
  def traverse(visitor, payload)
    visitor.visit_stringp(self, payload)
  end
end


#CELL ADDRESS CLASS-------------------------------------
class CellAddressP
  attr_reader :row, :column
  
  def initialize(row, column)
    @row = row
    @column = column
  end
  
  def traverse(visitor, payload)
    visitor.visit_cell_addr(self, payload)
  end
end
