import chisel3._
import chisel3.util._

object ALUOps {
  val ADD = "b00000".U(5.W)
  val SLL = "b00001".U(5.W)
  val SLT = "b00010".U(5.W)
  val SLTU1 = "b00011".U(5.W) 
  val XOR = "b00100".U(5.W)
  val SRL = "b00101".U(5.W)
  val OR = "b00110".U(5.W)
  val AND = "b00111".U(5.W)
  val SUB = "b01000".U(5.W)
  val SRA = "b01001".U(5.W)
  val BEQ = "b01010".U(5.W)
  val BNE = "b01011".U(5.W)
  val BLT = "b01100".U(5.W)
  val BGE = "b01101".U(5.W)
  val SLTU2 = "b01110".U(5.W)
  val BGEU = "b01111".U(5.W)
  val JAL = "b10000".U(5.W)
 
}

class aluops extends Module {
  val io = IO(new Bundle {
    val ops    = Input(UInt(5.W))
    val rs1Val = Input(SInt(32.W))
    val rs2Val = Input(SInt(32.W))
    val aluOut = Output(SInt(32.W))
    val Branch = Output(UInt(1.W))
  })

  io.aluOut := 0.S  

  switch(io.ops) {
    is(ALUOps.ADD) {
      io.aluOut := io.rs1Val + io.rs2Val
    }
    is(ALUOps.SLL) {
      io.aluOut := (io.rs1Val.asUInt << io.rs2Val(4,0)).asSInt
    }
    is(ALUOps.SLT) {
      io.aluOut := Mux(io.rs1Val < io.rs2Val, 1.S, 0.S)
    }
    is(ALUOps.SLTU1) {
      io.aluOut := Mux(io.rs1Val.asUInt < io.rs2Val.asUInt, 1.S, 0.S)
    }
    is(ALUOps.XOR) {
      io.aluOut := io.rs1Val ^ io.rs2Val
    }
    is(ALUOps.SRL) {
      io.aluOut := (io.rs1Val.asUInt >> io.rs2Val(4,0)).asSInt
    }
    is(ALUOps.OR) {
      io.aluOut := io.rs1Val | io.rs2Val
    }
    is(ALUOps.AND) {
      io.aluOut := io.rs1Val & io.rs2Val
    }
    is(ALUOps.SUB) {
     io.aluOut := io.rs1Val - io.rs2Val
    }
    is(ALUOps.SRA) {
     io.aluOut := (io.rs1Val >> io.rs2Val(4,0))
    }
    is(ALUOps.BEQ) {
     io.aluOut := Mux(io.rs1Val === io.rs2Val, 1.S, 0.S)
    }
    is(ALUOps.BNE) {
     io.aluOut := Mux(io.rs1Val =/= io.rs2Val, 1.S, 0.S)
    }
    is(ALUOps.BLT) {
     io.aluOut := Mux(io.rs1Val < io.rs2Val, 1.S, 0.S)
    }
    is(ALUOps.BGE) {
     io.aluOut := Mux(io.rs1Val >= io.rs2Val, 1.S, 0.S)
    }
    is(ALUOps.SLTU2) {
      io.aluOut := Mux(io.rs1Val.asUInt < io.rs2Val.asUInt, 1.S, 0.S)
    }
    is(ALUOps.BGEU) {
      io.aluOut := Mux(io.rs1Val.asUInt >= io.rs2Val.asUInt, 1.S, 0.S)
    }
    is(ALUOps.JAL) {
      io.aluOut := io.rs1Val
    }
  }
  io.Branch := 0.U
when (
  (io.ops === ALUOps.BEQ  ||
   io.ops === ALUOps.BNE  ||
   io.ops === ALUOps.BLT  ||
   io.ops === ALUOps.BGE  ||
   io.ops === ALUOps.BGEU) &&
   io.aluOut === 1.S
) {
  io.Branch := 1.U
}

}
