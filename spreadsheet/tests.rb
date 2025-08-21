require_relative 'structures/primatives.rb'
require_relative 'structures/serializer.rb'
require_relative 'structures/evaluator.rb'
require_relative 'structures/arithmetic.rb'
require_relative 'structures/to_functions.rb'
require_relative 'structures/logical_ops.rb'
require_relative 'structures/bitwise_ops.rb'
require_relative 'structures/relational_ops.rb'
require_relative 'structures/cell_l_r_values.rb'
require_relative 'structures/statistical_functions.rb'
require_relative 'structures/grid_runtime.rb'

int1 = IntegerP.new(120)
int2 = IntegerP.new(2)
int3 = IntegerP.new(64)
int0 = IntegerP.new(0)

cInt3 = IntegerP.new(3)
cInt2 = IntegerP.new(2)
cF1 = FloatP.new(1.0)

f1 = FloatP.new(12.5)
f2 = FloatP.new(32.82)
f3 = FloatP.new(120.0)
f4 = FloatP.new(122.0)

error = Addition.new(f1,f2)

add = Addition.new(int1, int2)
add2 = Addition.new(int1, f2)
add3 = Addition.new(f1, f2)
add4 = Addition.new(f1, int1)
add5 = Addition.new(add, add2)

s = Subtraction.new(int1, int2)
s2 = Subtraction.new(int1, f2)
s3 = Subtraction.new(f1, f2)
s4 = Subtraction.new(f1, int1)

m = Multiplication.new(int1, int2)
m2 = Multiplication.new(int1, f2)
m3 = Multiplication.new(f1, f2)
m4 = Multiplication.new(f1, int1)

d = Division.new(int1, int2)
d2 = Division.new(int1, f2)
d3 = Division.new(f1, f2)
d4 = Division.new(f1, int1)

m = Modulo.new(int1, int2)
m2 = Modulo.new(int1, f2)
m3 = Modulo.new(f1, f2)
m4 = Modulo.new(f1, int1)

e = Exponent.new(int1, int2)
e2 = Exponent.new(int1, f2)
e3 = Exponent.new(f1, f2)
e4 = Exponent.new(f1, int1)

bool = BooleanP.new(0)
bool2 = BooleanP.new(13)
bool3 = BooleanP.new(true)
bool4 = BooleanP.new(false)

add6 = Addition.new(int1, m)

toInt1 = To_IntegerP.new(f1)
toInt2 = To_IntegerP.new(f2)
toInt3 = To_IntegerP.new(d2)
toInt4 = To_IntegerP.new(add6)
toInt5 = To_IntegerP.new(int1)

toF1 = To_FloatP.new(int2)
toF2 = To_FloatP.new(int0)
toF3 = To_FloatP.new(d2)
toF4 = To_FloatP.new(add6)
toF5 = To_FloatP.new(int1)

neg1 = Negation.new(int2)
neg2 = Negation.new(f2)
neg3 = Negation.new(d2)

str1 = StringP.new("string")
str2 = StringP.new(2)
strAdd = Addition.new(str1, str2)

and1 = And.new(bool3, bool3)
and2 = And.new(bool4, bool3)
and3 = And.new(bool4, bool4)

or1 = Or.new(bool3, bool3)
or2 = Or.new(bool4, bool3)
or3 = Or.new(bool4, bool4)

not1 = Not.new(bool3)
not2 = Not.new(bool4)

bit_and1 = BitAnd.new(int1, int2)
bit_and2 = BitAnd.new(int1, int3)
bit_and3 = BitAnd.new(int1, int0)

bit_or1 = BitOr.new(int1, int2)
bit_or2 = BitOr.new(int1, int3)
bit_or3 = BitOr.new(int1, int0)

bit_not1 = BitNot.new(int2)
bit_not2 = BitNot.new(int3)
bit_not3 = BitNot.new(int1)
bit_not3 = BitNot.new(int0)

bit_xor1 = BitXor.new(int1, int2)
bit_xor2 = BitXor.new(int1, int3)
bit_xor3 = BitXor.new(int1, int0)
bit_xor4 = BitXor.new(int1, int1)

