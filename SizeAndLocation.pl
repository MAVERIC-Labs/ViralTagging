#!usr/bin/perl 
use POSIX;

$file = $ARGV[0];
$tag = substr ($file, 6, -6);



open ($FH, '<', $file) or die "Cannot open $file\n";
while ($line = <$FH>) {
	chomp ($line);
	if ($line =~ />($1)/) {
		$sequence = '';
	}
	else{
		$sequence=$sequence.$line;
	}
}
close($FH);


$longseq = $sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence.$sequence;

$gap = 0;
$size = 5000;

while ($size < 175000) {
for $i (1..36) {
	$output = "$tag"."_"."$size"."_"."$i".".CON";
	open($OUT, '>', $output);
	$seq = substr($longseq, $gap, $size);
	print $OUT ">$output\n$seq\n";
}
	$size = $size + 5000;
}
