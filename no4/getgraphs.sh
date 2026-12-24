 
for nodess in  7 8 9 10 11 12 13 14 15 16
do
  
~/Downloads/nauty2_8_9/geng  $nodess 1:1000   -d3 -f -c ${nodess}.txt

~/Downloads/nauty2_8_9/pickg  -~N1:3 ${nodess}.txt ${nodess}_chrom.txt

rm ${nodess}.txt 
 
done