# 1 - Teste add sem overflow
# $s0 = 1		=> 0x00000001
add $t0, $s0, $s0	# $t0 = 1 + 1 => $t0 = 2

# 2 - Teste sub sem overflow
# $s0 = 1		=> 0x00000001
sub $t1, $s0, $s0	# $t0 = 1 - 1 => $t1 = 0

# 3 - Teste add com overflow
# $s1 = 2.147.483.647	=> 0x7FFFFFFF
# $s0 = 1				=> 0x00000001
add $t2, $s1, $s0	# $t2 = overflow

# 4 - Teste sub com overflow
# $s1 = 2.147.483.647	=> 0x7FFFFFFF
# $s2 = -1			=> 0xFFFFFFFF
sub $t3, $s1, $s2		# $t3 = overflow

# 5 - Teste $zero
# $t0 = 2		=> 0x00000002
add $t4, $zero, $t0	# $t4 = 0 + 2 => $t4 = 2

# 6 - Teste or
# $t0 = 2 		=> 0x00000002
# $s0 = 1 		=> 0x00000001
or $t5, $t0, $s0 	# $t0 or $s0 => $t5 = 3

# 7 - Teste and
# $t0 = 2 		=> 0x00000002
# $s0 = 1 		=> 0x00000001
and $t6, $t0, $s0 	# $t0 and $s0 => $t6 = 0
