import chisel3._
import chisel3.util._

class All extends Module {
  val io = IO (new Bundle {
	val Reg_Out = Output(SInt(32.W))
  })

  val PC = Module(new(pc))
  val Inst_Memory = Module(new(instrmem))
  val Imm_gen = Module (new(immgen))
  val Control = Module (new(control))
  val Register_file = Module (new(registerfile))
  val ALU = Module(new(aluops))
  val ALU_Control = Module(new(alucontrol))
  val Data_memory = Module(new(datamemory))

  Inst_Memory.io.addr := PC.io.pcount(11,2)
  PC.io.current := PC.io.pcnew

  Control.io.opcode := Inst_Memory.io.data(6,0)
  Imm_gen.io.inst := Inst_Memory.io.data
  //Imm_gen.io.pc := PC.io.pcount
  Register_file.io.wen := Control.io.regWrite
  Register_file.io.raddr1 := Inst_Memory.io.data(19,15)
  Register_file.io.raddr2 := Inst_Memory.io.data(24,20)
  Register_file.io.waddr := Inst_Memory.io.data(11,7)

  ALU_Control.io.aluop := Control.io.aluOp
  ALU_Control.io.funct3 := Inst_Memory.io.data(14,12)
  ALU_Control.io.funct7 := Inst_Memory.io.data(30)

  when (Control.io.extendSel === "b00".U && Control.io.operandBSel === "b1".U)
  {ALU.io.rs2Val := Imm_gen.io.imm_i}
  .elsewhen (Control.io.extendSel === "b01".U && Control.io.operandBSel === "b1".U)
  {ALU.io.rs2Val := Imm_gen.io.imm_u}
  .elsewhen (Control.io.extendSel === "b10".U && Control.io.operandBSel === "b1".U)
  {ALU.io.rs2Val := Imm_gen.io.imm_s}
  .otherwise {ALU.io.rs2Val := Register_file.io.rdata2}
  
  ALU.io.ops := ALU_Control.io.cntrl
  //Register_file.io.wdata := ALU.io.cntrl
  io.Reg_Out := Register_file.io.wdata

  when (Control.io.nextPCSel === "b01".U && Control.io.branch === "b0".U && ALU.io.Branch === 0.U)
  {PC.io.current := PC.io.pcnew} 

  .elsewhen (Control.io.nextPCSel === "b01".U && Control.io.branch === "b1".U && ALU.io.Branch === 0.U)
  {PC.io.current := PC.io.pcnew}
  .elsewhen (Control.io.nextPCSel === "b01".U && Control.io.branch === "b0".U && ALU.io.Branch === 1.U)
  {PC.io.current := PC.io.pcnew}
  .elsewhen (Control.io.nextPCSel === "b01".U && Control.io.branch === "b1".U && ALU.io.Branch === 1.U)
  {PC.io.current := Imm_gen.io.imm_sb.asUInt}
  .elsewhen (Control.io.nextPCSel === "b00".U)
  {PC.io.current := PC.io.pcnew}
  .elsewhen (Control.io.nextPCSel === "b10".U)
  {PC.io.current := Imm_gen.io.imm_uj.asUInt}
  //.elsewhen (Control.io.nextPCSel === "b11".U) {PC.io.count := Jalr.io.out.asUInt}
  .otherwise {PC.io.current := DontCare}

  Data_memory.io.addr := (ALU.io.aluOut(9,2)).asUInt
  Data_memory.io.data := Register_file.io.rdata2
  Data_memory.io.wr_en := Control.io.memWrite
  Data_memory.io.rd_en := Control.io.memRead

  when (Control.io.memToReg === 1.U)
  {Register_file.io.wdata := Data_memory.io.outdata}
  .otherwise {Register_file.io.wdata := ALU.io.aluOut}

  when (Control.io.operandASel === "b00".U || Control.io.operandASel === "b11".U){ALU.io.rs1Val := Register_file.io.rdata1}
  .elsewhen (Control.io.operandASel === "b10".U){ALU.io.rs1Val := PC.io.pcnew.asSInt}
  .otherwise {ALU.io.rs1Val := DontCare}
  }







  