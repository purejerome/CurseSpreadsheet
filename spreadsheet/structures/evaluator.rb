#EVALUATOR CLASS--------------------------------
class Evaluator
  def visit_intp(node, payload)
    return node
  end
  
  def visit_floatp(node, payload)
    return node
  end
  
  def visit_stringp(node, payload)
    return node
  end
  
  def visit_cell_addr(node, payload)
    return node
  end
  
  def visit_boolp(node, payload)
    retBool = false
    b = node.bool
    if b.is_a?(TrueClass) || b.is_a?(FalseClass)
      retBool = b
    elsif b.is_a?(Integer) || b.is_a?(Float)
      retBool = b != 0
    else
      raise ArgumentError, "Booleans can only be true or false values, or numbers"
    end
    return BooleanP.new(retBool)
  end
  
  #converts float node into int node for cells if possible
  def conv_float_cell_val(node)
    retNode = node
    if node.is_a?(FloatP)
      val = node.value
      if val % 1 == 0
        retNode = IntegerP.new(val.to_i)
      end
    end
    return retNode
  end
  
  def visit_cell_l_val(node, payload)
    row = conv_float_cell_val(node.row.traverse(self, payload))
    column = conv_float_cell_val(node.column.traverse(self, payload))
    
    if !row.is_a?(IntegerP) or !column.is_a?(IntegerP)
      return ArgumentError, "Must have integer values to access grid"
    else
      return CellAddressP.new(row.value, column.value)
    end
  end
  
  def visit_cell_r_val(node, payload)
    row = conv_float_cell_val(node.row.traverse(self, payload))
    column = conv_float_cell_val(node.column.traverse(self, payload))
    
    if !row.is_a?(IntegerP) or !column.is_a?(IntegerP)
      return ArgumentError, "Must have integer values to access grid"
    else
      return payload.grid.getCell(CellAddressP.new(row.value, column.value))
    end
  end
  
  def visit_block(node, payload)
    finalRet = nil
    for node in node.expressions
      finalRet = node.traverse(self, payload)
    end
    return finalRet
  end
  
  def visit_assign_variable(node, payload)
    payload.variables[node.variable] = node.value.traverse(self, payload)
  end
  
  def visit_variable(node, payload)
    if !payload.variables.include?(node.variable)
      raise ArgumentError, "Variable #{node.variable} does not exsist"
    else
      return payload.variables[node.variable]
    end
  end
  
  def visit_conditional(node, payload)
    condition_result = node.condition&.traverse(self, payload)
    if !condition_result.is_a?(BooleanP)
      raise "Must use a condition with if statments"
    end
    
    if condition_result.bool == true
      node.if_block.traverse(self, payload)
    else
      node.else_block.traverse(self, payload)
    end
  end
  
  def visit_for_loop(node, payload)
    # AssignVariable.new(node.variable, 0).traverse(self, payload)
    payload.variables[node.variable] = 0
    variable = Variable.new(node.variable)
    
    cell1 = node.cell1.traverse(self, payload)
    cell2 = node.cell2.traverse(self, payload)
    
    are_cell_prims(cell1, cell2)
    
    row1 = [cell1.row, cell2.row].min
    row2 = [cell1.row, cell2.row].max
    
    col1 = [cell1.column, cell2.column].min
    col2 = [cell1.column, cell2.column].max
    
    returnEval = nil
    
    (row1..row2).each do |row|
      (col1..col2).each do |col|
        # AssignVariable.new(node.variable, payload.grid.getCell(CellAddressP.new(row, col))).traverse(self, payload)
        payload.variables[node.variable] = payload.grid.getCell(CellAddressP.new(row, col))
        returnEval = node.block.traverse(self, payload)
      end
    end
    return returnEval
  end
  
  #helper function for arthimetic functions
  def arithmetic_evaluator(l, r, operator)
    if l.is_a?(StringP) && r.is_a?(StringP) && operator == :+
      return StringP.new(l.sValue + r.sValue)
    elsif l.is_a?(IntegerP) && r.is_a?(IntegerP)
      return IntegerP.new(l.value.send(operator, r.value))
    elsif l.is_a?(FloatP) && r.is_a?(FloatP) || l.is_a?(IntegerP) && r.is_a?(FloatP) || l.is_a?(FloatP) && r.is_a?(IntegerP)
      return FloatP.new(l.value.send(operator, r.value))
    else 
      raise ArgumentError, "Incorrect type(s) used in expression"
    end
  end
  
  def visit_add(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)
    
    return arithmetic_evaluator(l, r, :+)
  end
  
  def visit_sub(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)
    
    return arithmetic_evaluator(l, r, :-)
  end
  
  def visit_multi(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)
    
    return arithmetic_evaluator(l, r, :*)
  end
  
  def visit_div(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)
    
    if r.is_a?(IntegerP) || r.is_a?(FloatP)
      if r.value == 0
        raise ZeroDivisionError, "Cannot divide a number by 0"
      end
    end
    
    return arithmetic_evaluator(l, r, :/)
  end
  
  def visit_mod(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)
    
    return arithmetic_evaluator(l, r, :%)
  end
  
  def visit_exp(node, payload)
    l = node.operandL.traverse(self, payload)
    r = node.operandR.traverse(self, payload)
    
    return arithmetic_evaluator(l, r, :**)
  end
  
  def visit_neg(node, payload)
    num = node.operand.traverse(self, payload)
    if num.is_a?(IntegerP) || num.is_a?(FloatP)
      val = num.value * -1
      return num.is_a?(IntegerP) ? IntegerP.new(val) : FloatP.new(val)
    else
      raise ArgumentError, "Incorrect type used in expression, can only negate IntegerP into FloatP"
    end
  end
  
  def visit_to_intp(node, payload)
    num = node.operand.traverse(self, payload)
    if num.is_a?(FloatP) || num.is_a?(IntegerP)
      return IntegerP.new(num.value.to_i)
    else
      raise ArgumentError, "Incorrect type used in expression, can only convert FloatP into IntegerP"
    end
  end
  
  def visit_to_floatp(node, payload)
    num = node.operand.traverse(self, payload)
    if num.is_a?(IntegerP) || num.is_a?(FloatP)
      return FloatP.new(num.value.to_f)
    else
      raise ArgumentError, "Incorrect type used in expression, can only convert IntegerP into FloatP"
    end
  end
  
  #helper function for logical comparisons
  # def logical_evaluator(b1, b2, comparator)
  #   #handles the case of ! function, a "sudo Boolean" to allow the other Boolean to be checked in the if statement
  #   b2 ||= BooleanP.new(false)
    
  #   if b1.is_a?(BooleanP) && b2.is_a?(BooleanP)
  #     case comparator
  #     when :and
  #       result = b1.bool && b2.bool
  #     when :or
  #       result = b1.bool || b2.bool
  #     when :not
  #       result = !b1.bool
  #     end
  #     return BooleanP.new(result)
  #   else
  #     raise ArgumentError, "Must be boolean variables"
  #   end
  # end
  
  def visit_and(node, payload)
    b1 = node.operandL.traverse(self, payload)
    b2 = node.operandR.traverse(self, payload)
    if b1.is_a?(BooleanP) && b2.is_a?(BooleanP)
      if b1.bool == true
        result = b2.bool
      else
        result = false
      end
      return BooleanP.new(result)
    else
      raise ArgumentError, "Must be boolean variables"
    end
  end
  
  def visit_or(node, payload)
    b1 = node.operandL.traverse(self, payload)
    b2 = node.operandR.traverse(self, payload)
    
    if b1.is_a?(BooleanP) && b2.is_a?(BooleanP)
      if b1.bool == false
        result = b2.bool
      else
        result = true
      end
      return BooleanP.new(result)
    else
      raise ArgumentError, "Must be boolean variables"
    end
  end
  
  def visit_not(node, payload)
    b1 = node.operand.traverse(self, payload)
    if b1.is_a?(BooleanP)
      return BooleanP.new(!b1.bool)
    else
      raise ArgumentError, "Must be boolean variables"
    end
  end
  
  #helper function for bitwise functions
  def bit_evaluator(v1, v2, operator)
    #handles the case of ~ function, a "sudo Int" to allow the other int to be check in the if statement
    v2 ||= IntegerP.new(0)
    
    if v1.is_a?(IntegerP) && v2.is_a?(IntegerP)
      result = operator == :~ ? v1.value.send(operator) : v1.value.send(operator, v2.value)
      return IntegerP.new(result)
    else
      raise ArgumentError, "Must use only Integers"
    end
  end
  
  def visit_bit_and(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return bit_evaluator(v1, v2, :&)
  end
  
  def visit_bit_or(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return bit_evaluator(v1, v2, :|)
  end
  
  def visit_bit_not(node, payload)
    v1 = node.operand.traverse(self, payload)
    
    return bit_evaluator(v1, nil, :~)
  end
  
  def visit_bit_xor(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return bit_evaluator(v1, v2, :^)
  end
  
  def visit_bit_l_shift(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    if v2.is_a?(IntegerP) && v2.value >= 0
      return bit_evaluator(v1, v2, :<<)
    else
      raise ArgumentError, "Must use only positive Integers"
    end
  end
  
  def visit_bit_r_shift(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    if v2.is_a?(IntegerP) && v2.value >= 0
      return bit_evaluator(v1, v2, :>>)
    else
      raise ArgumentError, "Must use only positive Integers"
    end
  end
  
  #helper function for relational comparisons
  def relational_evaluator(v1, v2, comparator)
    if v1.is_a?(StringP) && v2.is_a?(StringP)
      result = v1.sValue.send(comparator, v2.sValue)
      return BooleanP.new(result)
    elsif (v1.is_a?(IntegerP) || v1.is_a?(FloatP)) && (v2.is_a?(IntegerP) || v2.is_a?(FloatP))
      result = v1.value.send(comparator, v2.value)
      return BooleanP.new(result)
    elsif v1.is_a?(BooleanP) && v2.is_a?(BooleanP)
      if comparator == :== || comparator == :!=
        result = v1.bool.send(comparator, v2.bool)
        return BooleanP.new(result)
      else
        raise ArgumentError, "Cannot do \">\", \"<\", or any other comparison besides \"==\" with booleans"
      end
    else
      raise ArgumentError, "Must compare either Floats or Integers, two Strings, or two Booleans"
    end
  end
  
  def visit_equals(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return relational_evaluator(v1, v2, :==)
  end
  
  def visit_not_equals(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return relational_evaluator(v1, v2, :!=)
  end
  
  def visit_less_than(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return relational_evaluator(v1, v2, :<)
  end
  
  def visit_less_than_equals(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return relational_evaluator(v1, v2, :<=)
  end
  
  def visit_greater_than(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return relational_evaluator(v1, v2, :>)
  end
  
  def visit_greater_than_equals(node, payload)
    v1 = node.operandL.traverse(self, payload)
    v2 = node.operandR.traverse(self, payload)
    
    return relational_evaluator(v1, v2, :>=)
  end
  
  #confirms that the following statstical functions are using cell Lvalues as parameters
  def confirm_cell_Lvalue(node)
    if !node.range1.is_a?(CellLValue) || !node.range2.is_a?(CellLValue)
      return ArgumentError, "Must use two Cell L Values"
    end
  end
  
  # helper function for min and max functions
  def compare_min_max(cellVal, returnCellVal, comparator)
    return cellVal.send(comparator, returnCellVal)
  end
  
  def are_cell_prims(node1, node2)
    return node1.is_a?(CellAddressP) && node2.is_a?(CellAddressP)
  end
  
  #another helper function for min and max functions
  def find_max_or_min(row1, row2, col1, col2, payload, comparator)
    returnCell = nil
    
    (row1..row2).each do |row|
      (col1..col2).each do |col|
        cell = payload.grid.getCell(CellAddressP.new(row, col))
        if cell.is_a?(IntegerP) || cell.is_a?(FloatP)
          if (returnCell == nil) || compare_min_max(cell.value, returnCell.value, comparator)
            returnCell = cell
          end
        end
      end
    end
    return returnCell
  end
  
  def visit_max(node, payload)
    confirm_cell_Lvalue(node)
    
    range1 = node.range1.traverse(self, payload)
    range2 = node.range2.traverse(self, payload)
    
    are_cell_prims(range1, range2)
    
    row1 = [range1.row, range2.row].min
    row2 = [range1.row, range2.row].max
    
    col1 = [range1.column, range2.column].min
    col2 = [range1.column, range2.column].max
    
    maxVal = find_max_or_min(row1, row2, col1, col2, payload, :>)
    
    if maxVal == nil
      raise RuntimeError, "No max value found"
    end
    
    return maxVal
  end
  
  def visit_min(node, payload)
    confirm_cell_Lvalue(node)
    
    range1 = node.range1.traverse(self, payload)
    range2 = node.range2.traverse(self, payload)
    
    are_cell_prims(range1, range2)
    
    row1 = [range1.row, range2.row].min
    row2 = [range1.row, range2.row].max
    
    col1 = [range1.column, range2.column].min
    col2 = [range1.column, range2.column].max
    
    minVal = find_max_or_min(row1, row2, col1, col2, payload, :<)
    
    if minVal == nil
      raise RuntimeError, "No min value found"
    end
    
    return minVal
  end
  
  #helper function for sum and mean
  def find_sum_or_mean(row1, row2, col1, col2, payload, findMean)
    sum = 0
    count = 0
    floatFound = false
    
    (row1..row2).each do |row|
      (col1..col2).each do |col|
        cell = payload.grid.getCell(CellAddressP.new(row, col))
        if cell.is_a?(FloatP)
          floatFound = true
          sum += cell.value
          count += 1
        elsif cell.is_a?(IntegerP)
          sum += cell.value
          count += 1
        end
      end
    end
    sum = findMean ? sum / count : sum
    retSum = floatFound ? FloatP.new(sum) : IntegerP.new(sum)
    return retSum
  end
  
  def visit_sum(node, payload)
    confirm_cell_Lvalue(node)
    
    range1 = node.range1.traverse(self, payload)
    range2 = node.range2.traverse(self, payload)
    
    are_cell_prims(range1, range2)
    
    row1 = [range1.row, range2.row].min
    row2 = [range1.row, range2.row].max
    
    col1 = [range1.column, range2.column].min
    col2 = [range1.column, range2.column].max
    
    sum = find_sum_or_mean(row1, row2, col1, col2, payload, false)
    
    return sum
  end
  
  def visit_mean(node, payload)
    confirm_cell_Lvalue(node)
    
    floatFound = false
    
    range1 = node.range1.traverse(self, payload)
    range2 = node.range2.traverse(self, payload)
    
    are_cell_prims(range1, range2)
    
    row1 = [range1.row, range2.row].min
    row2 = [range1.row, range2.row].max
    
    col1 = [range1.column, range2.column].min
    col2 = [range1.column, range2.column].max
    
    sum = find_sum_or_mean(row1, row2, col1, col2, payload, true)
    
    return sum
  end
end
