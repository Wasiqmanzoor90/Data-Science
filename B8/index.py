# asdsnhvh
#a = 5
# print("Hello world!")



#Arthmatic operation
#add
# a = 10
# b =20
# c = a+b
# print(c)


#sub
# a = 10
# b =7
# print(a-b)


#multiply
# a = 2
# b =10
# print(a*b)



#divide 
# a = 10
# b= 2
# print(a/b)


#Modulus
# a = 10
# b= 2
# print(a%b)


#exponent
# a = 5
# print(a**3)


# a = 5
# print(a*a*a)


#Relational operartor

#comparison operator
# a = 10
# b = 10
# print(a==b)


#Not equal to
# a = 10
# b =10
# print(a!=b)


# #greater than
# a = 10
# b =12
# print(a>b)


# #less than 
# a = 12
# b = 10
# print(a<b)


#greater than equal 
# age = 18
# print(age>=18)



#less than equal to
# b = 13
# print(b<=13)



#Assignment Operator

# a = 10
# # a = a+5
# a+=5
# print(a)



# a = 2
# a -=1
# print(a)


# v = 10
# v*=2
# print(v)


#Data-Type is a process which tell us which type of data a particular variable holds
#int -- it stores numerical value
#string(str)--- it holds textual data ''
#float -- itstores deciamal value
#boolean(bool) :- it holds true/false

# a = 10
# print(type(a))

# name = 'Kevin'
# print(type(name))


# c = 13.56
# print(type(c))

# d = True
# print(type(d))


# num = '10'
# print(type(num))




# a = 10
# b = 12

# a,b = b,a
# print(a)
# print(b)




# a = 'wasiq '
# print(len(a))


# b = '1011'
# print(len(b))



# a = 'wasiq'
# print(a.capitalize())
# print(a.upper())


# a = 'wasiq'
# print(a)
# b='umair'
# print(b)

#list is an process which stores multiple items in single variable, it allow duplicate values, it's mutable(Changeble)

#index is an numerical location of an items present in a list
a = ['wasiq','umair','abdul','',12,90.87,True,'wasiq']
a[0]='Faheem' #here we update list
a.append('sahil')  #here we add by value
a.insert(0,'malik') #here we add by index
a.remove('sahil')
a.pop(1)
print(a)