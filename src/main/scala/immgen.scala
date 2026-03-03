import chisel3._
import chisel3.util._

class immgen extends Module {
  val io = IO(new Bundle {
    val inst = Input(UInt(32.W))
    val imm_i = Output(SInt(32.W))
    val imm_u = Output(SInt(32.W))
    val imm_s = Output(SInt(32.W))
    val imm_sb = Output(SInt(32.W))
    val imm_uj = Output(SInt(32.W))

  })

  val immI=io.inst(31,20)
  val sign=immI(11)
  io.imm_i:= Cat(Fill(20,sign),immI).asSInt

  val immU=io.inst(31,12) 
  io.imm_u:= Cat(immU,0.U(12.W)).asSInt

  val immS=io.inst(31,25)
  val immS2=io.inst(11,7)
  io.imm_s:= Cat(Fill(20, io.inst(31)),immS,immS2).asSInt

   val immSB=io.inst(31)
   val immSB2=io.inst(7)
   val immSB3=io.inst(30,25)
   val immSB4=io.inst(11,8)
   io.imm_sb:= Cat(immSB,immSB2,immSB3,immSB4,0.U(1.W)).asSInt

   val immUJ=io.inst(30,21)
   val immUJ2=io.inst(20)
   val immUJ3=io.inst(19,12)
   val immUJ4=io.inst(31)
   io.imm_uj:= Cat(immUJ,immUJ2,immUJ3,immUJ4,0.U(1.W)).asSInt
}

   