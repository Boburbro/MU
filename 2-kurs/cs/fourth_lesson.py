# exercise 5

# n1, n2, n3 = float(input("Enter the first number: ")), float(input("Enter the second number: ")), float(input("Enter the third number: "))

# if n1 > n2 and n1 > n3:
#     print("The first value ({}) is the largest one".format(n1))
# elif n2 > n1 and n2 > n3:
#     print("The second value ({}) is the largest one".format(n2))
# elif n3 > n2 and n3 > n2:
#     print("The third value ({}) is the largest one".format(n3))
# else:
#     print("Nah hell")




# units = int(input("Enter the number of units: "))

# if units <= 100:
#     cost = 0
# elif units <= 200:
#     cost = (units - 100) * 500
# else:
#     cost = (100 * 500) + (units - 200) * 600

# if cost == 0:
#     print("You don't need to pay anything")
# else:
#     print(f"You need to pay: {cost} UZS")


# grade = int(input("Enter your grade: "))

# if grade < 0 or grade > 100:
#     print("Invalid grade. Please enter a grade between 0 and 100.")
# elif grade >= 90:
#     print("Your grade is A")
# elif grade >= 80:
#     print("Your grade is B")
# elif grade >= 70:
#     print("Your grade is C")
# elif grade >= 60:
#     print("Your grade is D")
# else:
#     print("Your grade is F")


number = int(input("Enter a number: "))

if number % 10 in (3,6,9):
    print("The number is divisible by 3")
else:
    print("The number is not divisible by 3")