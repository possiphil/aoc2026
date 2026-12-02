from collections import Counter
import math

counts = [n for n, _ in Counter(map(int, open("input.txt").read().split())).most_common()]
print("Part 1:", math.prod(counts[:3]))
print("Part 2:", math.prod(counts[-3:]))