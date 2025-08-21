require_relative 'token.rb'
class Lexer
    def initialize(source)
        @source = source
        @i = 0
        @token_so_far = ''
        @tokens = []
    end
    
    def has(target)
        return @source[@i] != nil && @source[@i] == target
    end
    
    def next_has(target)
        return @source[@i + 1] != nil && @source[@i + 1] == target
    end
    
    def has_alphabetic
        return @source[@i] != nil && ('a' <= @source[@i].downcase && @source[@i].downcase <= 'z')
    end
    
    def has_otherwise(avoid_type)
        return @source[@i] != nil && (@source[@i].downcase != avoid_type)
    end
    
    def has_numeric
        return @source[@i] != nil && ('0' <= @source[@i] && @source[@i] <= '9')
    end
    
    def skip
        @i += 1
    end
    
    def capture
        @token_so_far += @source[@i]
        @i += 1
    end
    
    def emit_token(type, start_i = @i - 1)
        @tokens.push(Token.new(type, @token_so_far, start_i, @i - 1))
        @token_so_far = ''
    end
    
    def has_non_whitespace
        @source[@i] != nil && ![' ', "\t", "\n", "\r", "+", "-", "*", "(", ")", 
        "^", "%", "$", "#", "!", "`", "~", "'", '"', ";", ":", "[", "]", "{", "}", "=", "|", "\\"].include?(@source[@i])
    end
    
    def lex_string(quote_type)
        while has_otherwise(quote_type)
            if has("\\")
                skip
                capture
            elsif has("\n") || has("\t") || has("\b") 
                raise "Cannot have these special characters withoutescape sequence"
            else
                capture
            end
        end
    end
    
    def lex_number(start_index)
        while has_numeric
            capture
        end
        if has('.')
            capture
            if has_numeric
                while has_numeric
                capture
                end
                emit_token(:float, start_index)
            else
                raise "Invalid token, missing number after the decimal"
            end
        else
            emit_token(:integer, start_index)
        end
    end
    
    def lex
        while @i < @source.size
            if has(' ') || has("\n")
                @i += 1
            elsif has('#')
                capture
                emit_token(:pound)
            elsif has('>')
                capture
                if has('=')
                    capture
                    emit_token(:greater_than_equals, @i - 2)
                elsif has('>')
                    capture
                    emit_token(:right_shift, @i - 2)
                else
                    emit_token(:greater_than)
                end
            elsif has('<')
                capture
                if has('=')
                    capture
                    emit_token(:less_than_equals, @i - 2)
                elsif has('<')
                    capture
                    emit_token(:left_shift, @i - 2)
                else
                    emit_token(:less_than)
                end
            elsif has('=')
                capture
                if has('=')
                    capture
                    emit_token(:equals_sign, @i - 2)
                else
                    emit_token(:assign_equals)
                end
            elsif has('!')
                capture
                if has('=')
                    capture
                    emit_token(:not_equals_sign, @i - 2)
                else
                    emit_token(:not)
                end
            elsif has('(')
                capture
                emit_token(:left_parenthesis)
            elsif has(')')
                capture
                emit_token(:right_parenthesis)
             elsif has('[')
                capture
                emit_token(:left_bracket)
             elsif has(']')
                capture
                emit_token(:right_bracket)
            elsif has(',')
                capture
                emit_token(:comma)
            elsif has('&')
                capture
                if has('&')
                    capture
                    emit_token(:and, @i - 2)
                else
                    emit_token(:bit_and)
                end
            elsif has('|')
                capture
                if has('|')
                    capture
                    emit_token(:or, @i - 2)
                else
                    emit_token(:bit_or)
                end
            elsif has('^')
                capture
                emit_token(:bit_xor)
            elsif has('~')
                capture
                emit_token(:bit_not)
            elsif has('+')
                capture
                emit_token(:plus_sign)
            elsif has('-')
                capture
                emit_token(:minus_sign)
            elsif has('*')
                capture
                if has('*')
                    capture
                    emit_token(:exponent_sign, @i - 2)
                else
                    emit_token(:multiply_sign)
                end
            elsif has('/')
                capture
                emit_token(:divide_sign)
            elsif has('%')
                capture
                emit_token(:modulo_sign)
            elsif has(".") && next_has(".")
                capture
                capture
                emit_token(:range)
            elsif has('"')
                index = @i
                skip
                lex_string('"')
                if !has('"')
                    raise "Missing closing quotes"
                end
                skip
                emit_token(:string, index)
            elsif has("'")
                index = @i
                skip
                lex_string("'")
                if !has("'")
                    raise "Missing closing quotes"
                end
                skip
                emit_token(:string, index)
            elsif has_non_whitespace() && !has_numeric()
                index = @i
                while has_non_whitespace()
                    capture
                end
                emit_token(:keyword, index)
            elsif has_numeric()
                index = @i
                lex_number(index)
            else
                raise "Invalid token"
            end
        end
        # p @tokens
        return @tokens
    end 
end
