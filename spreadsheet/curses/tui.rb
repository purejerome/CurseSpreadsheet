require 'curses'
require_relative 'drawings.rb'
require_relative '../structures/grid_runtime.rb'
require_relative '../structures/evaluator.rb'
require_relative '../structures/serializer.rb'
require_relative '../structures/primatives.rb'
require_relative '../structures/cell_l_r_values.rb'
require_relative '../interpreter/lexer.rb'
require_relative '../interpreter/parser.rb'
require_relative 'gridnode.rb'
include Curses

class SpreadTui
  def initialize
    init_screen
    start_color
    noecho
    init_pair(1, COLOR_RED, COLOR_WHITE)
    @width = cols
    @height = lines
    @width -= 1 if @width.odd?
    
    @grid_nodes = Set.new
    @global_grid = Grid.new
    # @evaluator = Evaluator.new
    # @serializer = Serializer.new
    @active_node = nil
    
    
    @text_editor = Window.new(@height / 3, @width / 2, 0, 0)
    @output_panel = Window.new(@height / 3, @width / 2, 0, @width / 2 )
    rows_panel_height = ensure_div_by_ten(@height - @output_panel.maxy - 1) + @height / 10 + 1 
    if rows_panel_height + @text_editor.maxy > @height
      grand_total = rows_panel_height + @text_editor.maxy
      rows_panel_height = ensure_div_by_ten(grand_total - (grand_total % @height) - @text_editor.maxy) - 1
    end
    @rows_panel = Window.new(rows_panel_height, @width / 15, @text_editor.maxy - 1, 0)
    @columns_panel = Window.new(@height / 10, @width - @rows_panel.maxx, @text_editor.maxy, @rows_panel.maxx)
    grid_panel_height = rows_panel_height - @columns_panel.maxy - 1
    @grid_panel = Window.new(grid_panel_height, @width - @rows_panel.maxx, (@text_editor.maxy + @columns_panel.maxy),  @rows_panel.maxx)
  end
  
  def ensure_div_by_ten(value)
    value - (value % 10)
  end
  
  def draw_h_line(window, row)
    maxCol = window.maxx
    (0...maxCol).each do |col|
    window.setpos(row, col)
    window.addstr(Drawings::H_LINE)
    end
    # window.refresh
  end
  
  def draw_v_line(window, col)
    maxRow = window.maxy
    (0...maxRow).each do |row|
    window.setpos(row, col)
    window.addstr(Drawings::V_LINE)
    end
    # window.refresh
  end
  
  def draw_corner(window, corner_pos, corner_type)
    if corner_pos == :bottom_right
      window.setpos(window.maxy - 1, window.maxx - 1)
    elsif corner_pos == :bottom_left
      window.setpos(window.maxy - 1, 0)
    elsif corner_pos == :top_left
      window.setpos(0, 0)
    elsif corner_pos == :top_right
      window.setpos(0, window.maxx - 1)
    end
    
    window.addstr(corner_type)
    # window.refresh
  end
  
  def draw_at(window, posY, posX, drawing)
    window.setpos(posY, posX)
    window.addstr(drawing)
    # window.refresh
  end
  
  def draw_chr_at(window, posY, posX, drawing)
    window.setpos(posY, posX)
    window.addchr(drawing)
    # window.refresh
  end
  
  def set_up_boxes
    draw_h_line(@text_editor, @text_editor.maxy - 1)
    draw_h_line(@text_editor, 0)
    draw_v_line(@text_editor, @text_editor.maxx - 1)
    draw_v_line(@text_editor, 0)
    draw_corner(@text_editor, :bottom_right, Drawings::T_UP_CORNER)
    draw_corner(@text_editor, :top_left, Drawings::TOP_LEFT_CORNER)
    draw_at(@text_editor, 0, @text_editor.maxx - 1, Drawings::T_DOWN_CORNER)
    @text_editor.keypad(true)
    
    draw_h_line(@output_panel, @output_panel.maxy - 1 )
    draw_h_line(@output_panel, 0 )
    draw_v_line(@output_panel, @output_panel.maxx - 1)
    draw_corner(@output_panel, :bottom_right, Drawings::T_LEFT_CORNER)
    draw_corner(@output_panel, :top_right, Drawings::TOP_RIGHT_CORNER)
    
    
    draw_h_line(@rows_panel, 0 )
    draw_v_line(@rows_panel, @rows_panel.maxx - 1 )
    draw_v_line(@rows_panel, 0 )
    draw_h_line(@rows_panel, @columns_panel.maxy )
    draw_at(@rows_panel, @columns_panel.maxy, 0, Drawings::T_RIGHT_CORNER)
    draw_corner(@rows_panel, :top_right, Drawings::T_DOWN_CORNER)
    draw_corner(@rows_panel, :top_left, Drawings::T_RIGHT_CORNER)
    draw_at(@rows_panel, @columns_panel.maxy, @rows_panel.maxx - 1, Drawings::CROSS_CORNER)
    draw_h_line(@rows_panel, @rows_panel.maxy - 1 )
    draw_corner(@rows_panel, :bottom_right, Drawings::T_UP_CORNER)
    draw_corner(@rows_panel, :bottom_left, Drawings::BOTTOM_LEFT_CORNER)
    
    row_spacing = (@rows_panel.maxy) / 5
    counter = 0
    (1..5).each do |div|
      @rows_panel.setpos((row_spacing * div) - ((row_spacing) / 2) + @columns_panel.maxy, @rows_panel.maxx / 2)
      @rows_panel.addstr("#{counter}")
      counter += 1
    end
    (1..4).each do |div|
      draw_h_line(@rows_panel, (row_spacing * div) + @columns_panel.maxy )
      draw_at(@rows_panel, (row_spacing * div) + @columns_panel.maxy, @rows_panel.maxx - 1, Drawings::CROSS_CORNER)
      draw_at(@rows_panel, (row_spacing * div) + @columns_panel.maxy, 0, Drawings::T_RIGHT_CORNER)
    end
    
    draw_h_line(@columns_panel, @columns_panel.maxy - 1)
    draw_v_line(@columns_panel, @columns_panel.maxx - 1 )
    draw_corner(@columns_panel, :bottom_right, Drawings::T_LEFT_CORNER)
    
    col_spacing = (@columns_panel.maxx) / 10 
    padding = 1
    padding = 0 if ((@rows_panel.maxx)).even?
    counter = 0
    
    (1..9).each do |div|
      draw_v_line(@columns_panel, col_spacing * div)
      draw_at(@columns_panel, @columns_panel.maxy - 1,  (col_spacing * div), Drawings::CROSS_CORNER)
      @columns_panel.setpos(@columns_panel.maxy / 2 - 1, (col_spacing * div) - ((col_spacing) / 2))
      @columns_panel.addstr("#{counter}")
      if div <= 4
        draw_at(@text_editor, @text_editor.maxy - 1,  (col_spacing * div) + (@rows_panel.maxx), Drawings::T_DOWN_CORNER)
      else
        new_div = div % 5
        draw_at(@output_panel, @output_panel.maxy - 1, (col_spacing * new_div) + ((@output_panel.maxx) / 20 - 1), Drawings::T_DOWN_CORNER)
      end
      counter += 1
    end
    @columns_panel.setpos(@columns_panel.maxy / 2 - 1, (col_spacing * 10) - ((col_spacing) / 2))
    @columns_panel.addstr("#{counter}")
      
    draw_v_line(@grid_panel, @grid_panel.maxx - 1)
    draw_h_line(@grid_panel, @grid_panel.maxy - 1)
    
    (1..4).each do |div|
      draw_h_line(@grid_panel, row_spacing * div - 1)
      draw_at(@grid_panel, row_spacing * div - 1, @grid_panel.maxx- 1 , Drawings::T_LEFT_CORNER)
    end
    
    (1..9).each do |div|
      draw_v_line(@grid_panel, col_spacing * div)
      draw_at(@grid_panel, @grid_panel.maxy - 1, col_spacing * div , Drawings::T_UP_CORNER)
      (1..4).each do |div2|
        draw_at(@grid_panel, row_spacing * div2 - 1, col_spacing * div , Drawings::CROSS_CORNER)
      end
    end
    draw_corner(@grid_panel, :bottom_right, Drawings::BOTTOM_RIGHT_CORNER)
    @grid_panel.keypad(true)
    
    (0..9).each do |div|
      (0..4).each do |div2|
        @grid_panel.setpos(row_spacing * div2, col_spacing * div + 1)
        @grid_nodes.add(GridNode.new([row_spacing * div2, col_spacing * div + 1], div2, div, Runtime.new(@global_grid)))
      end
    end
    
    for node in @grid_nodes
      node.up = @grid_nodes.filter{|comp_node| comp_node.row == node.row - 1 && comp_node.column == node.column}[0]
      node.left = @grid_nodes.filter{|comp_node| comp_node.row == node.row && comp_node.column == node.column - 1}[0]
      node.down = @grid_nodes.filter{|comp_node| comp_node.row == node.row + 1 && comp_node.column == node.column}[0]
      node.right = @grid_nodes.filter{|comp_node| comp_node.row == node.row && comp_node.column == node.column + 1}[0]
    end
    @active_node = @grid_nodes.filter{|node| node.row == 0 && node.column == 0}[0]
  end
  
  def grid_handle_input(pressed_key)
    if (pressed_key == KEY_DOWN || pressed_key == 's') && @active_node.down
      @active_node = @active_node.down
    elsif (pressed_key == KEY_LEFT || pressed_key == 'a') && @active_node.left
      @active_node = @active_node.left
    elsif (pressed_key == KEY_RIGHT || pressed_key == 'd') && @active_node.right
      @active_node = @active_node.right
    elsif (pressed_key == KEY_UP || pressed_key == 'w') && @active_node.up
      @active_node = @active_node.up
    elsif pressed_key == 60426
      loop do
        # @text_editor.refresh
        # @output_panel.refresh
        # @rows_panel.refresh
        # @columns_panel.refresh
        # @grid_panel.refresh
        text_pressed_key = @text_editor.getch
        break_out = text_editor_handle_input(text_pressed_key)
        break if break_out
      end
      return false
    elsif (pressed_key == KEY_UP || pressed_key == 'w') || (pressed_key == KEY_RIGHT || pressed_key == 'd') || (pressed_key == KEY_LEFT || pressed_key == 'a') || (pressed_key == KEY_DOWN || pressed_key == 's')
      return false
    else
      return true
    end
    clear_panel(@text_editor)
    write_panel(@text_editor, :text_m)
    clear_panel(@output_panel)
    write_panel(@output_panel, :out_m)
    @grid_panel.setpos(@active_node.position[0], @active_node.position[1])
    return false
  end
  
  def write_panel(window, type)
    window.setpos(1, 1)
    text = type == :text_m ? @active_node.text_content : @active_node.output_message
    indexy = 1
    indexx = 1
    text.chars.each do |char|
      if char == "\n"
        indexx = 1
        indexy += 1
        window.setpos(indexy, indexx)
      else
        window.setpos(indexy, indexx)
        window.addch(char)
        if indexx + 1 == window.maxx - 2
          indexx = 1
          indexy += 1
        else
          indexx += 1
        end
      end
    end
  end
  
  def clear_panel(window)
    cur_x = window.maxx - 2
    cur_y = window.maxy - 2
    while cur_y != 1 || cur_x != 1
      window.setpos(cur_y, cur_x)
      window.addstr(" ")
      cur_x -= 1
      if cur_x == 0
        cur_x = window.maxx - 2
        cur_y -= 1
      end
    end
    window.setpos(1, 1)
    window.addstr(" ")
  end
  
  def set_grid_node_text(text_to_write, node)
    max_x = node.right ? node.right.position[1] - 1 : @grid_panel.maxx - 1
    min_x = node.position[1]
    
    cur_x = max_x - 1
    cur_y = node.position[0]
    
    while cur_x > min_x
      @grid_panel.setpos(cur_y, cur_x)
      @grid_panel.addstr(" ")
      cur_x -= 1
    end
    
    cur_x = node.position[1]
    index = 0
    
    while cur_x < max_x && index < text_to_write.length
      @grid_panel.setpos(cur_y, cur_x)
      @grid_panel.addstr(text_to_write[index])
      cur_x += 1
      index += 1
    end
  end
  
  def update_node(node)
    evaluator = Evaluator.new
    begin
      if node.text_content[0] == "="
        ast = Parser.new(Lexer.new(node.text_content[1..-1]).lex).parse
      elsif node.text_content.empty?
        # parsed_text = Parser.new(Lexer.new(node.text_content).lex).parse
        # if !parsed_text.is_a?(IntegerP) && !parsed_text.is_a?(FloatP) && !parsed_text.is_a?(StringP) && !parsed_text.is_a?(BooleanP)
        #   raise SyntaxError, "Must start source code with a ="
        # end
        @global_grid.setCell(node.l_val.traverse(evaluator, node.runtime), "", nil, node.runtime)
        node.output_message = ""
        clear_panel(@output_panel)
        write_panel(@output_panel, :out_m)
        set_grid_node_text(" ", node)
        @grid_panel.setpos(node.position[0], node.position[1])
        @text_editor.setpos(node.max_insert_y, node.max_insert_x)
        node.insert_pos = node.text_content.length
        return
      else
        lexed_text = Lexer.new(node.text_content).lex
        for token in lexed_text
          if ![:float, :integer, :string, :keyword, :minus_sign].include?(token.type)
            raise SyntaxError, "Must start source code with a ="
          end
        end
        ast = Parser.new(lexed_text).parse
        for ast_item in ast.expressions
          if !ast_item.is_a?(IntegerP) && !ast_item.is_a?(FloatP) && !ast_item.is_a?(StringP) && !ast_item.is_a?(BooleanP)
            raise SyntaxError, "Must start source code with a ="
          end
        end
      end
      @global_grid.setCell(node.l_val.traverse(evaluator, node.runtime), node.text_content, ast, node.runtime)
      node.output_message = node.r_val.traverse(evaluator, node.runtime)
      if node.output_message == nil
        node.output_message = "No Data"
        set_grid_node_text(node.output_message, node)
      else
        set_grid_node_text(node.output_message, node)
      end
    rescue Exception => e
      output_message = e.to_s
      node.output_message = "#{e.class}: #{output_message}"
      set_grid_node_text(" ", node)
      @global_grid.setCell(node.l_val.traverse(evaluator, node.runtime), node.text_content, nil, node.runtime)
    end
    clear_panel(@output_panel)
    write_panel(@output_panel, :out_m)
    @text_editor.setpos(node.max_insert_y, node.max_insert_x)
    node.insert_pos = node.text_content.length
    @grid_panel.setpos(node.position[0], node.position[1])
  end
  
  def remove_new_lines(string)
    while string[string.length - 1] == "\n"
      string[string.length - 1] = ""
    end
    return string
  end
  
  def find_x_length(string)
    index = string.length - 1
    count = 0
    while index >= 0 && string[index] != "\n"
      count += 1
      index -= 1
    end
    return count + 1
  end
  
  def text_editor_handle_input(text_pressed_key)
    if text_pressed_key == 60426
      @active_node.text_content = remove_new_lines(@active_node.text_content)
      update_node(@active_node)
      @grid_nodes.each do |node|
        update_node(node)
      end
      clear_panel(@output_panel)
      write_panel(@output_panel, :out_m)
      @text_editor.setpos(@active_node.max_insert_y, @active_node.max_insert_x)
      # p @active_node.max_insert_x
      @active_node.insert_pos = @active_node.text_content.length
      @grid_panel.setpos(@active_node.position[0], @active_node.position[1])
      return true
    elsif text_pressed_key == 8
      cur_x = @text_editor.curx
      cur_y = @text_editor.cury
      if cur_y != 1 || cur_x != 1
        clear_panel(@text_editor)
        @active_node.insert_pos -= 1
        old_p = @active_node.text_content[@active_node.insert_pos]
        if cur_x == 1
          if @active_node.text_content[@active_node.insert_pos] == "\n"
            cur_x = find_x_length(@active_node.text_content[0...@active_node.insert_pos])
          else
            cur_x = @text_editor.maxx - 3
          end
          cur_y -= 1
        else
          cur_x -= 1
        end
        @active_node.text_content[@active_node.insert_pos] = ""
        write_panel(@text_editor, :text_m)
        max_cur_x = @text_editor.curx
        max_cur_y = @text_editor.cury
        @text_editor.setpos(cur_y, cur_x)
        @active_node.max_insert_x = max_cur_x
        @active_node.max_insert_y = max_cur_y
      end
      return false
    elsif text_pressed_key == KEY_LEFT
      cur_x = @text_editor.curx
      cur_y = @text_editor.cury
      if cur_y != 1 || cur_x != 1
        if cur_x == 1
          if @active_node.text_content[@active_node.insert_pos - 1] == "\n"
            cur_x = find_x_length(@active_node.text_content[0...@active_node.insert_pos - 1])
          else
            cur_x = @text_editor.maxx - 2
          end
          cur_y -= 1
        else
          cur_x -= 1
        end
        @text_editor.setpos(cur_y, cur_x)
        @active_node.insert_pos -= 1
      end
      return false
    elsif text_pressed_key == KEY_RIGHT
      cur_x = @text_editor.curx
      cur_y = @text_editor.cury
      if cur_y != @text_editor.maxy - 2 || cur_x != @text_editor.maxx - 2
        if cur_y < @active_node.max_insert_y || (cur_y == @active_node.max_insert_y && cur_x < @active_node.max_insert_x)
          if cur_x == @text_editor.maxx - 2 || @active_node.text_content[@active_node.insert_pos] == "\n"
            cur_x = 1
            cur_y += 1
          else
            cur_x += 1
          end
          @text_editor.setpos(cur_y, cur_x)
          @active_node.insert_pos += 1
        end
      end
      return false
    elsif text_pressed_key == 10
      cur_y = @text_editor.cury
      if cur_y < @text_editor.maxy - 2
        @active_node.text_content[@active_node.insert_pos] = "\n"
        @active_node.insert_pos += 1
        @text_editor.setpos(cur_y + 1, 1)
      end
      @active_node.max_insert_x = @text_editor.curx
      @active_node.max_insert_y = @text_editor.cury
      return false
    elsif text_pressed_key.is_a?(String)
      cur_x = @text_editor.curx
      cur_y = @text_editor.cury
      if cur_x == @text_editor.maxx - 2
        cur_x = 1
        cur_y += 1
        @active_node.max_insert_x = cur_x
        @active_node.max_insert_y = cur_y
      end
      @text_editor.setpos(cur_y, cur_x)
      @text_editor.addch(text_pressed_key)
      @active_node.max_insert_x = [@text_editor.curx, @active_node.max_insert_x].max
      @active_node.max_insert_y = [@text_editor.cury, @active_node.max_insert_y].max
      @active_node.text_content[@active_node.insert_pos] = text_pressed_key.to_s
      @active_node.insert_pos += 1
      return false
    else
      return false
    end
  end
  
  def render
    set_up_boxes
    @grid_panel.setpos(@active_node.position[0], @active_node.position[1])
    @text_editor.setpos(1, 1)
    @output_panel.setpos(1, 1)
    loop do 
      @text_editor.refresh
      @output_panel.refresh
      @rows_panel.refresh
      @columns_panel.refresh
      @grid_panel.refresh
      pressed_key = @grid_panel.getch
      pressed_key = pressed_key.downcase if pressed_key.is_a?(String)
      break_out = grid_handle_input(pressed_key)
      break if break_out
    end
  end
end


spread_tui = SpreadTui.new

spread_tui.render
