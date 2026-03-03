circuit All :
  module pc :
    input clock : Clock
    input reset : UInt<1>
    input io_current : UInt<32>
    output io_pcount : UInt<32>
    output io_pcnew : UInt<32>

    reg reg : UInt<32>, clock with :
      reset => (UInt<1>("h0"), reg) @[pc.scala 11:18]
    node _io_pcnew_T = add(reg, UInt<3>("h4")) @[pc.scala 13:17]
    node _io_pcnew_T_1 = tail(_io_pcnew_T, 1) @[pc.scala 13:17]
    io_pcount <= reg @[pc.scala 14:11]
    io_pcnew <= _io_pcnew_T_1 @[pc.scala 13:10]
    reg <= mux(reset, UInt<32>("h0"), io_current) @[pc.scala 11:18 pc.scala 11:18 pc.scala 12:5]

  module instrmem :
    input clock : Clock
    input reset : UInt<1>
    input io_addr : UInt<10>
    output io_data : UInt<32>

    mem instrmem : @[instrmem.scala 9:19]
      data-type => UInt<32>
      depth => 2
      read-latency => 0
      write-latency => 1
      reader => io_data_MPORT
      read-under-write => undefined
    node _io_data_T = bits(io_addr, 0, 0) @[instrmem.scala 11:20]
    io_data <= instrmem.io_data_MPORT.data @[instrmem.scala 11:9]
    instrmem.io_data_MPORT.addr <= _io_data_T @[instrmem.scala 11:20]
    instrmem.io_data_MPORT.en <= UInt<1>("h1") @[instrmem.scala 11:20]
    instrmem.io_data_MPORT.clk <= clock @[instrmem.scala 11:20]

  module immgen :
    input clock : Clock
    input reset : UInt<1>
    input io_inst : UInt<32>
    output io_imm_i : SInt<32>
    output io_imm_u : SInt<32>
    output io_imm_s : SInt<32>
    output io_imm_sb : SInt<32>
    output io_imm_uj : SInt<32>

    node immI = bits(io_inst, 31, 20) @[immgen.scala 15:19]
    node sign = bits(immI, 11, 11) @[immgen.scala 16:16]
    node _io_imm_i_T = bits(sign, 0, 0) @[Bitwise.scala 72:15]
    node io_imm_i_hi = mux(_io_imm_i_T, UInt<20>("hfffff"), UInt<20>("h0")) @[Bitwise.scala 72:12]
    node _io_imm_i_T_1 = cat(io_imm_i_hi, immI) @[Cat.scala 30:58]
    node _io_imm_i_T_2 = asSInt(_io_imm_i_T_1) @[immgen.scala 17:38]
    node immU = bits(io_inst, 31, 12) @[immgen.scala 19:19]
    node _io_imm_u_T = cat(immU, UInt<12>("h0")) @[Cat.scala 30:58]
    node _io_imm_u_T_1 = asSInt(_io_imm_u_T) @[immgen.scala 20:34]
    node immS = bits(io_inst, 31, 25) @[immgen.scala 22:19]
    node immS2 = bits(io_inst, 11, 7) @[immgen.scala 23:20]
    node _io_imm_s_T = bits(io_inst, 31, 31) @[immgen.scala 24:34]
    node _io_imm_s_T_1 = bits(_io_imm_s_T, 0, 0) @[Bitwise.scala 72:15]
    node io_imm_s_hi_hi = mux(_io_imm_s_T_1, UInt<20>("hfffff"), UInt<20>("h0")) @[Bitwise.scala 72:12]
    node io_imm_s_hi = cat(io_imm_s_hi_hi, immS) @[Cat.scala 30:58]
    node _io_imm_s_T_2 = cat(io_imm_s_hi, immS2) @[Cat.scala 30:58]
    node _io_imm_s_T_3 = asSInt(_io_imm_s_T_2) @[immgen.scala 24:52]
    node immSB = bits(io_inst, 31, 31) @[immgen.scala 26:21]
    node immSB2 = bits(io_inst, 7, 7) @[immgen.scala 27:22]
    node immSB3 = bits(io_inst, 30, 25) @[immgen.scala 28:22]
    node immSB4 = bits(io_inst, 11, 8) @[immgen.scala 29:22]
    node io_imm_sb_lo = cat(immSB4, UInt<1>("h0")) @[Cat.scala 30:58]
    node io_imm_sb_hi_hi = cat(immSB, immSB2) @[Cat.scala 30:58]
    node io_imm_sb_hi = cat(io_imm_sb_hi_hi, immSB3) @[Cat.scala 30:58]
    node _io_imm_sb_T = cat(io_imm_sb_hi, io_imm_sb_lo) @[Cat.scala 30:58]
    node _io_imm_sb_T_1 = asSInt(_io_imm_sb_T) @[immgen.scala 30:57]
    node immUJ = bits(io_inst, 30, 21) @[immgen.scala 32:21]
    node immUJ2 = bits(io_inst, 20, 20) @[immgen.scala 33:22]
    node immUJ3 = bits(io_inst, 19, 12) @[immgen.scala 34:22]
    node immUJ4 = bits(io_inst, 31, 31) @[immgen.scala 35:22]
    node io_imm_uj_lo = cat(immUJ4, UInt<1>("h0")) @[Cat.scala 30:58]
    node io_imm_uj_hi_hi = cat(immUJ, immUJ2) @[Cat.scala 30:58]
    node io_imm_uj_hi = cat(io_imm_uj_hi_hi, immUJ3) @[Cat.scala 30:58]
    node _io_imm_uj_T = cat(io_imm_uj_hi, io_imm_uj_lo) @[Cat.scala 30:58]
    node _io_imm_uj_T_1 = asSInt(_io_imm_uj_T) @[immgen.scala 36:57]
    io_imm_i <= _io_imm_i_T_2 @[immgen.scala 17:11]
    io_imm_u <= _io_imm_u_T_1 @[immgen.scala 20:11]
    io_imm_s <= _io_imm_s_T_3 @[immgen.scala 24:11]
    io_imm_sb <= _io_imm_sb_T_1 @[immgen.scala 30:13]
    io_imm_uj <= _io_imm_uj_T_1 @[immgen.scala 36:13]

  module control :
    input clock : Clock
    input reset : UInt<1>
    input io_opcode : UInt<7>
    output io_memWrite : UInt<1>
    output io_memRead : UInt<1>
    output io_branch : UInt<1>
    output io_regWrite : UInt<1>
    output io_memToReg : UInt<1>
    output io_aluOp : UInt<3>
    output io_operandASel : UInt<2>
    output io_operandBSel : UInt<1>
    output io_extendSel : UInt<2>
    output io_nextPCSel : UInt<2>

    node _T = eq(UInt<7>("h33"), io_opcode) @[Conditional.scala 37:30]
    node _T_1 = eq(UInt<7>("h3"), io_opcode) @[Conditional.scala 37:30]
    node _T_2 = eq(UInt<7>("h23"), io_opcode) @[Conditional.scala 37:30]
    node _T_3 = eq(UInt<7>("h63"), io_opcode) @[Conditional.scala 37:30]
    node _T_4 = eq(UInt<7>("h13"), io_opcode) @[Conditional.scala 37:30]
    node _T_5 = eq(UInt<7>("h6f"), io_opcode) @[Conditional.scala 37:30]
    node _T_6 = eq(UInt<7>("h67"), io_opcode) @[Conditional.scala 37:30]
    node _T_7 = eq(UInt<7>("h37"), io_opcode) @[Conditional.scala 37:30]
    node _GEN_0 = mux(_T_7, UInt<3>("h7"), UInt<1>("h0")) @[Conditional.scala 39:67 control.scala 53:37 control.scala 43:15]
    node _GEN_1 = mux(_T_6, UInt<3>("h6"), _GEN_0) @[Conditional.scala 39:67 control.scala 52:37]
    node _GEN_2 = mux(_T_5, UInt<3>("h5"), _GEN_1) @[Conditional.scala 39:67 control.scala 51:37]
    node _GEN_3 = mux(_T_4, UInt<3>("h4"), _GEN_2) @[Conditional.scala 39:67 control.scala 50:37]
    node _GEN_4 = mux(_T_3, UInt<2>("h3"), _GEN_3) @[Conditional.scala 39:67 control.scala 49:37]
    node _GEN_5 = mux(_T_2, UInt<2>("h2"), _GEN_4) @[Conditional.scala 39:67 control.scala 48:37]
    node _GEN_6 = mux(_T_1, UInt<1>("h1"), _GEN_5) @[Conditional.scala 39:67 control.scala 47:37]
    node _GEN_7 = mux(_T, UInt<1>("h0"), _GEN_6) @[Conditional.scala 40:58 control.scala 46:37]
    node instrType = pad(_GEN_7, 4) @[control.scala 41:25]
    node _T_8 = eq(UInt<1>("h0"), instrType) @[Conditional.scala 37:30]
    node _T_9 = eq(UInt<1>("h1"), instrType) @[Conditional.scala 37:30]
    node _T_10 = eq(UInt<2>("h2"), instrType) @[Conditional.scala 37:30]
    node _T_11 = eq(UInt<2>("h3"), instrType) @[Conditional.scala 37:30]
    node _T_12 = eq(UInt<3>("h4"), instrType) @[Conditional.scala 37:30]
    node _T_13 = eq(UInt<3>("h6"), instrType) @[Conditional.scala 37:30]
    node _T_14 = eq(UInt<3>("h5"), instrType) @[Conditional.scala 37:30]
    node _T_15 = eq(UInt<3>("h7"), instrType) @[Conditional.scala 37:30]
    node _GEN_8 = mux(_T_15, UInt<1>("h1"), UInt<1>("h0")) @[Conditional.scala 39:67 control.scala 100:17 control.scala 33:17]
    node _GEN_9 = mux(_T_15, UInt<1>("h0"), UInt<1>("h0")) @[Conditional.scala 39:67 control.scala 101:20 control.scala 36:20]
    node _GEN_10 = mux(_T_15, UInt<3>("h7"), UInt<1>("h0")) @[Conditional.scala 39:67 control.scala 104:14 control.scala 35:14]
    node _GEN_11 = mux(_T_14, UInt<1>("h1"), _GEN_8) @[Conditional.scala 39:67 control.scala 94:17]
    node _GEN_12 = mux(_T_14, UInt<2>("h3"), _GEN_9) @[Conditional.scala 39:67 control.scala 95:20]
    node _GEN_13 = mux(_T_14, UInt<1>("h1"), UInt<1>("h0")) @[Conditional.scala 39:67 control.scala 96:18 control.scala 39:18]
    node _GEN_14 = mux(_T_14, UInt<3>("h5"), _GEN_10) @[Conditional.scala 39:67 control.scala 97:14]
    node _GEN_15 = mux(_T_14, UInt<1>("h0"), _GEN_8) @[Conditional.scala 39:67 control.scala 37:20]
    node _GEN_16 = mux(_T_14, UInt<1>("h0"), _GEN_9) @[Conditional.scala 39:67 control.scala 38:18]
    node _GEN_17 = mux(_T_13, UInt<1>("h1"), _GEN_11) @[Conditional.scala 39:67 control.scala 88:17]
    node _GEN_18 = mux(_T_13, UInt<1>("h1"), _GEN_12) @[Conditional.scala 39:67 control.scala 89:20]
    node _GEN_19 = mux(_T_13, UInt<2>("h2"), _GEN_13) @[Conditional.scala 39:67 control.scala 90:18]
    node _GEN_20 = mux(_T_13, UInt<3>("h5"), _GEN_14) @[Conditional.scala 39:67 control.scala 91:14]
    node _GEN_21 = mux(_T_13, UInt<1>("h0"), _GEN_15) @[Conditional.scala 39:67 control.scala 37:20]
    node _GEN_22 = mux(_T_13, UInt<1>("h0"), _GEN_16) @[Conditional.scala 39:67 control.scala 38:18]
    node _GEN_23 = mux(_T_12, UInt<1>("h1"), _GEN_17) @[Conditional.scala 39:67 control.scala 83:17]
    node _GEN_24 = mux(_T_12, UInt<1>("h1"), _GEN_21) @[Conditional.scala 39:67 control.scala 84:20]
    node _GEN_25 = mux(_T_12, UInt<3>("h4"), _GEN_20) @[Conditional.scala 39:67 control.scala 85:14]
    node _GEN_26 = mux(_T_12, UInt<1>("h0"), _GEN_18) @[Conditional.scala 39:67 control.scala 36:20]
    node _GEN_27 = mux(_T_12, UInt<1>("h0"), _GEN_19) @[Conditional.scala 39:67 control.scala 39:18]
    node _GEN_28 = mux(_T_12, UInt<1>("h0"), _GEN_22) @[Conditional.scala 39:67 control.scala 38:18]
    node _GEN_29 = mux(_T_11, UInt<1>("h1"), UInt<1>("h0")) @[Conditional.scala 39:67 control.scala 78:15 control.scala 32:15]
    node _GEN_30 = mux(_T_11, UInt<1>("h0"), _GEN_27) @[Conditional.scala 39:67 control.scala 79:18]
    node _GEN_31 = mux(_T_11, UInt<2>("h3"), _GEN_25) @[Conditional.scala 39:67 control.scala 80:14]
    node _GEN_32 = mux(_T_11, UInt<1>("h0"), _GEN_23) @[Conditional.scala 39:67 control.scala 33:17]
    node _GEN_33 = mux(_T_11, UInt<1>("h0"), _GEN_24) @[Conditional.scala 39:67 control.scala 37:20]
    node _GEN_34 = mux(_T_11, UInt<1>("h0"), _GEN_26) @[Conditional.scala 39:67 control.scala 36:20]
    node _GEN_35 = mux(_T_11, UInt<1>("h0"), _GEN_28) @[Conditional.scala 39:67 control.scala 38:18]
    node _GEN_36 = mux(_T_10, UInt<1>("h1"), UInt<1>("h0")) @[Conditional.scala 39:67 control.scala 72:17 control.scala 30:17]
    node _GEN_37 = mux(_T_10, UInt<1>("h1"), _GEN_33) @[Conditional.scala 39:67 control.scala 73:20]
    node _GEN_38 = mux(_T_10, UInt<1>("h1"), _GEN_35) @[Conditional.scala 39:67 control.scala 74:18]
    node _GEN_39 = mux(_T_10, UInt<2>("h2"), _GEN_31) @[Conditional.scala 39:67 control.scala 75:14]
    node _GEN_40 = mux(_T_10, UInt<1>("h0"), _GEN_29) @[Conditional.scala 39:67 control.scala 32:15]
    node _GEN_41 = mux(_T_10, UInt<1>("h0"), _GEN_30) @[Conditional.scala 39:67 control.scala 39:18]
    node _GEN_42 = mux(_T_10, UInt<1>("h0"), _GEN_32) @[Conditional.scala 39:67 control.scala 33:17]
    node _GEN_43 = mux(_T_10, UInt<1>("h0"), _GEN_34) @[Conditional.scala 39:67 control.scala 36:20]
    node _GEN_44 = mux(_T_9, UInt<1>("h1"), _GEN_42) @[Conditional.scala 39:67 control.scala 65:17]
    node _GEN_45 = mux(_T_9, UInt<1>("h1"), UInt<1>("h0")) @[Conditional.scala 39:67 control.scala 66:16 control.scala 31:16]
    node _GEN_46 = mux(_T_9, UInt<1>("h1"), _GEN_37) @[Conditional.scala 39:67 control.scala 68:20]
    node _GEN_47 = mux(_T_9, UInt<1>("h1"), _GEN_39) @[Conditional.scala 39:67 control.scala 69:14]
    node _GEN_48 = mux(_T_9, UInt<1>("h0"), _GEN_36) @[Conditional.scala 39:67 control.scala 30:17]
    node _GEN_49 = mux(_T_9, UInt<1>("h0"), _GEN_38) @[Conditional.scala 39:67 control.scala 38:18]
    node _GEN_50 = mux(_T_9, UInt<1>("h0"), _GEN_40) @[Conditional.scala 39:67 control.scala 32:15]
    node _GEN_51 = mux(_T_9, UInt<1>("h0"), _GEN_41) @[Conditional.scala 39:67 control.scala 39:18]
    node _GEN_52 = mux(_T_9, UInt<1>("h0"), _GEN_43) @[Conditional.scala 39:67 control.scala 36:20]
    node _GEN_53 = mux(_T_8, UInt<1>("h1"), _GEN_44) @[Conditional.scala 40:58 control.scala 58:17]
    node _GEN_54 = mux(_T_8, UInt<1>("h0"), _GEN_47) @[Conditional.scala 40:58 control.scala 59:14]
    node _GEN_55 = mux(_T_8, UInt<1>("h0"), _GEN_52) @[Conditional.scala 40:58 control.scala 60:20]
    node _GEN_56 = mux(_T_8, UInt<1>("h0"), _GEN_46) @[Conditional.scala 40:58 control.scala 61:20]
    node _GEN_57 = mux(_T_8, UInt<1>("h0"), _GEN_45) @[Conditional.scala 40:58 control.scala 62:17]
    node _GEN_58 = mux(_T_8, UInt<1>("h0"), _GEN_48) @[Conditional.scala 40:58 control.scala 30:17]
    node _GEN_59 = mux(_T_8, UInt<1>("h0"), _GEN_49) @[Conditional.scala 40:58 control.scala 38:18]
    node _GEN_60 = mux(_T_8, UInt<1>("h0"), _GEN_50) @[Conditional.scala 40:58 control.scala 32:15]
    node _GEN_61 = mux(_T_8, UInt<1>("h0"), _GEN_51) @[Conditional.scala 40:58 control.scala 39:18]
    io_memWrite <= _GEN_58
    io_memRead <= _GEN_57
    io_branch <= _GEN_60
    io_regWrite <= _GEN_53
    io_memToReg <= _GEN_57
    io_aluOp <= _GEN_54
    io_operandASel <= _GEN_55
    io_operandBSel <= _GEN_56
    io_extendSel <= _GEN_59
    io_nextPCSel <= _GEN_61

  module registerfile :
    input clock : Clock
    input reset : UInt<1>
    input io_raddr1 : UInt<5>
    input io_raddr2 : UInt<5>
    input io_waddr : UInt<5>
    input io_wdata : SInt<32>
    output io_rdata1 : SInt<32>
    output io_rdata2 : SInt<32>
    input io_wen : UInt<1>

    reg regs_0 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_0) @[registerfile.scala 15:19]
    reg regs_1 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_1) @[registerfile.scala 15:19]
    reg regs_2 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_2) @[registerfile.scala 15:19]
    reg regs_3 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_3) @[registerfile.scala 15:19]
    reg regs_4 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_4) @[registerfile.scala 15:19]
    reg regs_5 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_5) @[registerfile.scala 15:19]
    reg regs_6 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_6) @[registerfile.scala 15:19]
    reg regs_7 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_7) @[registerfile.scala 15:19]
    reg regs_8 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_8) @[registerfile.scala 15:19]
    reg regs_9 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_9) @[registerfile.scala 15:19]
    reg regs_10 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_10) @[registerfile.scala 15:19]
    reg regs_11 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_11) @[registerfile.scala 15:19]
    reg regs_12 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_12) @[registerfile.scala 15:19]
    reg regs_13 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_13) @[registerfile.scala 15:19]
    reg regs_14 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_14) @[registerfile.scala 15:19]
    reg regs_15 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_15) @[registerfile.scala 15:19]
    reg regs_16 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_16) @[registerfile.scala 15:19]
    reg regs_17 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_17) @[registerfile.scala 15:19]
    reg regs_18 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_18) @[registerfile.scala 15:19]
    reg regs_19 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_19) @[registerfile.scala 15:19]
    reg regs_20 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_20) @[registerfile.scala 15:19]
    reg regs_21 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_21) @[registerfile.scala 15:19]
    reg regs_22 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_22) @[registerfile.scala 15:19]
    reg regs_23 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_23) @[registerfile.scala 15:19]
    reg regs_24 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_24) @[registerfile.scala 15:19]
    reg regs_25 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_25) @[registerfile.scala 15:19]
    reg regs_26 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_26) @[registerfile.scala 15:19]
    reg regs_27 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_27) @[registerfile.scala 15:19]
    reg regs_28 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_28) @[registerfile.scala 15:19]
    reg regs_29 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_29) @[registerfile.scala 15:19]
    reg regs_30 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_30) @[registerfile.scala 15:19]
    reg regs_31 : SInt<32>, clock with :
      reset => (UInt<1>("h0"), regs_31) @[registerfile.scala 15:19]
    node _GEN_0 = validif(eq(UInt<1>("h0"), io_raddr1), regs_0) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_1 = mux(eq(UInt<1>("h1"), io_raddr1), regs_1, _GEN_0) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_2 = mux(eq(UInt<2>("h2"), io_raddr1), regs_2, _GEN_1) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_3 = mux(eq(UInt<2>("h3"), io_raddr1), regs_3, _GEN_2) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_4 = mux(eq(UInt<3>("h4"), io_raddr1), regs_4, _GEN_3) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_5 = mux(eq(UInt<3>("h5"), io_raddr1), regs_5, _GEN_4) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_6 = mux(eq(UInt<3>("h6"), io_raddr1), regs_6, _GEN_5) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_7 = mux(eq(UInt<3>("h7"), io_raddr1), regs_7, _GEN_6) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_8 = mux(eq(UInt<4>("h8"), io_raddr1), regs_8, _GEN_7) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_9 = mux(eq(UInt<4>("h9"), io_raddr1), regs_9, _GEN_8) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_10 = mux(eq(UInt<4>("ha"), io_raddr1), regs_10, _GEN_9) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_11 = mux(eq(UInt<4>("hb"), io_raddr1), regs_11, _GEN_10) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_12 = mux(eq(UInt<4>("hc"), io_raddr1), regs_12, _GEN_11) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_13 = mux(eq(UInt<4>("hd"), io_raddr1), regs_13, _GEN_12) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_14 = mux(eq(UInt<4>("he"), io_raddr1), regs_14, _GEN_13) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_15 = mux(eq(UInt<4>("hf"), io_raddr1), regs_15, _GEN_14) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_16 = mux(eq(UInt<5>("h10"), io_raddr1), regs_16, _GEN_15) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_17 = mux(eq(UInt<5>("h11"), io_raddr1), regs_17, _GEN_16) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_18 = mux(eq(UInt<5>("h12"), io_raddr1), regs_18, _GEN_17) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_19 = mux(eq(UInt<5>("h13"), io_raddr1), regs_19, _GEN_18) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_20 = mux(eq(UInt<5>("h14"), io_raddr1), regs_20, _GEN_19) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_21 = mux(eq(UInt<5>("h15"), io_raddr1), regs_21, _GEN_20) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_22 = mux(eq(UInt<5>("h16"), io_raddr1), regs_22, _GEN_21) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_23 = mux(eq(UInt<5>("h17"), io_raddr1), regs_23, _GEN_22) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_24 = mux(eq(UInt<5>("h18"), io_raddr1), regs_24, _GEN_23) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_25 = mux(eq(UInt<5>("h19"), io_raddr1), regs_25, _GEN_24) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_26 = mux(eq(UInt<5>("h1a"), io_raddr1), regs_26, _GEN_25) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_27 = mux(eq(UInt<5>("h1b"), io_raddr1), regs_27, _GEN_26) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_28 = mux(eq(UInt<5>("h1c"), io_raddr1), regs_28, _GEN_27) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_29 = mux(eq(UInt<5>("h1d"), io_raddr1), regs_29, _GEN_28) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_30 = mux(eq(UInt<5>("h1e"), io_raddr1), regs_30, _GEN_29) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_31 = mux(eq(UInt<5>("h1f"), io_raddr1), regs_31, _GEN_30) @[registerfile.scala 17:15 registerfile.scala 17:15]
    node _GEN_32 = validif(eq(UInt<1>("h0"), io_raddr2), regs_0) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_33 = mux(eq(UInt<1>("h1"), io_raddr2), regs_1, _GEN_32) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_34 = mux(eq(UInt<2>("h2"), io_raddr2), regs_2, _GEN_33) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_35 = mux(eq(UInt<2>("h3"), io_raddr2), regs_3, _GEN_34) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_36 = mux(eq(UInt<3>("h4"), io_raddr2), regs_4, _GEN_35) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_37 = mux(eq(UInt<3>("h5"), io_raddr2), regs_5, _GEN_36) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_38 = mux(eq(UInt<3>("h6"), io_raddr2), regs_6, _GEN_37) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_39 = mux(eq(UInt<3>("h7"), io_raddr2), regs_7, _GEN_38) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_40 = mux(eq(UInt<4>("h8"), io_raddr2), regs_8, _GEN_39) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_41 = mux(eq(UInt<4>("h9"), io_raddr2), regs_9, _GEN_40) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_42 = mux(eq(UInt<4>("ha"), io_raddr2), regs_10, _GEN_41) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_43 = mux(eq(UInt<4>("hb"), io_raddr2), regs_11, _GEN_42) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_44 = mux(eq(UInt<4>("hc"), io_raddr2), regs_12, _GEN_43) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_45 = mux(eq(UInt<4>("hd"), io_raddr2), regs_13, _GEN_44) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_46 = mux(eq(UInt<4>("he"), io_raddr2), regs_14, _GEN_45) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_47 = mux(eq(UInt<4>("hf"), io_raddr2), regs_15, _GEN_46) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_48 = mux(eq(UInt<5>("h10"), io_raddr2), regs_16, _GEN_47) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_49 = mux(eq(UInt<5>("h11"), io_raddr2), regs_17, _GEN_48) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_50 = mux(eq(UInt<5>("h12"), io_raddr2), regs_18, _GEN_49) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_51 = mux(eq(UInt<5>("h13"), io_raddr2), regs_19, _GEN_50) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_52 = mux(eq(UInt<5>("h14"), io_raddr2), regs_20, _GEN_51) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_53 = mux(eq(UInt<5>("h15"), io_raddr2), regs_21, _GEN_52) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_54 = mux(eq(UInt<5>("h16"), io_raddr2), regs_22, _GEN_53) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_55 = mux(eq(UInt<5>("h17"), io_raddr2), regs_23, _GEN_54) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_56 = mux(eq(UInt<5>("h18"), io_raddr2), regs_24, _GEN_55) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_57 = mux(eq(UInt<5>("h19"), io_raddr2), regs_25, _GEN_56) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_58 = mux(eq(UInt<5>("h1a"), io_raddr2), regs_26, _GEN_57) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_59 = mux(eq(UInt<5>("h1b"), io_raddr2), regs_27, _GEN_58) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_60 = mux(eq(UInt<5>("h1c"), io_raddr2), regs_28, _GEN_59) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_61 = mux(eq(UInt<5>("h1d"), io_raddr2), regs_29, _GEN_60) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_62 = mux(eq(UInt<5>("h1e"), io_raddr2), regs_30, _GEN_61) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _GEN_63 = mux(eq(UInt<5>("h1f"), io_raddr2), regs_31, _GEN_62) @[registerfile.scala 18:15 registerfile.scala 18:15]
    node _T = eq(io_wen, UInt<1>("h1")) @[registerfile.scala 20:17]
    node _T_1 = neq(io_waddr, UInt<1>("h0")) @[registerfile.scala 20:37]
    node _T_2 = and(_T, _T_1) @[registerfile.scala 20:24]
    node _regs_io_waddr = io_wdata @[registerfile.scala 21:21 registerfile.scala 21:21]
    node _GEN_64 = mux(eq(UInt<1>("h0"), io_waddr), _regs_io_waddr, regs_0) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_65 = mux(eq(UInt<1>("h1"), io_waddr), _regs_io_waddr, regs_1) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_66 = mux(eq(UInt<2>("h2"), io_waddr), _regs_io_waddr, regs_2) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_67 = mux(eq(UInt<2>("h3"), io_waddr), _regs_io_waddr, regs_3) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_68 = mux(eq(UInt<3>("h4"), io_waddr), _regs_io_waddr, regs_4) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_69 = mux(eq(UInt<3>("h5"), io_waddr), _regs_io_waddr, regs_5) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_70 = mux(eq(UInt<3>("h6"), io_waddr), _regs_io_waddr, regs_6) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_71 = mux(eq(UInt<3>("h7"), io_waddr), _regs_io_waddr, regs_7) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_72 = mux(eq(UInt<4>("h8"), io_waddr), _regs_io_waddr, regs_8) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_73 = mux(eq(UInt<4>("h9"), io_waddr), _regs_io_waddr, regs_9) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_74 = mux(eq(UInt<4>("ha"), io_waddr), _regs_io_waddr, regs_10) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_75 = mux(eq(UInt<4>("hb"), io_waddr), _regs_io_waddr, regs_11) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_76 = mux(eq(UInt<4>("hc"), io_waddr), _regs_io_waddr, regs_12) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_77 = mux(eq(UInt<4>("hd"), io_waddr), _regs_io_waddr, regs_13) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_78 = mux(eq(UInt<4>("he"), io_waddr), _regs_io_waddr, regs_14) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_79 = mux(eq(UInt<4>("hf"), io_waddr), _regs_io_waddr, regs_15) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_80 = mux(eq(UInt<5>("h10"), io_waddr), _regs_io_waddr, regs_16) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_81 = mux(eq(UInt<5>("h11"), io_waddr), _regs_io_waddr, regs_17) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_82 = mux(eq(UInt<5>("h12"), io_waddr), _regs_io_waddr, regs_18) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_83 = mux(eq(UInt<5>("h13"), io_waddr), _regs_io_waddr, regs_19) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_84 = mux(eq(UInt<5>("h14"), io_waddr), _regs_io_waddr, regs_20) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_85 = mux(eq(UInt<5>("h15"), io_waddr), _regs_io_waddr, regs_21) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_86 = mux(eq(UInt<5>("h16"), io_waddr), _regs_io_waddr, regs_22) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_87 = mux(eq(UInt<5>("h17"), io_waddr), _regs_io_waddr, regs_23) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_88 = mux(eq(UInt<5>("h18"), io_waddr), _regs_io_waddr, regs_24) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_89 = mux(eq(UInt<5>("h19"), io_waddr), _regs_io_waddr, regs_25) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_90 = mux(eq(UInt<5>("h1a"), io_waddr), _regs_io_waddr, regs_26) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_91 = mux(eq(UInt<5>("h1b"), io_waddr), _regs_io_waddr, regs_27) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_92 = mux(eq(UInt<5>("h1c"), io_waddr), _regs_io_waddr, regs_28) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_93 = mux(eq(UInt<5>("h1d"), io_waddr), _regs_io_waddr, regs_29) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_94 = mux(eq(UInt<5>("h1e"), io_waddr), _regs_io_waddr, regs_30) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_95 = mux(eq(UInt<5>("h1f"), io_waddr), _regs_io_waddr, regs_31) @[registerfile.scala 21:21 registerfile.scala 21:21 registerfile.scala 15:19]
    node _GEN_96 = mux(_T_2, _GEN_64, regs_0) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_97 = mux(_T_2, _GEN_65, regs_1) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_98 = mux(_T_2, _GEN_66, regs_2) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_99 = mux(_T_2, _GEN_67, regs_3) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_100 = mux(_T_2, _GEN_68, regs_4) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_101 = mux(_T_2, _GEN_69, regs_5) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_102 = mux(_T_2, _GEN_70, regs_6) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_103 = mux(_T_2, _GEN_71, regs_7) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_104 = mux(_T_2, _GEN_72, regs_8) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_105 = mux(_T_2, _GEN_73, regs_9) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_106 = mux(_T_2, _GEN_74, regs_10) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_107 = mux(_T_2, _GEN_75, regs_11) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_108 = mux(_T_2, _GEN_76, regs_12) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_109 = mux(_T_2, _GEN_77, regs_13) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_110 = mux(_T_2, _GEN_78, regs_14) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_111 = mux(_T_2, _GEN_79, regs_15) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_112 = mux(_T_2, _GEN_80, regs_16) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_113 = mux(_T_2, _GEN_81, regs_17) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_114 = mux(_T_2, _GEN_82, regs_18) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_115 = mux(_T_2, _GEN_83, regs_19) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_116 = mux(_T_2, _GEN_84, regs_20) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_117 = mux(_T_2, _GEN_85, regs_21) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_118 = mux(_T_2, _GEN_86, regs_22) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_119 = mux(_T_2, _GEN_87, regs_23) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_120 = mux(_T_2, _GEN_88, regs_24) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_121 = mux(_T_2, _GEN_89, regs_25) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_122 = mux(_T_2, _GEN_90, regs_26) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_123 = mux(_T_2, _GEN_91, regs_27) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_124 = mux(_T_2, _GEN_92, regs_28) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_125 = mux(_T_2, _GEN_93, regs_29) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_126 = mux(_T_2, _GEN_94, regs_30) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _GEN_127 = mux(_T_2, _GEN_95, regs_31) @[registerfile.scala 21:5 registerfile.scala 15:19]
    node _regs_io_raddr1 = _GEN_31 @[registerfile.scala 17:15]
    node _regs_io_raddr2 = _GEN_63 @[registerfile.scala 18:15]
    io_rdata1 <= _regs_io_raddr1 @[registerfile.scala 17:15]
    io_rdata2 <= _regs_io_raddr2 @[registerfile.scala 18:15]
    regs_0 <= _GEN_96
    regs_1 <= _GEN_97
    regs_2 <= _GEN_98
    regs_3 <= _GEN_99
    regs_4 <= _GEN_100
    regs_5 <= _GEN_101
    regs_6 <= _GEN_102
    regs_7 <= _GEN_103
    regs_8 <= _GEN_104
    regs_9 <= _GEN_105
    regs_10 <= _GEN_106
    regs_11 <= _GEN_107
    regs_12 <= _GEN_108
    regs_13 <= _GEN_109
    regs_14 <= _GEN_110
    regs_15 <= _GEN_111
    regs_16 <= _GEN_112
    regs_17 <= _GEN_113
    regs_18 <= _GEN_114
    regs_19 <= _GEN_115
    regs_20 <= _GEN_116
    regs_21 <= _GEN_117
    regs_22 <= _GEN_118
    regs_23 <= _GEN_119
    regs_24 <= _GEN_120
    regs_25 <= _GEN_121
    regs_26 <= _GEN_122
    regs_27 <= _GEN_123
    regs_28 <= _GEN_124
    regs_29 <= _GEN_125
    regs_30 <= _GEN_126
    regs_31 <= _GEN_127

  module aluops :
    input clock : Clock
    input reset : UInt<1>
    input io_ops : UInt<5>
    input io_rs1Val : SInt<32>
    input io_rs2Val : SInt<32>
    output io_aluOut : SInt<32>
    output io_Branch : UInt<1>

    node _T = eq(UInt<5>("h0"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T = add(io_rs1Val, io_rs2Val) @[aluops.scala 38:30]
    node _io_aluOut_T_1 = tail(_io_aluOut_T, 1) @[aluops.scala 38:30]
    node _io_aluOut_T_2 = asSInt(_io_aluOut_T_1) @[aluops.scala 38:30]
    node _T_1 = eq(UInt<5>("h1"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_3 = asUInt(io_rs1Val) @[aluops.scala 41:31]
    node _io_aluOut_T_4 = bits(io_rs2Val, 4, 0) @[aluops.scala 41:50]
    node _io_aluOut_T_5 = dshl(_io_aluOut_T_3, _io_aluOut_T_4) @[aluops.scala 41:38]
    node _io_aluOut_T_6 = asSInt(_io_aluOut_T_5) @[aluops.scala 41:57]
    node _T_2 = eq(UInt<5>("h2"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_7 = lt(io_rs1Val, io_rs2Val) @[aluops.scala 44:34]
    node _io_aluOut_T_8 = mux(_io_aluOut_T_7, asSInt(UInt<2>("h1")), asSInt(UInt<1>("h0"))) @[aluops.scala 44:23]
    node _T_3 = eq(UInt<5>("h3"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_9 = asUInt(io_rs1Val) @[aluops.scala 47:34]
    node _io_aluOut_T_10 = asUInt(io_rs2Val) @[aluops.scala 47:53]
    node _io_aluOut_T_11 = lt(_io_aluOut_T_9, _io_aluOut_T_10) @[aluops.scala 47:41]
    node _io_aluOut_T_12 = mux(_io_aluOut_T_11, asSInt(UInt<2>("h1")), asSInt(UInt<1>("h0"))) @[aluops.scala 47:23]
    node _T_4 = eq(UInt<5>("h4"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_13 = xor(io_rs1Val, io_rs2Val) @[aluops.scala 50:30]
    node _io_aluOut_T_14 = asSInt(_io_aluOut_T_13) @[aluops.scala 50:30]
    node _T_5 = eq(UInt<5>("h5"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_15 = asUInt(io_rs1Val) @[aluops.scala 53:31]
    node _io_aluOut_T_16 = bits(io_rs2Val, 4, 0) @[aluops.scala 53:50]
    node _io_aluOut_T_17 = dshr(_io_aluOut_T_15, _io_aluOut_T_16) @[aluops.scala 53:38]
    node _io_aluOut_T_18 = asSInt(_io_aluOut_T_17) @[aluops.scala 53:57]
    node _T_6 = eq(UInt<5>("h6"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_19 = or(io_rs1Val, io_rs2Val) @[aluops.scala 56:30]
    node _io_aluOut_T_20 = asSInt(_io_aluOut_T_19) @[aluops.scala 56:30]
    node _T_7 = eq(UInt<5>("h7"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_21 = and(io_rs1Val, io_rs2Val) @[aluops.scala 59:30]
    node _io_aluOut_T_22 = asSInt(_io_aluOut_T_21) @[aluops.scala 59:30]
    node _T_8 = eq(UInt<5>("h8"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_23 = sub(io_rs1Val, io_rs2Val) @[aluops.scala 62:29]
    node _io_aluOut_T_24 = tail(_io_aluOut_T_23, 1) @[aluops.scala 62:29]
    node _io_aluOut_T_25 = asSInt(_io_aluOut_T_24) @[aluops.scala 62:29]
    node _T_9 = eq(UInt<5>("h9"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_26 = bits(io_rs2Val, 4, 0) @[aluops.scala 65:42]
    node _io_aluOut_T_27 = dshr(io_rs1Val, _io_aluOut_T_26) @[aluops.scala 65:30]
    node _T_10 = eq(UInt<5>("ha"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_28 = eq(io_rs1Val, io_rs2Val) @[aluops.scala 68:33]
    node _io_aluOut_T_29 = mux(_io_aluOut_T_28, asSInt(UInt<2>("h1")), asSInt(UInt<1>("h0"))) @[aluops.scala 68:22]
    node _T_11 = eq(UInt<5>("hb"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_30 = neq(io_rs1Val, io_rs2Val) @[aluops.scala 71:33]
    node _io_aluOut_T_31 = mux(_io_aluOut_T_30, asSInt(UInt<2>("h1")), asSInt(UInt<1>("h0"))) @[aluops.scala 71:22]
    node _T_12 = eq(UInt<5>("hc"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_32 = lt(io_rs1Val, io_rs2Val) @[aluops.scala 74:33]
    node _io_aluOut_T_33 = mux(_io_aluOut_T_32, asSInt(UInt<2>("h1")), asSInt(UInt<1>("h0"))) @[aluops.scala 74:22]
    node _T_13 = eq(UInt<5>("hd"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_34 = geq(io_rs1Val, io_rs2Val) @[aluops.scala 77:33]
    node _io_aluOut_T_35 = mux(_io_aluOut_T_34, asSInt(UInt<2>("h1")), asSInt(UInt<1>("h0"))) @[aluops.scala 77:22]
    node _T_14 = eq(UInt<5>("he"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_36 = asUInt(io_rs1Val) @[aluops.scala 80:34]
    node _io_aluOut_T_37 = asUInt(io_rs2Val) @[aluops.scala 80:53]
    node _io_aluOut_T_38 = lt(_io_aluOut_T_36, _io_aluOut_T_37) @[aluops.scala 80:41]
    node _io_aluOut_T_39 = mux(_io_aluOut_T_38, asSInt(UInt<2>("h1")), asSInt(UInt<1>("h0"))) @[aluops.scala 80:23]
    node _T_15 = eq(UInt<5>("hf"), io_ops) @[Conditional.scala 37:30]
    node _io_aluOut_T_40 = asUInt(io_rs1Val) @[aluops.scala 83:34]
    node _io_aluOut_T_41 = asUInt(io_rs2Val) @[aluops.scala 83:54]
    node _io_aluOut_T_42 = geq(_io_aluOut_T_40, _io_aluOut_T_41) @[aluops.scala 83:41]
    node _io_aluOut_T_43 = mux(_io_aluOut_T_42, asSInt(UInt<2>("h1")), asSInt(UInt<1>("h0"))) @[aluops.scala 83:23]
    node _T_16 = eq(UInt<5>("h10"), io_ops) @[Conditional.scala 37:30]
    node _GEN_0 = mux(_T_16, io_rs1Val, asSInt(UInt<1>("h0"))) @[Conditional.scala 39:67 aluops.scala 86:17 aluops.scala 34:13]
    node _GEN_1 = mux(_T_15, _io_aluOut_T_43, _GEN_0) @[Conditional.scala 39:67 aluops.scala 83:17]
    node _GEN_2 = mux(_T_14, _io_aluOut_T_39, _GEN_1) @[Conditional.scala 39:67 aluops.scala 80:17]
    node _GEN_3 = mux(_T_13, _io_aluOut_T_35, _GEN_2) @[Conditional.scala 39:67 aluops.scala 77:16]
    node _GEN_4 = mux(_T_12, _io_aluOut_T_33, _GEN_3) @[Conditional.scala 39:67 aluops.scala 74:16]
    node _GEN_5 = mux(_T_11, _io_aluOut_T_31, _GEN_4) @[Conditional.scala 39:67 aluops.scala 71:16]
    node _GEN_6 = mux(_T_10, _io_aluOut_T_29, _GEN_5) @[Conditional.scala 39:67 aluops.scala 68:16]
    node _GEN_7 = mux(_T_9, _io_aluOut_T_27, _GEN_6) @[Conditional.scala 39:67 aluops.scala 65:16]
    node _GEN_8 = mux(_T_8, _io_aluOut_T_25, _GEN_7) @[Conditional.scala 39:67 aluops.scala 62:16]
    node _GEN_9 = mux(_T_7, _io_aluOut_T_22, _GEN_8) @[Conditional.scala 39:67 aluops.scala 59:17]
    node _GEN_10 = mux(_T_6, _io_aluOut_T_20, _GEN_9) @[Conditional.scala 39:67 aluops.scala 56:17]
    node _GEN_11 = mux(_T_5, _io_aluOut_T_18, _GEN_10) @[Conditional.scala 39:67 aluops.scala 53:17]
    node _GEN_12 = mux(_T_4, _io_aluOut_T_14, _GEN_11) @[Conditional.scala 39:67 aluops.scala 50:17]
    node _GEN_13 = mux(_T_3, _io_aluOut_T_12, _GEN_12) @[Conditional.scala 39:67 aluops.scala 47:17]
    node _GEN_14 = mux(_T_2, _io_aluOut_T_8, _GEN_13) @[Conditional.scala 39:67 aluops.scala 44:17]
    node _GEN_15 = mux(_T_1, _io_aluOut_T_6, _GEN_14) @[Conditional.scala 39:67 aluops.scala 41:17]
    node _GEN_16 = mux(_T, _io_aluOut_T_2, _GEN_15) @[Conditional.scala 40:58 aluops.scala 38:17]
    node _T_17 = eq(io_ops, UInt<5>("ha")) @[aluops.scala 91:11]
    node _T_18 = eq(io_ops, UInt<5>("hb")) @[aluops.scala 92:11]
    node _T_19 = or(_T_17, _T_18) @[aluops.scala 91:27]
    node _T_20 = eq(io_ops, UInt<5>("hc")) @[aluops.scala 93:11]
    node _T_21 = or(_T_19, _T_20) @[aluops.scala 92:27]
    node _T_22 = eq(io_ops, UInt<5>("hd")) @[aluops.scala 94:11]
    node _T_23 = or(_T_21, _T_22) @[aluops.scala 93:27]
    node _T_24 = eq(io_ops, UInt<5>("hf")) @[aluops.scala 95:11]
    node _T_25 = or(_T_23, _T_24) @[aluops.scala 94:27]
    node _T_26 = eq(io_aluOut, asSInt(UInt<2>("h1"))) @[aluops.scala 96:14]
    node _T_27 = and(_T_25, _T_26) @[aluops.scala 95:28]
    node _GEN_17 = mux(_T_27, UInt<1>("h1"), UInt<1>("h0")) @[aluops.scala 97:3 aluops.scala 98:13 aluops.scala 89:13]
    io_aluOut <= asSInt(bits(_GEN_16, 31, 0))
    io_Branch <= _GEN_17

  module alucontrol :
    input clock : Clock
    input reset : UInt<1>
    input io_funct3 : UInt<3>
    input io_funct7 : UInt<1>
    input io_aluop : UInt<3>
    output io_cntrl : UInt<5>

    node _T = eq(UInt<1>("h0"), io_aluop) @[Conditional.scala 37:30]
    node _T_1 = eq(UInt<1>("h1"), io_aluop) @[Conditional.scala 37:30]
    node _T_2 = eq(UInt<3>("h4"), io_aluop) @[Conditional.scala 37:30]
    node _T_3 = eq(UInt<1>("h0"), io_funct3) @[Conditional.scala 37:30]
    node _T_4 = eq(io_funct7, UInt<1>("h1")) @[alucontrol.scala 25:26]
    node _GEN_0 = mux(_T_4, UInt<4>("h8"), UInt<1>("h0")) @[alucontrol.scala 25:35 alucontrol.scala 26:22 alucontrol.scala 28:22]
    node _T_5 = eq(UInt<3>("h7"), io_funct3) @[Conditional.scala 37:30]
    node _T_6 = eq(UInt<3>("h6"), io_funct3) @[Conditional.scala 37:30]
    node _T_7 = eq(UInt<3>("h4"), io_funct3) @[Conditional.scala 37:30]
    node _T_8 = eq(UInt<2>("h2"), io_funct3) @[Conditional.scala 37:30]
    node _T_9 = eq(UInt<1>("h1"), io_funct3) @[Conditional.scala 37:30]
    node _T_10 = eq(UInt<3>("h5"), io_funct3) @[Conditional.scala 37:30]
    node _T_11 = eq(io_funct7, UInt<1>("h1")) @[alucontrol.scala 37:26]
    node _GEN_1 = mux(_T_11, UInt<4>("h9"), UInt<3>("h5")) @[alucontrol.scala 37:35 alucontrol.scala 38:22 alucontrol.scala 40:22]
    node _GEN_2 = mux(_T_10, _GEN_1, UInt<1>("h0")) @[Conditional.scala 39:67 alucontrol.scala 11:10]
    node _GEN_3 = mux(_T_9, UInt<1>("h1"), _GEN_2) @[Conditional.scala 39:67 alucontrol.scala 35:33]
    node _GEN_4 = mux(_T_8, UInt<2>("h2"), _GEN_3) @[Conditional.scala 39:67 alucontrol.scala 34:33]
    node _GEN_5 = mux(_T_7, UInt<3>("h4"), _GEN_4) @[Conditional.scala 39:67 alucontrol.scala 33:33]
    node _GEN_6 = mux(_T_6, UInt<3>("h6"), _GEN_5) @[Conditional.scala 39:67 alucontrol.scala 32:33]
    node _GEN_7 = mux(_T_5, UInt<3>("h7"), _GEN_6) @[Conditional.scala 39:67 alucontrol.scala 31:33]
    node _GEN_8 = mux(_T_3, _GEN_0, _GEN_7) @[Conditional.scala 40:58]
    node _GEN_9 = mux(_T_2, _GEN_8, UInt<1>("h0")) @[Conditional.scala 39:67 alucontrol.scala 11:10]
    node _GEN_10 = mux(_T_1, UInt<4>("h8"), _GEN_9) @[Conditional.scala 39:67 alucontrol.scala 19:16]
    node _GEN_11 = mux(_T, UInt<1>("h0"), _GEN_10) @[Conditional.scala 40:58 alucontrol.scala 16:14]
    io_cntrl <= _GEN_11

  module datamemory :
    input clock : Clock
    input reset : UInt<1>
    input io_wr_en : UInt<1>
    input io_rd_en : UInt<1>
    input io_addr : UInt<5>
    input io_data : SInt<32>
    output io_outdata : SInt<32>

    mem datamemory : @[datamemory.scala 14:21]
      data-type => SInt<32>
      depth => 1024
      read-latency => 0
      write-latency => 1
      reader => io_outdata_MPORT
      writer => MPORT
      read-under-write => undefined
    node _GEN_0 = validif(io_wr_en, io_addr) @[datamemory.scala 15:17]
    node _GEN_1 = validif(io_wr_en, clock) @[datamemory.scala 15:17]
    node _GEN_2 = mux(io_wr_en, UInt<1>("h1"), UInt<1>("h0")) @[datamemory.scala 15:17 datamemory.scala 14:21]
    node _GEN_3 = validif(io_wr_en, UInt<1>("h1")) @[datamemory.scala 15:17]
    node _GEN_4 = validif(io_wr_en, io_data) @[datamemory.scala 15:17]
    node _GEN_5 = validif(io_rd_en, io_addr) @[datamemory.scala 19:17 datamemory.scala 20:33]
    node _GEN_6 = validif(io_rd_en, clock) @[datamemory.scala 19:17 datamemory.scala 20:33]
    node _GEN_7 = mux(io_rd_en, UInt<1>("h1"), UInt<1>("h0")) @[datamemory.scala 19:17 datamemory.scala 20:33 datamemory.scala 14:21]
    node _GEN_8 = mux(io_rd_en, datamemory.io_outdata_MPORT.data, asSInt(UInt<1>("h0"))) @[datamemory.scala 19:17 datamemory.scala 20:15 datamemory.scala 12:12]
    io_outdata <= _GEN_8
    datamemory.io_outdata_MPORT.addr <= _GEN_5
    datamemory.io_outdata_MPORT.en <= _GEN_7
    datamemory.io_outdata_MPORT.clk <= _GEN_6
    datamemory.MPORT.addr <= _GEN_0
    datamemory.MPORT.en <= _GEN_2
    datamemory.MPORT.clk <= _GEN_1
    datamemory.MPORT.data <= _GEN_4
    datamemory.MPORT.mask <= _GEN_3

  module All :
    input clock : Clock
    input reset : UInt<1>
    output io_Reg_Out : SInt<32>

    inst PC of pc @[All.scala 9:18]
    inst Inst_Memory of instrmem @[All.scala 10:27]
    inst Imm_gen of immgen @[All.scala 11:24]
    inst Control of control @[All.scala 12:24]
    inst Register_file of registerfile @[All.scala 13:30]
    inst ALU of aluops @[All.scala 14:19]
    inst ALU_Control of alucontrol @[All.scala 15:27]
    inst Data_memory of datamemory @[All.scala 16:27]
    node _Inst_Memory_io_addr_T = bits(PC.io_pcount, 11, 2) @[All.scala 18:38]
    node _Control_io_opcode_T = bits(Inst_Memory.io_data, 6, 0) @[All.scala 21:43]
    node _Register_file_io_raddr1_T = bits(Inst_Memory.io_data, 19, 15) @[All.scala 25:49]
    node _Register_file_io_raddr2_T = bits(Inst_Memory.io_data, 24, 20) @[All.scala 26:49]
    node _Register_file_io_waddr_T = bits(Inst_Memory.io_data, 11, 7) @[All.scala 27:48]
    node _ALU_Control_io_funct3_T = bits(Inst_Memory.io_data, 14, 12) @[All.scala 30:47]
    node _ALU_Control_io_funct7_T = bits(Inst_Memory.io_data, 30, 30) @[All.scala 31:47]
    node _T = eq(Control.io_extendSel, UInt<1>("h0")) @[All.scala 33:30]
    node _T_1 = eq(Control.io_operandBSel, UInt<1>("h1")) @[All.scala 33:68]
    node _T_2 = and(_T, _T_1) @[All.scala 33:42]
    node _T_3 = eq(Control.io_extendSel, UInt<1>("h1")) @[All.scala 35:35]
    node _T_4 = eq(Control.io_operandBSel, UInt<1>("h1")) @[All.scala 35:73]
    node _T_5 = and(_T_3, _T_4) @[All.scala 35:47]
    node _T_6 = eq(Control.io_extendSel, UInt<2>("h2")) @[All.scala 37:35]
    node _T_7 = eq(Control.io_operandBSel, UInt<1>("h1")) @[All.scala 37:73]
    node _T_8 = and(_T_6, _T_7) @[All.scala 37:47]
    node _GEN_0 = mux(_T_8, Imm_gen.io_imm_s, Register_file.io_rdata2) @[All.scala 38:3 All.scala 38:18 All.scala 39:29]
    node _GEN_1 = mux(_T_5, Imm_gen.io_imm_u, _GEN_0) @[All.scala 36:3 All.scala 36:18]
    node _GEN_2 = mux(_T_2, Imm_gen.io_imm_i, _GEN_1) @[All.scala 34:3 All.scala 34:18]
    node _T_9 = eq(Control.io_nextPCSel, UInt<1>("h1")) @[All.scala 45:30]
    node _T_10 = eq(Control.io_branch, UInt<1>("h0")) @[All.scala 45:63]
    node _T_11 = and(_T_9, _T_10) @[All.scala 45:42]
    node _T_12 = eq(ALU.io_Branch, UInt<1>("h0")) @[All.scala 45:91]
    node _T_13 = and(_T_11, _T_12) @[All.scala 45:74]
    node _T_14 = eq(Control.io_nextPCSel, UInt<1>("h1")) @[All.scala 48:35]
    node _T_15 = eq(Control.io_branch, UInt<1>("h1")) @[All.scala 48:68]
    node _T_16 = and(_T_14, _T_15) @[All.scala 48:47]
    node _T_17 = eq(ALU.io_Branch, UInt<1>("h0")) @[All.scala 48:96]
    node _T_18 = and(_T_16, _T_17) @[All.scala 48:79]
    node _T_19 = eq(Control.io_nextPCSel, UInt<1>("h1")) @[All.scala 50:35]
    node _T_20 = eq(Control.io_branch, UInt<1>("h0")) @[All.scala 50:68]
    node _T_21 = and(_T_19, _T_20) @[All.scala 50:47]
    node _T_22 = eq(ALU.io_Branch, UInt<1>("h1")) @[All.scala 50:96]
    node _T_23 = and(_T_21, _T_22) @[All.scala 50:79]
    node _T_24 = eq(Control.io_nextPCSel, UInt<1>("h1")) @[All.scala 52:35]
    node _T_25 = eq(Control.io_branch, UInt<1>("h1")) @[All.scala 52:68]
    node _T_26 = and(_T_24, _T_25) @[All.scala 52:47]
    node _T_27 = eq(ALU.io_Branch, UInt<1>("h1")) @[All.scala 52:96]
    node _T_28 = and(_T_26, _T_27) @[All.scala 52:79]
    node _PC_io_current_T = asUInt(Imm_gen.io_imm_sb) @[All.scala 53:39]
    node _T_29 = eq(Control.io_nextPCSel, UInt<1>("h0")) @[All.scala 54:35]
    node _T_30 = eq(Control.io_nextPCSel, UInt<2>("h2")) @[All.scala 56:35]
    node _PC_io_current_T_1 = asUInt(Imm_gen.io_imm_uj) @[All.scala 57:39]
    node _GEN_3 = validif(_T_30, _PC_io_current_T_1) @[All.scala 57:3 All.scala 57:18]
    node _GEN_4 = mux(_T_29, PC.io_pcnew, _GEN_3) @[All.scala 55:3 All.scala 55:18]
    node _GEN_5 = mux(_T_28, _PC_io_current_T, _GEN_4) @[All.scala 53:3 All.scala 53:18]
    node _GEN_6 = mux(_T_23, PC.io_pcnew, _GEN_5) @[All.scala 51:3 All.scala 51:18]
    node _GEN_7 = mux(_T_18, PC.io_pcnew, _GEN_6) @[All.scala 49:3 All.scala 49:18]
    node _GEN_8 = mux(_T_13, PC.io_pcnew, _GEN_7) @[All.scala 46:3 All.scala 46:18]
    node _Data_memory_io_addr_T = bits(ALU.io_aluOut, 9, 2) @[All.scala 61:40]
    node _T_31 = eq(Control.io_memToReg, UInt<1>("h1")) @[All.scala 66:29]
    node _GEN_9 = mux(_T_31, Data_memory.io_outdata, ALU.io_aluOut) @[All.scala 67:3 All.scala 67:27 All.scala 68:38]
    node _T_32 = eq(Control.io_operandASel, UInt<1>("h0")) @[All.scala 70:32]
    node _T_33 = eq(Control.io_operandASel, UInt<2>("h3")) @[All.scala 70:70]
    node _T_34 = or(_T_32, _T_33) @[All.scala 70:44]
    node _T_35 = eq(Control.io_operandASel, UInt<2>("h2")) @[All.scala 71:37]
    node _ALU_io_rs1Val_T = asSInt(PC.io_pcnew) @[All.scala 71:79]
    node _GEN_10 = validif(_T_35, _ALU_io_rs1Val_T) @[All.scala 71:49 All.scala 71:64]
    node _GEN_11 = mux(_T_34, Register_file.io_rdata1, _GEN_10) @[All.scala 70:82 All.scala 70:97]
    io_Reg_Out <= Register_file.io_wdata @[All.scala 43:14]
    PC.clock <= clock
    PC.reset <= reset
    PC.io_current <= _GEN_8
    Inst_Memory.clock <= clock
    Inst_Memory.reset <= reset
    Inst_Memory.io_addr <= _Inst_Memory_io_addr_T @[All.scala 18:23]
    Imm_gen.clock <= clock
    Imm_gen.reset <= reset
    Imm_gen.io_inst <= Inst_Memory.io_data @[All.scala 22:19]
    Control.clock <= clock
    Control.reset <= reset
    Control.io_opcode <= _Control_io_opcode_T @[All.scala 21:21]
    Register_file.clock <= clock
    Register_file.reset <= reset
    Register_file.io_raddr1 <= _Register_file_io_raddr1_T @[All.scala 25:27]
    Register_file.io_raddr2 <= _Register_file_io_raddr2_T @[All.scala 26:27]
    Register_file.io_waddr <= _Register_file_io_waddr_T @[All.scala 27:26]
    Register_file.io_wdata <= _GEN_9
    Register_file.io_wen <= Control.io_regWrite @[All.scala 24:24]
    ALU.clock <= clock
    ALU.reset <= reset
    ALU.io_ops <= ALU_Control.io_cntrl @[All.scala 41:14]
    ALU.io_rs1Val <= _GEN_11
    ALU.io_rs2Val <= _GEN_2
    ALU_Control.clock <= clock
    ALU_Control.reset <= reset
    ALU_Control.io_funct3 <= _ALU_Control_io_funct3_T @[All.scala 30:25]
    ALU_Control.io_funct7 <= _ALU_Control_io_funct7_T @[All.scala 31:25]
    ALU_Control.io_aluop <= Control.io_aluOp @[All.scala 29:24]
    Data_memory.clock <= clock
    Data_memory.reset <= reset
    Data_memory.io_wr_en <= Control.io_memWrite @[All.scala 63:24]
    Data_memory.io_rd_en <= Control.io_memRead @[All.scala 64:24]
    Data_memory.io_addr <= bits(_Data_memory_io_addr_T, 4, 0) @[All.scala 61:23]
    Data_memory.io_data <= Register_file.io_rdata2 @[All.scala 62:23]
