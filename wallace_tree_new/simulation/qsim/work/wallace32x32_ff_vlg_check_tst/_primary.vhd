library verilog;
use verilog.vl_types.all;
entity wallace32x32_ff_vlg_check_tst is
    port(
        Result          : in     vl_logic_vector(63 downto 0);
        sampler_rx      : in     vl_logic
    );
end wallace32x32_ff_vlg_check_tst;
