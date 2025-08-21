require_relative "u_b_superclass.rb"
#AND CLASS-------------------------------------
class And < Binary
  # attr_reader :bool1, :bool2
  
  # def initialize(bool1, bool2)
  #   @bool1 = bool1
  #   @bool2 = bool2
  # end
  
  def traverse(visitor, payload)
    visitor.visit_and(self, payload)
  end
end

#OR CLASS-------------------------------------
class Or < Binary

  def traverse(visitor, payload)
    visitor.visit_or(self, payload)
  end
end

#NOT CLASS-------------------------------------
class Not < Unary
  
  def traverse(visitor, payload)
    visitor.visit_not(self, payload)
  end
end
