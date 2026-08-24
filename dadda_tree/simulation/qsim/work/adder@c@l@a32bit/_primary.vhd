library verilog;
use verilog.vl_types.all;
entity adderCLA32bit is
    port(
        A               : in     vl_logic_vector(31 downto 0);
        B               : in     vl_logic_vector(31 downto 0);
        C               : in     vl_logic;
        result          : out    vl_logic_vector(31 downto 0)
    );
end adderCLA32bit;
