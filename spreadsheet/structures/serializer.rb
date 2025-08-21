require_relative 'evaluator.rb'

#SERIALIZER CLASS--------------------------------
class Serializer
  def visit_intp(node, payload)
    return "#{node.value}"
  end
  
  def visit_floatp(node, payload)
    return "#{node.value}"
  end
  
  def visit_stringp(node, payload)
    return "#{node.sValue}"
  end
  
  def visit_cell_addr(node, payload)
    return "(#{node.row} #{node.column})"
  end
  
  def visit_boolp(node, payload)
    boolVal = node.bool 
    return "bool(#{boolVal})"
  end
  
  def visit_cell_l_val(node, payload)
    row = node.row.traverse(self, payload)
    column = node.column.traverse(self, payload)
    
    return "LVAL(#{row},#{column})"
  end
  
  def visit_cell_r_val(node, payload)
    row = node.row.traverse(self, payload)
    column = node.column.traverse(self, payload)
      
    return "RVAL(#{row},#{column})"
  end
  
  def visit_block(node, payload)
    final_string = ""
    for node in node.expressions
      final_string += node.traverse(self, payload) + "\n"
    end
    return final_string
  end
  
  def visit_assign_variable(node, payload)
    return "#{node.variable} = #{node.value.traverse(self, payload)}"
  end
  
  def visit_variable(node, payload)
    return "#{node.variable}"
  end
  
  def visit_add(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)  
    
    return "(#{l} + #{r})"
  end
  
  def visit_sub(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)  
    
    return "(#{l} - #{r})"
  end
  
  def visit_multi(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)  
    
    return "(#{l} x #{r})"
  end
  
  def visit_div(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)  
    
    return "(#{l} / #{r})"
  end
  
  def visit_mod(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)  
    
    return "#{l} % #{r}"
  end
  
  def visit_exp(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)  
    
    return "#{l} ^ #{r}"
  end
  
  def visit_to_intp(node, payload)
    normalTrav = node.operand.traverse(self, payload)
    
    return "toInt(#{normalTrav})"
  end
  
  def visit_to_floatp(node, payload)
    normalTrav = node.operand.traverse(self, payload)
    
    return "toFloat(#{normalTrav})"
  end
  
  def visit_neg(node, payload)
    normalTrav = node.operand.traverse(self, payload)
    
    return "neg(#{normalTrav})"
  end
  
  def visit_and(node, payload)
    b1 = node.operandL.traverse(self, payload)
    b2 = node.operandR.traverse(self, payload)
    
    return "#{b1} && #{b2}"
  end
  
  def visit_or(node, payload)
    b1 = node.operandL.traverse(self, payload)
    b2 = node.operandR.traverse(self, payload)
    
    return "#{b1} || #{b2}"
  end
  
  def visit_not(node, payload)
    b1 = node.operand.traverse(self, payload)
    
    return "!#{b1}"
  end
  
  def visit_bit_and(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return "#{v1} & #{v2}"
  end
  
  def visit_bit_or(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return "#{v1} | #{v2}"
  end
  
  def visit_bit_not(node, payload)
    v1 = node.operand.traverse(self, payload)
    
    return "~#{v1}"
  end
  
  def visit_bit_xor(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return "#{v1} ^ #{v2}"
  end
  
  def visit_bit_l_shift(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return "#{v1} << #{v2}"
  end
  
  def visit_bit_r_shift(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return "#{v1} >> #{v2}"
  end
  
  def visit_equals(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return "#{v1} == #{v2}"
  end
  
  def visit_not_equals(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return "#{v1} != #{v2}"
  end
  
  def visit_less_than(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return "#{v1} < #{v2}"
  end
  
  def visit_less_than_equals(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return "#{v1} <= #{v2}"
  end
  
  def visit_greater_than(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return "#{v1} > #{v2}"
  end
  
  def visit_greater_than_equals(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return "#{v1} >= #{v2}"
  end
  
  def visit_max(node, payload)
    cell1 = node.range1.traverse(self, payload)
    cell2 = node.range2.traverse(self, payload)
    
    return "MAX{(#{cell1}, #{cell2})}"
  end
  
  def visit_min(node, payload)
    cell1 = node.range1.traverse(self, payload)
    cell2 = node.range2.traverse(self, payload)
    
    return "MIN{(#{cell1}, #{cell2})}"
  end
  
  def visit_sum(node, payload)
    cell1 = node.range1.traverse(self, payload)
    cell2 = node.range2.traverse(self, payload)
    
    return "SUM{(#{cell1}, #{cell2})}"
  end
  
  def visit_mean(node, payload)
    cell1 = node.range1.traverse(self, payload)
    cell2 = node.range2.traverse(self, payload)
    
    return "MEAN{(#{cell1}, #{cell2})}"
  end
end
