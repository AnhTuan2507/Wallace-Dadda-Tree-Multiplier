library verilog;
use verilog.vl_types.all;
entity wallace32x32_ff is
    port(
        clk             : in     vl_logic;
        rst             : in     vl_logic;
        A               : in     vl_logic_vector(31 downto 0);
        B               : in     vl_logic_vector(31 downto 0);
        Result          : out    vl_logic_vector(63 downto 0)
    );
end wallace32x32_ff;
