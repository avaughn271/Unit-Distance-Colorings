# Read graph6 strings (ignore blank lines / comments)
with open("girth5_chrom4.txt") as f:
    g6_list = [
        line.strip()
        for line in f
        if line.strip()
    ]

from itertools import combinations

def find_densest_subgraph(G,rrr):
    V = G.vertices()

    for subset in combinations(V, rrr):
        sub_e = G.subgraph(subset).size()
        complement = [i for i in V if i not in subset]
        if sub_e >= 41: print(G.subgraph(complement).size())
                

for g6 in g6_list: find_densest_subgraph(Graph(g6), 22)
