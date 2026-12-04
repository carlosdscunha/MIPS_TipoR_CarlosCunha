library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mips is
  Port ( 
    	clk     	: in  std_logic;
	rst     	: in  std_logic;
	zero            : out std_logic;
	Result        	: out std_logic_vector(31 downto 0);
	WriteData	: out std_logic_vector(31 downto 0);
	PC		: out std_logic_vector(31 downto 0);
	PCBranch	: out std_logic_vector(31 downto 0);
	Resultado    	: out std_logic_vector(31 downto 0)
);
end mips;

architecture Behavioral of mips is
		
--	component adder is 
--	port(
--		a, b: in STD_LOGIC_VECTOR(31 downto 0);
--		y:out STD_LOGIC_VECTOR(31 downto 0)
--	);
--	end component;
--
--
--	component signext is 
--	port(
--		a: in STD_LOGIC_VECTOR(15 downto 0);
--		y: out STD_LOGIC_VECTOR(31 downto 0)
--	);
--	end component;
--
--
--	component mux2 is
--	generic(width: integer);
--	port(
--		d0, d1: in STD_LOGIC_VECTOR(width-1 downto 0);
--		s:in STD_LOGIC;
--		y:out STD_LOGIC_VECTOR(width-1 downto 0)
--	);
--	end component;		
--			
--	component dmem is
--		port 
--		(
--			clk	: in std_logic;
--			addr	: in std_logic_vector(31 downto 0);
--			data	: in std_logic_vector(31 downto 0);
--			we	: in std_logic;
--			q	: out std_logic_vector(31 downto 0)
--		);
--	end component;		
--
--
--    component flopr is 
--	 generic(width: integer);
--        port(
--            clk   : in STD_LOGIC; 
--            reset : in STD_LOGIC;
--            d     : in STD_LOGIC_VECTOR(width-1 downto 0);
--            q     : out STD_LOGIC_VECTOR(width-1 downto 0)
--        );
--    end component;
--
--    component imem is
--        port (
--            addr : in  std_logic_vector(7 downto 0);
--            rd   : out std_logic_vector(31 downto 0)
--        );
--    end component;
--
--    component regfile is 
--	 
--        port(
--            clk           : in STD_LOGIC;
--            we3           : in STD_LOGIC;
--            ra1, ra2, wa3 : in STD_LOGIC_VECTOR(4 downto 0);
--            wd3           : in STD_LOGIC_VECTOR(31 downto 0);
--            rd1, rd2      : out STD_LOGIC_VECTOR(31 downto 0)
--        );
--    end component;
--
--    component controller is 
--        port(
--            op, funct  : in STD_LOGIC_VECTOR(5 downto 0);
--            memtoreg   : out STD_LOGIC;
--            memwrite   : out STD_LOGIC;
--	    branch     : out STD_LOGIC;
--            alusrc     : out STD_LOGIC;
--            regdst     : out STD_LOGIC;
--            regwrite   : out STD_LOGIC;
--            alucontrol : out STD_LOGIC_VECTOR(2 downto 0)
--        );
--    end component;
--    
--    component alu is
--        Port ( 
--		alucontrol	: in std_logic_vector(2 downto 0);
--		SrcA		:  in std_logic_vector(31 downto 0);
--		SrcB		:  in std_logic_vector(31 downto 0);
--		aluresult	:  out std_logic_vector(31 downto 0);
--		zero   		: out STD_LOGIC
--        );
--    end component;
--	 
--	 
--	component sl2 is 
--	port(
--		a: in STD_LOGIC_VECTOR(31 downto 0);
--		y: out STD_LOGIC_VECTOR(31 downto 0)
--	);
--	end component; 



begin
--
--	 
--pcmux: mux2 generic map(32)
--    port map(
--	d1=>, 
--        d0=>, 
--        s => , 
--        y =>  
--    );	 
--	 
--    pcreg: flopr generic map(32) 
--    port map(
--        clk   => ,
--        reset => ,
--        d     => ,
--        q     => 
--    );	 
--	 
--    imem1: imem
--    port map(
--        addr => ,
--        rd   =>  
--    );	 
--	 
--    pcadd1: adder
--    port map(
--        a  => ,
--        b => ,
--        y  => 
--    );
--	 
--    se: signext
--    port map(
--	a=>,
--        y => 
--    );
--
--    immsh: sl2
--    port map(
--	a=>,
--        y => 
--    );	 
--	 
--    pcadd2: adder
--    port map(
--        a   => ,
--        b => ,
--        y    => 
--    );
--	  
--    cont: controller
--    port map(
--        op         => ,
--        funct      => ,
--        memtoreg   => ,
--        memwrite   => ,
--	branch     => ,
--        alusrc     => ,
--        regdst     => ,
--        regwrite   => ,
--        alucontrol =>  
--    );
--
--    rf: regfile
--    port map(
--        clk => ,
--        we3 => ,
--        ra1 => , 
--        ra2 => , 
--        wa3 => , 
--        wd3 => ,
--        rd1 => , 
--        rd2 => 
--    );
--
--    srcbmux: mux2 generic map(32)
--    port map(
--	d0=>,
--        d1=> ,
--        s => ,
--        y => 
--    );
--	 
--    wrmux: mux2 generic map(5)
--    port map(
--	d0=>, 
--        d1=>, 
--        s => ,
--        y => 
--    );
--
--    mainalu: alu
--    port map(
--	alucontrol=>,
--        SrcA => ,
--        SrcB => ,
--        aluresult => ,
--	zero=>zero
--    );
--
--    dmem1: dmem
--    port map(
--	clk=>,
--        addr => ,
--        data => ,
--        we => ,
--	q=>
--    );
--	 
--    resmux: mux2 generic map(32)
--    port map(
--	d0=>,
--        d1 => ,
--        s => ,
--        y => 
--    );
--	 
	 
end Behavioral;
