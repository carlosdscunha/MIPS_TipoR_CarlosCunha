# 1 - Teste adição normal
#add $t0, $zero, $s0	# $t1 = 1
#add $t1, $zero, $s1	# $t2 = 1
add $t0, $s0, $s1		# $t0 = 1 + 1 => $t0 = 2

# 2 - Teste subtração normal
#add $t0, $zero, $s0	# $t1 = 1
#add $t2, $zero, $s1	# $t2 = 1
sub $t1, $s0, $s1		# $t0 = 1 - 1 => $t0 = 0

# 3 - Teste overflow add
#add $t1, $zero, $s2	# $t2 = -2.147.483.648
#add $t2, $zero, $s3	# $t3 = -1
add $t0, $s2, $s3		# $t0 = overflow