bit_ls1 = BitLShift.new(int1, int2)

bit_rs1 = BitRShift.new(int1, int2)

eq1 = Equals.new(str1, str1)
eq2 = Equals.new(int1, int2)
eq3 = Equals.new(int1, f3)
eq4 = Equals.new(f1, f3)
eq5 = Equals.new(add, add)
eq6 = Equals.new(add, int1)
eq7 = Equals.new(add, f4)

neq1 = NotEquals.new(str1, str1)
neq2 = NotEquals.new(int1, int2)
neq3 = NotEquals.new(int1, f3)
neq4 = NotEquals.new(f1, f3)
neq5 = NotEquals.new(add, add)
neq6 = NotEquals.new(add, int1)
neq7 = NotEquals.new(add, f4)

less1 = LessThan.new(str1, str1)
less2 = LessThan.new(int1, int2)
less3 = LessThan.new(int1, f3)
less4 = LessThan.new(f1, f3)
less5 = LessThan.new(add, add)
less6 = LessThan.new(add, int1)
less7 = LessThan.new(add, f4)

less_e1 = LessThanEquals.new(str1, str1)
less_e2 = LessThanEquals.new(int1, int2)
less_e3 = LessThanEquals.new(int1, f3)
less_e4 = LessThanEquals.new(f1, f3)
less_e5 = LessThanEquals.new(add, add)
less_e6 = LessThanEquals.new(add, int1)
less_e7 = LessThanEquals.new(add, f4)

great1 = GreaterThan.new(str1, str1)
great2 = GreaterThan.new(int1, int2)
great3 = GreaterThan.new(int1, f3)
great4 = GreaterThan.new(f1, f3)
great5 = GreaterThan.new(add, add)
great6 = GreaterThan.new(add, int1)
great7 = GreaterThan.new(add, f4)

great_e1 = GreaterThanEquals.new(str1, str1)
great_e2 = GreaterThanEquals.new(int1, int2)
great_e3 = GreaterThanEquals.new(int1, f3)
great_e4 = GreaterThanEquals.new(f1, f3)
great_e5 = GreaterThanEquals.new(add, add)
great_e6 = GreaterThanEquals.new(add, int1)
great_e7 = GreaterThanEquals.new(add, f4)

cL1 = CellLValue.new(int1, int2)
cL2 = CellLValue.new(int2, f3)
cL3 = CellLValue.new(add, s)
cML1 = CellLValue.new(cInt3, cInt3)
cML2 = CellLValue.new(cInt2, cF1)

cereal = Serializer.new()
evalu = Evaluator.new()
g = Grid.new()
runtime = Runtime.new(g)
grid = runtime.grid

cR1 = CellRValue.new(cInt3, cInt3)
cR2 = CellRValue.new(cInt2, cF1)

max = Max.new(cML1, cML2)
min = Min.new(cML1, cML2)
sum = Sum.new(cML1, cML2)
mean = Mean.new(cML1, cML2)

# grid.getCell(CellAddressP.new(10000, 10000))

grid.cells.each do |row|
  row.each do |val|
    print val
  end
  print "\n"
end

print "\n"

grid.setCell(CellAddressP.new(3,3),"test", IntegerP.new(100))

grid.setCell(CellAddressP.new(2,1),"test", FloatP.new(60.0))

grid.setCell(CellAddressP.new(2,3),"test", IntegerP.new(1000))

grid.cells.each do |row|
  row.each do |val|
    print val
  end
  print "\n"
end

print "\n"

# grid.setCell(CellAddressP.new(2,1),"test", add)

grid.cells.each do |row|
  row.each do |val|
    print val
  end
  print "\n"
end

# puts cR1.traverse(cereal, grid)
# puts cR2.traverse(cereal, grid)

# puts cR1.traverse(evalu, grid)
# puts cR2.traverse(evalu, grid)

# puts "\n"

# puts max.traverse(cereal, nil)

# puts max.traverse(evalu, grid).value

# puts "\n"

# puts min.traverse(cereal, nil)

# puts min.traverse(evalu, grid).value

# puts "\n"

# puts sum.traverse(cereal, nil)

