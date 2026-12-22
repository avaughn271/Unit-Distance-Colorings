The file "girth5_chrom4.txt" contains 8 graphs, one on each line in graph6 format. They are canonically labeled using nauty's "labelg" function and are sorted as strings. These graphs have the following properties:

All of them are on 27 vertices with 51 edges and all of them have girth 5.

~/nauty2_9_3/countg  girth5_chrom4.txt  -n27 -e51 -g5

All of them have chromatic number 4.

All of them are 4-critical (meaning removing any edge results in chromatic number 3.)




nauty version 2.9.3 was used everywhere.
