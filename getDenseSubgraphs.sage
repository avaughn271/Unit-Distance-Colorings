# Read graph6 strings (ignore blank lines / comments)
with open("girth5_chrom4.txt") as f:
    g6_list = [
        line.strip()
        for line in f
        if line.strip()
    ]

# Build graphs and invariants
info = [0] * len(g6_list)
indexx = 0

from itertools import combinations

def find_densest_subgraph(G,rrr):
    V = G.vertices()
    n = len(V)
    e = G.size()
    ee = 0

    for r in [rrr]:
        for subset in combinations(V, r):
            sub_e = G.subgraph(subset).size()
            if sub_e >= 2 * rrr - 3 : print(G.subgraph(subset).graph6_string())
                
indexx = 0 
for g6 in g6_list:
    print("Dense Proper Subgraphs of Graph " + str(indexx) + ":")
    for i in [26,25,24,23,22,21,20,19,18,17]:
        k =  find_densest_subgraph(Graph(g6), i)
    indexx = indexx + 1
    print(" ")
