#ASSIGNVARIABLE CLASS-------------------------------------
class AssignVariable
  attr_reader :variable, :value
  
  def initialize(variable, value)
    @variable = variable
    @value = value
  end
  
  def traverse(visitor, payload)
    visitor.visit_assign_variable(self, payload)
  end
end

#REFERENCEVARIABLE CLASS-------------------------------------
class Variable
  attr_reader :variable
  
  def initialize(variable)
    @variable = variable
  end
  
  def traverse(visitor, payload)
    visitor.visit_variable(self, payload)
  end
end
