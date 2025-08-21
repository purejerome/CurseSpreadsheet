require_relative "u_b_superclass.rb"
#FLOAT TO INT CLASS-------------------------------------
class To_IntegerP < Unary

  def traverse(visitor, payload)
    visitor.visit_to_intp(self, payload)
  end
end

#iNT TO FLOAT CLASS-------------------------------------
class To_FloatP < Unary

  def traverse(visitor, payload)
    visitor.visit_to_floatp(self, payload)
  end
end
