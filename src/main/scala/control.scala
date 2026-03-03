import chisel3._
import chisel3.util._

object Opcodes {
  val R_TYPE  = "b0110011".U(7.W)
  val LOAD    = "b0000011".U(7.W)
  val STORE   = "b0100011".U(7.W)
  val BRANCH  = "b1100011".U(7.W)
  val I_TYPE  = "b0010011".U(7.W)
  val JAL     = "b1101111".U(7.W)
  val JALR    = "b1100111".U(7.W)
  val LUI     = "b0110111".U(7.W)
}

class control extends Module {
  val io = IO(new Bundle {
    val opcode      = Input(UInt(7.W))
    val memWrite    = Output(Bool())
    val memRead     = Output(Bool())
    val branch      = Output(Bool())
    val regWrite    = Output(Bool())
    val memToReg    = Output(Bool())
    val aluOp       = Output(UInt(3.W))
    val operandASel = Output(UInt(2.W))
    val operandBSel = Output(UInt(1.W))
    val extendSel   = Output(UInt(2.W))
    val nextPCSel   = Output(UInt(2.W))
  })

    io.memWrite := false.B
    io.memRead := false.B
    io.branch := false.B
    io.regWrite := false.B
    io.memToReg := false.B
    io.aluOp := 0.U
    io.operandASel := 0.U
    io.operandBSel := false.B
    io.extendSel := 0.U
    io.nextPCSel := 0.U

    val instrType = Wire(UInt(4.W))

    instrType := 0.U  

    switch(io.opcode) {
    is(Opcodes.R_TYPE)  { instrType := 0.U }
    is(Opcodes.LOAD)    { instrType := 1.U }
    is(Opcodes.STORE)   { instrType := 2.U }
    is(Opcodes.BRANCH)  { instrType := 3.U }
    is(Opcodes.I_TYPE)  { instrType := 4.U }
    is(Opcodes.JAL)     { instrType := 5.U }
    is(Opcodes.JALR)    { instrType := 6.U }
    is(Opcodes.LUI)     { instrType := 7.U }
}

    switch(instrType) {
    is(0.U) { // R-type
    io.regWrite := true.B
    io.aluOp := "b000".U  // example ALU op code for R-type
    io.operandASel := "b00".U
    io.operandBSel := false.B
    io.memToReg := false.B
    }
    is(1.U) { // Load
    io.regWrite := true.B
    io.memRead := true.B
    io.memToReg := true.B
    io.operandBSel := true.B            
    io.aluOp := "b001".U             
    }
    is(2.U) { // Store
    io.memWrite := true.B
    io.operandBSel := true.B   
    io.extendSel := "b01".U   
    io.aluOp := "b010".U      // ALU add operation
    }
    is(3.U) { // Branch
    io.branch := true.B  
    io.nextPCSel := "b00".U     
    io.aluOp := "b011".U       
    }
    is(4.U) { // I-type
    io.regWrite := true.B
    io.operandBSel := true.B  
    io.aluOp := "b100".U     
    }
    is(6.U) { // JALR
    io.regWrite := true.B             // write return address (PC+4) to rd           
    io.operandASel := "b01".U          
    io.nextPCSel := "b10".U           // select PC = PC + imm (jump target)
    io.aluOp := "b101".U             // example ALU op for jump (can be zero if unused)
    }
    is(5.U) { // JAL
    io.regWrite := true.B            
    io.operandASel := "b11".U         
    io.nextPCSel := "b01".U          
    io.aluOp := "b101".U            
    }
    is(7.U) { // LUI
    io.regWrite := true.B
    io.operandASel := "b00".U           
    io.operandBSel := true.B            
    io.extendSel := "b00".U            
    io.aluOp := "b111".U               
    }}
   

}


// import chisel3.stage.ChiselStage

// object EmitVerilog {
//   // generate verilog
//   def main(args: Array[String]): Unit = {
//       new ChiselStage().emitVerilog(
//         new NOT(),
//         if (args.contains("--target-dir")) args.slice(
//           args.indexOf("--target-dir"),
//           args.indexOf("--target-dir") + 2
//         ) else Array()
//       )
//   }
// }