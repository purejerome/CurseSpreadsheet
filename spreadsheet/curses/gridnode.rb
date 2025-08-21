require_relative '../structures/cell_l_r_values.rb'
require_relative '../structures/grid_runtime.rb'
require_relative '../structures/primatives.rb'
class GridNode
  attr_accessor :position, :l_val, :r_val, :text_content, :up, :down, :left, :right, :row, :column, :insert_pos, :max_insert_x, :max_insert_y, :runtime
  attr_reader :output_message
  def initialize(position, row, column, runtime)
    intR = IntegerP.new(row)
    intC = IntegerP.new(column)
    @row = row
    @column = column
    @position = position
    @l_val = CellLValue.new(intR, intC)
    @r_val = CellRValue.new(intR, intC)
    @up = nil
    @down = nil
    @left = nil
    @right = nil
    @text_content = ""
    @output_message = ""
    @insert_pos = 0
    @max_insert_x = 1
    @max_insert_y = 1
    @runtime = runtime
  end
  
  def output_message=(node)
    if node.respond_to?(:sValue)
      @output_message = node.sValue.to_s
    elsif node.respond_to?(:value)
      @output_message = node.value.to_s
    elsif node.respond_to?(:bool)
      @output_message = node.bool.to_s
    else
      @output_message = node
    end
  end
end
