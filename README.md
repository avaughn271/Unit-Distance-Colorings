The file "girth5_chrom4.txt" contains 8 graphs, one on each line in graph6 format. They are canonically labeled using nauty's "labelg" function and are sorted as strings. These graphs have the following properties:

They are non-isomorphic.

- ~/desktop/Archived*/nauty2_9_3/shortg girth5_chrom4.txt temp.txt
 

All of them are on 27 vertices with 51 edges and all of them have girth 5.

-~/nauty2_9_3/countg  girth5_chrom4.txt  -n27 -e51 -g5

All of them have chromatic number 4 and more-specifically all of them are 4-critical (meaning removing any edge results in chromatic number 3).

-sage check_minimal.sage girth5_chrom4.txt 

All of them have exactly one proper subgraph that is dense.

-sage getDenseSubgraphs.sage

Furthermore, it can checked using shortg that it is the same subgraph between all graphs.

All graphs are formed by taking this core and a disjoint 5-cycle, and adding 5 edges between them.

-sage pentagon_attach.sage

nauty version 2.9.3 was used everywhere.
