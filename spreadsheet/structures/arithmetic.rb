require_relative "u_b_superclass.rb"
#ADDITION CLASS-------------------------------------
class Addition < Binary
  
  def traverse(visitor, payload)
    visitor.visit_add(self, payload)
  end
end

#SUBTRACTION CLASS-------------------------------------
class Subtraction < Binary
  
  def traverse(visitor, payload)
    visitor.visit_sub(self, payload)
  end
end

#MULTIPLICATION CLASS-------------------------------------
class Multiplication < Binary
  
  def traverse(visitor, payload)
    visitor.visit_multi(self, payload)
  end
end

#DIVISION CLASS-------------------------------------
class Division < Binary
  
  def traverse(visitor, payload)
    visitor.visit_div(self, payload)
  end
end

#MODULO CLASS-------------------------------------
class Modulo < Binary
  
  def traverse(visitor, payload)
    visitor.visit_mod(self, payload)
  end
end

#EXPONENT CLASS-------------------------------------
class Exponent < Binary
  
  def traverse(visitor, payload)
    visitor.visit_exp(self, payload)
  end
end

#NEGATION CLASS-------------------------------------
class Negation < Unary
  
  def traverse(visitor, payload)
    visitor.visit_neg(self, payload)
  end
end
