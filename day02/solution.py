def dist(prog):
    pos = [0] + ["roygbv".index(c) for c in prog]
    return sum((to - prev - 1) % 6 + 1 for prev, to in zip(pos, pos[1:]))

prog = open("input.txt").read().strip()
print("Part 1:", dist(prog))
print("Part 2:", dist(sorted(prog, key="rvbgyo".index)))