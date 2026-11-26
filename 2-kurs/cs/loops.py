# for i in range(10):
#     for j in range(10):
#         print((" " if i == 0 else "") + "{}".format((i*10) + j), end=" ")
#     print()

# n = 10053
# l = len(str(n))
# for i in range(n):
#     print(
#         f"{i:>{l}}", 
#         end="\n" if (i + 1) % 10 == 0 else " "
#     )

n = 100.256
l = 2
print(f"{n:.{l}f}")