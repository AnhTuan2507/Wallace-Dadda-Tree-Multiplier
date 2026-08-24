`timescale 1ns/1ps

module tb_dadda;

    //-----------------------------
    // DUT Signals
    //-----------------------------
    reg  [31:0] A;
    reg  [31:0] B;

    wire [63:0] Result;

    dadda32x32 DUT
    (
        .A(A),
        .B(B),
        .Result(Result)
    );

    //-----------------------------
    // Variables
    //-----------------------------

    integer i;
    integer Pass;
    integer Fail;

    reg [63:0] Expected;

    integer ResultFile;
    integer ErrorFile;

    time t_start;
    time t_delay;

    time MaxDelay;
    time MinDelay;
    time TotalDelay;

    //-----------------------------
    // Task
    //-----------------------------

    task automatic Check;

        input [31:0] Ain;
        input [31:0] Bin;

        begin

            //-------------------------
            // Apply input
            //-------------------------

            A = Ain;
            B = Bin;

            Expected = Ain * Bin;

            t_start = $time;

            #1;

            t_delay = $time - t_start;

            //-------------------------
            // Correctness
            //-------------------------

            if(Result === Expected)
            begin

                Pass = Pass + 1;

                $fwrite(ResultFile,
                "PASS : A=%h B=%h Result=%h\n",
                Ain,Bin,Result);

            end
            else
            begin

                Fail = Fail + 1;

                $display("-------------------------------------");
                $display("ERROR!");
                $display("A        = %h",Ain);
                $display("B        = %h",Bin);
                $display("Expected = %h",Expected);
                $display("Result   = %h",Result);
                $display("-------------------------------------");

                $fwrite(ErrorFile,
                "FAIL : A=%h B=%h Expected=%h Result=%h\n",
                Ain,Bin,Expected,Result);

            end

            //-------------------------
            // Delay statistics
            //-------------------------

            if(t_delay > MaxDelay)
                MaxDelay = t_delay;

            if(t_delay < MinDelay)
                MinDelay = t_delay;

            TotalDelay = TotalDelay + t_delay;

        end

    endtask

    //-----------------------------
    // Main
    //-----------------------------

    initial
    begin

        ResultFile = $fopen("result.txt","w");
        ErrorFile  = $fopen("error_log.txt","w");

        Pass = 0;
        Fail = 0;

        MaxDelay = 0;
        MinDelay = 64'h7FFFFFFFFFFFFFFF;
        TotalDelay = 0;

        //--------------------------------------------------
        // Corner cases
        //--------------------------------------------------

        Check(32'd0,32'd0);
        Check(32'd0,32'd1);
        Check(32'd1,32'd1);

        Check(32'hFFFFFFFF,32'hFFFFFFFF);
        Check(32'hFFFFFFFF,32'd1);

        Check(32'hAAAAAAAA,32'h55555555);

        Check(32'h12345678,32'h87654321);

        Check(32'h80000000,32'd2);

        //--------------------------------------------------
        // Random test
        //--------------------------------------------------

        for(i=0;i<100000;i=i+1)
        begin

            Check($random,$random);

            if(i%10000==0)
                $display("%0d %% Completed",i/1000);

        end

        //--------------------------------------------------
        // Report
        //--------------------------------------------------

        $display("");
        $display("=====================================");
        $display("        WALLACE TREE REPORT");
        $display("=====================================");
        $display("PASS = %0d",Pass);
        $display("FAIL = %0d",Fail);
        $display("TOTAL= %0d",Pass+Fail);

        if(Pass+Fail!=0)
            $display("Accuracy = %0f %%",100.0*Pass/(Pass+Fail));

        $display("");

        $display("Delay Statistics");

        $display("Min Delay = %0t",MinDelay);
        $display("Max Delay = %0t",MaxDelay);
        $display("Avg Delay = %0t",TotalDelay/(Pass+Fail));

        $display("=====================================");

        $fclose(ResultFile);
        $fclose(ErrorFile);

        $finish;

    end

endmodule