# puts sum.traverse(evalu, grid).value

# puts "\n"

# puts mean.traverse(cereal, nil)

# puts mean.traverse(evalu, grid).value

# puts "\n"

# puts add.traverse(cereal, nil)
# puts add2.traverse(cereal, nil)
# puts add3.traverse(cereal, nil)
# puts add4.traverse(cereal, nil)
# puts add5.traverse(cereal, nil)
# puts add6.traverse(cereal, nil)

# puts add.traverse(evalu, grid).value
# puts add2.traverse(evalu, grid).value
# puts add3.traverse(evalu, grid).value
# puts add4.traverse(evalu, grid).value
# puts add5.traverse(evalu, grid).value
# puts add6.traverse(evalu, grid).value

# puts "\n"

# puts s.traverse(cereal, nil)
# puts s2.traverse(cereal, nil)
# puts s3.traverse(cereal, nil)
# puts s4.traverse(cereal, nil)


# puts s.traverse(evalu, grid).value
# puts s2.traverse(evalu, grid).value
# puts s3.traverse(evalu, grid).value
# puts s4.traverse(evalu, grid).value

# puts "\n"

# puts m.traverse(cereal, nil)
# puts m2.traverse(cereal, nil)
# puts m3.traverse(cereal, nil)
# puts m4.traverse(cereal, nil)


# puts m.traverse(evalu, grid).value
# puts m2.traverse(evalu, grid).value
# puts m3.traverse(evalu, grid).value
# puts m4.traverse(evalu, grid).value

# puts "\n"

# puts d.traverse(cereal, nil)
# puts d2.traverse(cereal, nil)
# puts d3.traverse(cereal, nil)
# puts d4.traverse(cereal, nil)


# puts d.traverse(evalu, grid).value
# puts d2.traverse(evalu, grid).value
# puts d3.traverse(evalu, grid).value
# puts d4.traverse(evalu, grid).value

# puts "\n"

# puts bool.traverse(cereal, nil)
# puts bool2.traverse(cereal, nil)
# puts bool3.traverse(cereal, nil)
# puts bool4.traverse(cereal, nil)

# puts bool.traverse(evalu, grid).bool
# puts bool2.traverse(evalu, grid).bool
# puts bool3.traverse(evalu, grid).bool
# puts bool4.traverse(evalu, grid).bool

# puts "\n"

# puts m.traverse(cereal, nil)
# puts m2.traverse(cereal, nil)
# puts m3.traverse(cereal, nil)
# puts m4.traverse(cereal, nil)


# puts m.traverse(evalu, grid).value
# puts m2.traverse(evalu, grid).value
# puts m3.traverse(evalu, grid).value
# puts m4.traverse(evalu, grid).value

# puts "\n"

# puts e.traverse(cereal, nil)
# puts e2.traverse(cereal, nil)
# puts e3.traverse(cereal, nil)
# puts e4.traverse(cereal, nil)


# puts e.traverse(evalu, grid).value
# puts e2.traverse(evalu, grid).value
# puts e3.traverse(evalu, grid).value
# puts e4.traverse(evalu, grid).value

# puts "\n"

# puts toInt1.traverse(cereal, nil)
# puts toInt2.traverse(cereal, nil)
# puts toInt3.traverse(cereal, nil)
# puts toInt4.traverse(cereal, nil)
# puts toInt5.traverse(cereal, nil)

# puts toInt1.traverse(evalu, grid).value
# puts toInt2.traverse(evalu, grid).value
# puts toInt3.traverse(evalu, grid).value
# puts toInt4.traverse(evalu, grid).value
# puts toInt5.traverse(evalu, grid).value

# puts "\n"

# puts toF1.traverse(cereal, nil)
# puts toF2.traverse(cereal, nil)
# puts toF3.traverse(cereal, nil)
# puts toF4.traverse(cereal, nil)
# puts toF5.traverse(cereal, nil)

# puts toF1.traverse(evalu, grid).value
# puts toF2.traverse(evalu, grid).value
# puts toF3.traverse(evalu, grid).value
# puts toF4.traverse(evalu, grid).value
# puts toF5.traverse(evalu, grid).value

