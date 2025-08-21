class Token
  attr_reader :type, :source_text, :start_index, :end_index
  def initialize(type, source_text, start_index, end_index)
    @type = type
    @source_text = source_text
    @start_index = start_index
    @end_index = end_index
  end
end
