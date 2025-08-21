require_relative 'evaluator.rb'

#GRID CLASS--------------------------------
class Grid
  attr_reader :cells
  def initialize
    @cells = Hash.new {|hash, key| hash[key] = Hash.new {|hash, key| hash[key] = { string: nil, ast: nil, evaluated: nil}}}
     (0..4).each do |outer_key|
      @cells[outer_key] = {} 
      (0..9).each do |inner_key|
        @cells[outer_key][inner_key] = nil
      end
    end
    @e = Evaluator.new()
  end
  
  def setCell(cellAddr, string, node, payload)
    cells[cellAddr.row][cellAddr.column] = { string: string, ast: node, evaluated: node&.traverse(@e, payload)}
  end
  
  def getCell(cellAddr)
    return cells[cellAddr.row][cellAddr.column]&.[](:evaluated) #return the evaluated part of the cell
  end
end

#RUNTIME CLASS--------------------------------
class Runtime
  attr_reader :grid
  attr_accessor :variables
  def initialize(grid)
    @grid = grid
    @variables = Hash.new
  end
end