# puts "\n"

# puts neg1.traverse(cereal, nil)
# puts neg2.traverse(cereal, nil)
# puts neg3.traverse(cereal, nil)


# puts neg1.traverse(evalu, grid).value
# puts neg2.traverse(evalu, grid).value
# puts neg3.traverse(evalu, grid).value

# puts "\n"

# puts str1.traverse(cereal, nil)
# puts str2.traverse(cereal, nil)
# puts strAdd.traverse(cereal, nil)


# puts str1.traverse(evalu, grid).sValue
# puts str2.traverse(evalu, grid).sValue
# puts strAdd.traverse(evalu, grid).sValue

# puts "\n"

# puts and1.traverse(cereal, nil)
# puts and2.traverse(cereal, nil)
# puts and3.traverse(cereal, nil)


# puts and1.traverse(evalu, grid).bool
# puts and2.traverse(evalu, grid).bool
# puts and3.traverse(evalu, grid).bool

# puts "\n"

# puts or1.traverse(cereal, nil)
# puts or2.traverse(cereal, nil)
# puts or3.traverse(cereal, nil)


# puts or1.traverse(evalu, grid).bool
# puts or2.traverse(evalu, grid).bool
# puts or3.traverse(evalu, grid).bool

# puts "\n"

# puts not1.traverse(cereal, nil)
# puts not2.traverse(cereal, nil)


# puts not1.traverse(evalu, grid).bool
# puts not2.traverse(evalu, grid).bool

# puts "\n"

# puts bit_and1.traverse(cereal, nil)
# puts bit_and2.traverse(cereal, nil)
# puts bit_and3.traverse(cereal, nil)


# puts bit_and1.traverse(evalu, grid).value
# puts bit_and2.traverse(evalu, grid).value
# puts bit_and3.traverse(evalu, grid).value

# puts "\n"

# puts bit_or1.traverse(cereal, nil)
# puts bit_or2.traverse(cereal, nil)
# puts bit_or3.traverse(cereal, nil)


# puts bit_or1.traverse(evalu, grid).value
# puts bit_or2.traverse(evalu, grid).value
# puts bit_or3.traverse(evalu, grid).value

# puts "\n"

# puts bit_not1.traverse(cereal, nil)
# puts bit_not2.traverse(cereal, nil)
# puts bit_not3.traverse(cereal, nil)
# puts bit_not3.traverse(cereal, nil)


# puts bit_not1.traverse(evalu, grid).value
# puts bit_not2.traverse(evalu, grid).value
# puts bit_not3.traverse(evalu, grid).value
# puts bit_not3.traverse(evalu, grid).value

# puts "\n"

# puts bit_xor1.traverse(cereal, nil)
# puts bit_xor2.traverse(cereal, nil)
# puts bit_xor3.traverse(cereal, nil)
# puts bit_xor4.traverse(cereal, nil)


# puts bit_xor1.traverse(evalu, grid).value
# puts bit_xor2.traverse(evalu, grid).value
# puts bit_xor3.traverse(evalu, grid).value
# puts bit_xor4.traverse(evalu, grid).value

# puts "\n"

# puts bit_ls1.traverse(cereal, nil)


# puts bit_ls1.traverse(evalu, grid).value

# puts "\n"

# puts bit_rs1.traverse(cereal, nil)


# puts bit_rs1.traverse(evalu, grid).value

# puts "\n"

# puts eq1.traverse(cereal, nil)
# puts eq2.traverse(cereal, nil)
# puts eq3.traverse(cereal, nil)
# puts eq4.traverse(cereal, nil)
# puts eq5.traverse(cereal, nil)
# puts eq6.traverse(cereal, nil)
# puts eq7.traverse(cereal, nil)

# puts eq1.traverse(evalu, grid).bool
# puts eq2.traverse(evalu, grid).bool
# puts eq3.traverse(evalu, grid).bool
# puts eq4.traverse(evalu, grid).bool
# puts eq5.traverse(evalu, grid).bool
# puts eq6.traverse(evalu, grid).bool
# puts eq7.traverse(evalu, grid).bool

