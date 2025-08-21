require_relative '../structures/primatives.rb'
require_relative '../structures/arithmetic.rb'
require_relative '../structures/to_functions.rb'
require_relative '../structures/logical_ops.rb'
require_relative '../structures/bitwise_ops.rb'
require_relative '../structures/relational_ops.rb'
require_relative '../structures/cell_l_r_values.rb'
require_relative '../structures/statistical_functions.rb'
require_relative '../structures/variables.rb'
require_relative '../structures/block.rb'
require_relative '../structures/conditional_and_loops.rb'
require_relative 'lexer.rb'

class Parser
    def initialize(tokens)
        @tokens = tokens
        @i = 0
    end
    
    def has(type)
        @i < @tokens.size && @tokens[@i].type == type
    end
    
    def ahead_has(type)
        @i + 1 < @tokens.size && @tokens[@i + 1].type == type
    end
    
    def advance
        @i += 1
    end
    
    def is_reserved_word
        @tokens[@i].source_text == "true" || @tokens[@i].source_text == "false" || @tokens[@i].source_text == "int" ||
        @tokens[@i].source_text == "float" || @tokens[@i].source_text == "if" || @tokens[@i].source_text == "else" ||
        @tokens[@i].source_text == "end" || @tokens[@i].source_text == "MAX" || @tokens[@i].source_text == "MIN" ||
        @tokens[@i].source_text == "SUM" || @tokens[@i].source_text == "MEAN" || @tokens[@i].source_text == "for" || @tokens[@i].source_text == "elsif" ||
        @tokens[@i].source_text == "in"
    end
    
    def source_text_equals(comp_text)
        @tokens[@i].source_text == comp_text
    end
    
    def cell_eval
        advance
        leftVal = level0 #change to level0
        if !has(:comma)
            raise "Missing separator."
        end
        advance
        rightVal = level0 #change to level0
        if !has(:right_bracket)
            raise "Missing closing bracket."
        end
        return [leftVal, rightVal]
    end
    
    def cast_int_float_eval
        if has(:left_parenthesis)
            advance
            retVal = level0
            if !has(:right_parenthesis)
                raise "Missing right paranthesis"
            end
            return retVal
        end
    end
    
    def levelblock
        expressions = []
        while @i < @tokens.size
            break if has(:keyword) && (source_text_equals("end") || source_text_equals("else") )
            new_block = levelassign
            if new_block != nil
                expressions.push(new_block)
            end
            break if has(:keyword) && (source_text_equals("elsif") )
        end
        return Block.new(expressions)
    end
    
    def levelassign
        if has(:keyword) && ahead_has(:assign_equals)
            if is_reserved_word
                raise "Cannot name your variable a keyword"
            end
            a_variable = @tokens[@i].source_text
            advance
            advance
            value = levelloop
            return AssignVariable.new(a_variable, value)
        else
            return levelloop
        end
    end
    
    def levelloop
        if has(:keyword) && source_text_equals("for")
            advance
            if has(:keyword) && !is_reserved_word
                variable = @tokens[@i].source_text
            else
                raise "Cannot use reserved words for variable names"
            end
            advance
            if ( has(:keyword) && !source_text_equals("in") ) || !has(:keyword)
                raise "Must contain the key word in when using a for loop"
            end
            advance
            cell1 = levelcondition
            if !has(:range)
                raise "Must use range when using for loops"
            end
            advance
            cell2 = levelcondition
            block = levelblock
            if ( has(:keyword) && !source_text_equals("end") ) || !has(:keyword)
                raise "Missing end keyword"
            end
            advance
            return ForLoop.new(variable, cell1, cell2, block)
        else
            levelcondition
        end
    end
    
    def levelcondition
        if has(:keyword) && ( source_text_equals("if") || source_text_equals("elsif"))
            og_condition = @tokens[@i].source_text
            advance
            if !has(:left_parenthesis)
                raise "Missing parenthesis"
            end
            advance
            condition = level0
            if !has(:right_parenthesis)
                raise "Missing parenthesis"
            end
            advance
            block = levelblock
            block2 = nil
            if has(:keyword) && source_text_equals("else")
                advance
                block2 = levelblock
            else
                block2 = levelblock
            end
            
            if @tokens[@i] == nil || (has(:keyword) && !source_text_equals("end") && og_condition == "if")
                raise "Must end conditionals with the end keyword"
            elsif og_condition == "if"
                advance
            end
            return Conditional.new(block, condition, block2)
        else
            return level0
        end
    end
    
    def level0 # and level
        left = level1
        while has(:or)
            advance
            right = level1
            left = Or.new(left, right)
        end
        return left
    end
    
    def level1 # and level
        left = level2
        while has(:and)
            advance
            right = level2
            left = And.new(left, right)
        end
        return left
    end
    
    def level2 # bit or level
        left = level3
        while has(:bit_or)
            advance
            right = level3
            left = BitOr.new(left, right)
        end
        return left
    end

    def level3 # bit xor level
        left = level4
        while has(:bit_xor)
            advance
            right = level4
            left = BitXor.new(left, right)
        end
        return left
    end
    
    def level4 # bit and level
        left = level5
        while has(:bit_and)
            advance
            right = level5
            left = BitAnd.new(left, right)
        end
        return left
    end
    
    def level5 #equals level
        left = level6
        while has(:equals_sign) || has(:not_equals_sign)
            if has(:equals_sign)
                advance
                right = level6
                left = Equals.new(left, right)
            elsif has(:not_equals_sign)
                advance
                right = level6
                left = NotEquals.new(left, right)
            end
        end
        return left
    end

    def level6 #less than greater than level
        left = level7
        while has(:less_than) || has(:less_than_equals) || has(:greater_than) || has(:greater_than_equals)
            if has(:less_than)
                advance
                right = level7
                left = LessThan.new(left, right)
            elsif has(:less_than_equals)
                advance
                right = level7
                left = LessThanEquals.new(left, right)
            elsif has(:greater_than)
                advance
                right = level7
                left = GreaterThan.new(left, right)
            elsif has(:greater_than_equals)
                advance
                right = level7
                left = GreaterThanEquals.new(left, right)
            end
        end
        return left
    end
    
    def level7 #left and right shift level
        left = level8
        while has(:left_shift) || has(:right_shift)
            if has(:left_shift)
                advance
                right = level8
                left = BitLShift.new(left, right)
            elsif has(:right_shift)
                advance
                right = level8
                left = BitRShift.new(left, right)
            end
        end
        return left
    end

    def level8 #add and sub level
        left = level9
        while has(:plus_sign) || has(:minus_sign)
            if has(:plus_sign)
                advance
                right = level9
                left = Addition.new(left, right)
            elsif has(:minus_sign)
                advance
                right = level9
                left = Subtraction.new(left, right)
            end
        end
        return left
    end
    
    def level9 #multi, div and mod level
        left = level10
        while has(:multiply_sign) || has(:divide_sign) || has(:modulo_sign)
            if has(:multiply_sign)
                advance
                right = level10
                left = Multiplication.new(left, right)
            elsif has(:divide_sign)
                advance
                right = level10
                left = Division.new(left, right)
            elsif has(:modulo_sign)
                advance
                right = level10
                left = Modulo.new(left, right)
            end
        end
        return left
    end
    
    def level10 # the exponent level
        left = level11
        if has(:exponent_sign)
            advance
            right = level10
            return Exponent.new(left, right)
        else
            return left
        end
    end
    
    def level11 # the not level
        if has(:not)
            advance
            right = level11
            return Not.new(right)
        elsif has(:bit_not)
            advance
            right = level11
            return BitNot.new(right)
        else
            return level12
        end
    end
    
    def level12 # the last level
        retNode = nil
        if has(:integer)
            retNode = IntegerP.new(@tokens[@i].source_text.to_i)
        elsif has(:float)
            retNode = FloatP.new(@tokens[@i].source_text.to_f)
        elsif has(:string)
            retNode = StringP.new(@tokens[@i].source_text)
        elsif has(:minus_sign)
            advance
            if has(:integer)
                retNode = IntegerP.new(@tokens[@i].source_text.to_i * -1)
            elsif has(:float)
                retNode = FloatP.new(@tokens[@i].source_text.to_f * -1)
            else
                raise "Must have integer or float after a negative sign"
            end
        elsif has(:keyword)
            string = @tokens[@i].source_text
            if string == "int"
                advance
                retNode = To_IntegerP.new(cast_int_float_eval)
            elsif string == "float"
                advance
                retNode = To_FloatP.new(cast_int_float_eval)
            elsif string == "true" || string == "false"
                retNode = BooleanP.new(string == "true" ? true : false)
            elsif string == "MAX" || string == "MIN" || string == "SUM" || string == "MEAN"
                advance
                if has(:left_bracket)
                    advance
                    val1 = level11
                    if !has(:comma)
                        raise "Missing separator."
                    end
                    advance
                    val2 = level11
                    if !has(:right_bracket)
                        raise "Missing closing bracket."
                    end
                    case string
                    when "MAX"
                        retNode =  Max.new(val1, val2)
                    when "MIN"
                        retNode =  Min.new(val1, val2)
                    when "SUM"
                        retNode =  Sum.new(val1, val2)
                    when "MEAN"
                        retNode =  Mean.new(val1, val2)
                    end
                end
            else
                if !is_reserved_word
                    retNode =  Variable.new(string)
                end
            end
        elsif has(:left_bracket)
            vals = cell_eval
            retNode = CellLValue.new(*vals)
        elsif has(:pound)
            advance
            if has(:left_bracket)
                vals = cell_eval
                retNode = CellRValue.new(*vals)
            end
        elsif has(:left_parenthesis)
            advance
            if @tokens[@i].type != :right_parenthesis
                inside = level0
            end 
            if !has(:right_parenthesis)
                raise "Missing right parenthesis"
            end
            retNode = inside
        end
        # advance
        if !source_text_equals("end") && !source_text_equals("else") && !source_text_equals("elsif")
            advance
        end
        return retNode
    end
    
    def parse
        retNode = levelblock
        if @i < @tokens.size
            raise "Error in parsing the code(possiblly more than one expression found in the cell)"
        end
        return retNode
    end
end 
