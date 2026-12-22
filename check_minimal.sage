#!/usr/bin/env sage

import sys
filename = sys.argv[1]

with open(filename) as f:
    lines = [ln.strip() for ln in f if ln.strip()]

for idx, s6 in enumerate(lines, start=1):
    G = Graph(s6)
    print(G.chromatic_number())

for idx, s6 in enumerate(lines, start=1):
    G = Graph(s6)
    for e in G.edges(labels=False):
        G.delete_edge(e)
        chi = G.chromatic_number()
        if chi >= 4:
            print("Not 4-critical")
        G.add_edge(e)
