#!usr/bin/perl 

$file2 = $ARGV[0];

$tag = $ARGV[1];

for $m (1..100) {

@consense = ();

open ($FH, '<', $file2) or die "Cannot open $file2\n";
while ($line = <$FH>) {
chomp ($line); 

      @data = split (/\t/, $line);
  %ct = ();
  $pt = ();    
  $tot= 0;    
if ($data[2] != 0 ) { 
        @seq = split(//, $data[3]);
        for $k (0..$#seq) {
            $ct{$seq[$i]}++;
            $tot++;
        }
        foreach $key (keys %ct) {
            $pt{$key} = $ct{$key}/$tot; 
        }        
        $n = int(rand($#seq));
	unless ($pt{$n} > 0.25) {
            $n = int(rand($#seq)); 
        }
            push(@consense, $seq[$n]); 
        
}
           
}      
close($FH);


$output = "$tag"."_"."$m".".FNA";
print  "$output\n";
open($OUT, '>', $output);
################################
print $OUT ">$tag"."_"."$m\n";
$ct = 0;

for $m (0..$#consense) {
       if ($ct == 99 ){
             print $OUT "\n";
             $ct = 0
       }
       print $OUT  $consense[$m];
       $ct++; 
}
      print $OUT "\n";
}
