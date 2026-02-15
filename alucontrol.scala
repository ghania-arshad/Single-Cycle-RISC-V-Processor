import chisel3._
import chisel3.util._

class alucontrol extends Module {
  val io = IO(new Bundle {
    val funct3 = Input(UInt(3.W))
    val funct7 = Input(UInt(1.W))
    val aluop = Input(UInt(3.W))
    val cntrl = Output(UInt(5.W))
})
io.cntrl := "b00000".U

  switch(io.aluop){
  is ("b000".U)
  {
    io.cntrl := "b00000".U
    }
  is("b001".U) {
      io.cntrl := "b01000".U 
    }
  is("b100".U) {
      switch(io.funct3) {

        is("b000".U) { 
          when(io.funct7 === 1.U) {
            io.cntrl := "b01000".U 
          }.otherwise {
            io.cntrl := "b00000".U 
          }
        }
        is("b111".U) { io.cntrl := "b00111".U } // AND
        is("b110".U) { io.cntrl := "b00110".U } // OR
        is("b100".U) { io.cntrl := "b00100".U } // XOR
        is("b010".U) { io.cntrl := "b00010".U } // SLT
        is("b001".U) { io.cntrl := "b00001".U } // SLL
        is("b101".U) { 
          when(io.funct7 === 1.U) {
            io.cntrl := "b01001".U // SRA
          }.otherwise {
            io.cntrl := "b00101".U // SRL
          }
        }
      }
  }
}
}
