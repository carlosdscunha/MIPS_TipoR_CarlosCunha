# 1 - Teste adição normal
# $s0 = 1
# $s1 = 1
add $t0, $s0, $s1	# $t0 = 1 + 1 => $t0 = 2

# 2 - Teste subtração normal
# $s0 = 1
# $s1 = 1
sub $t0, $s1, $s1	# $t0 = 1 - 1 => $t0 = 0

# 3 - Teste overflow add
# $s2 = -2.147.483.648
# $s3 = -1
add $t0, $s2, $s3	# $t0 = overflow
