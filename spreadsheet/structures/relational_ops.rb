require_relative "u_b_superclass.rb"
#EQUALS CLASS-------------------------------------
class Equals < Binary

  def traverse(visitor, payload)
    visitor.visit_equals(self, payload)
  end
end
#NOT EQUALS CLASS-------------------------------------
class NotEquals < Binary

  def traverse(visitor, payload)
    visitor.visit_not_equals(self, payload)
  end
end
#LESS THAN CLASS-------------------------------------
class LessThan < Binary

  def traverse(visitor, payload)
    visitor.visit_less_than(self, payload)
  end
end
#LESS THAN EQUALS CLASS-------------------------------------
class LessThanEquals < Binary

  def traverse(visitor, payload)
    visitor.visit_less_than_equals(self, payload)
  end
end
#GREATER THAN CLASS-------------------------------------
class GreaterThan < Binary

  def traverse(visitor, payload)
    visitor.visit_greater_than(self, payload)
  end
end
#GREATER THAN EQUALS CLASS-------------------------------------
class GreaterThanEquals < Binary

  def traverse(visitor, payload)
    visitor.visit_greater_than_equals(self, payload)
  end
end
