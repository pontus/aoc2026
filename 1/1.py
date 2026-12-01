#!/usr/bin/env python

with open("input.txt") as f:
    nums = map(lambda x: int(x), f.readlines())

occs = {}

for p in nums:
    previous = occs.setdefault(p, 0)
    occs[p] = previous + 1

newoc = {}
for p in occs.keys():
    if occs[p] > 1:
        newoc[p] = occs[p]

ordered = sorted(list(newoc.items()), key=lambda x: x[1])
ordered.reverse()


gizmo = ordered[0][0] * ordered[1][0] * ordered[2][0]
print(gizmo)