# puts "\n"

# puts neq1.traverse(cereal, nil)
# puts neq2.traverse(cereal, nil)
# puts neq3.traverse(cereal, nil)
# puts neq4.traverse(cereal, nil)
# puts neq5.traverse(cereal, nil)
# puts neq6.traverse(cereal, nil)
# puts neq7.traverse(cereal, nil)

# puts neq1.traverse(evalu, grid).bool
# puts neq2.traverse(evalu, grid).bool
# puts neq3.traverse(evalu, grid).bool
# puts neq4.traverse(evalu, grid).bool
# puts neq5.traverse(evalu, grid).bool
# puts neq6.traverse(evalu, grid).bool
# puts neq7.traverse(evalu, grid).bool

# puts "\n"

# puts less1.traverse(cereal, nil)
# puts less2.traverse(cereal, nil)
# puts less3.traverse(cereal, nil)
# puts less4.traverse(cereal, nil)
# puts less5.traverse(cereal, nil)
# puts less6.traverse(cereal, nil)
# puts less7.traverse(cereal, nil)

# puts less1.traverse(evalu, grid).bool
# puts less2.traverse(evalu, grid).bool
# puts less3.traverse(evalu, grid).bool
# puts less4.traverse(evalu, grid).bool
# puts less5.traverse(evalu, grid).bool
# puts less6.traverse(evalu, grid).bool
# puts less7.traverse(evalu, grid).bool

# puts "\n"

# puts less_e1.traverse(cereal, nil)
# puts less_e2.traverse(cereal, nil)
# puts less_e3.traverse(cereal, nil)
# puts less_e4.traverse(cereal, nil)
# puts less_e5.traverse(cereal, nil)
# puts less_e6.traverse(cereal, nil)
# puts less_e7.traverse(cereal, nil)

# puts less_e1.traverse(evalu, grid).bool
# puts less_e2.traverse(evalu, grid).bool
# puts less_e3.traverse(evalu, grid).bool
# puts less_e4.traverse(evalu, grid).bool
# puts less_e5.traverse(evalu, grid).bool
# puts less_e6.traverse(evalu, grid).bool
# puts less_e7.traverse(evalu, grid).bool

# puts "\n"

# puts great1.traverse(cereal, nil)
# puts great2.traverse(cereal, nil)
# puts great3.traverse(cereal, nil)
# puts great4.traverse(cereal, nil)
# puts great5.traverse(cereal, nil)
# puts great6.traverse(cereal, nil)
# puts great7.traverse(cereal, nil)

# puts great1.traverse(evalu, grid).bool
# puts great2.traverse(evalu, grid).bool
# puts great3.traverse(evalu, grid).bool
# puts great4.traverse(evalu, grid).bool
# puts great5.traverse(evalu, grid).bool
# puts great6.traverse(evalu, grid).bool
# puts great7.traverse(evalu, grid).bool

# puts "\n"

# puts great_e1.traverse(cereal, nil)
# puts great_e2.traverse(cereal, nil)
# puts great_e3.traverse(cereal, nil)
# puts great_e4.traverse(cereal, nil)
# puts great_e5.traverse(cereal, nil)
# puts great_e6.traverse(cereal, nil)
# puts great_e7.traverse(cereal, nil)

# puts great_e1.traverse(evalu, grid).bool
# puts great_e2.traverse(evalu, grid).bool
# puts great_e3.traverse(evalu, grid).bool
# puts great_e4.traverse(evalu, grid).bool
# puts great_e5.traverse(evalu, grid).bool
# puts great_e6.traverse(evalu, grid).bool
# puts great_e7.traverse(evalu, grid).bool

# puts "\n"

# puts cL1.traverse(cereal, nil)
# puts cL2.traverse(cereal, nil)
# puts cL3.traverse(cereal, nil)

# puts cL1.traverse(evalu, grid).row
# puts cL2.traverse(evalu, grid).row
# puts cL3.traverse(evalu, grid).row

# puts cL1.traverse(evalu, grid).column
# puts cL2.traverse(evalu, grid).column
# puts cL3.traverse(evalu, grid).column

# puts "\n"

