#MAX CLASS--------------------------------
class Max
  attr_reader :range1, :range2
  def initialize(range1, range2)
    @range1 = range1
    @range2 = range2
  end
  
  def traverse(visitor, payload)
    visitor.visit_max(self, payload)
  end
end

#MIN CLASS--------------------------------
class Min
  attr_reader :range1, :range2
  def initialize(range1, range2)
    @range1 = range1
    @range2 = range2
  end
  
  def traverse(visitor, payload)
    visitor.visit_min(self, payload)
  end
end

#MEAN CLASS--------------------------------
class Mean
  attr_reader :range1, :range2
  def initialize(range1, range2)
    @range1 = range1
    @range2 = range2
  end
  
  def traverse(visitor, payload)
    visitor.visit_mean(self, payload)
  end
end

#SUM CLASS--------------------------------
class Sum
  attr_reader :range1, :range2
  def initialize(range1, range2)
    @range1 = range1
    @range2 = range2
  end
  
  def traverse(visitor, payload)
    visitor.visit_sum(self, payload)
  end
end
