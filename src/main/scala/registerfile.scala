import chisel3._

class registerfile extends Module {
     val io = IO(new Bundle {
        val raddr1 = Input(UInt(5.W))
        val raddr2 = Input(UInt(5.W))
        val waddr = Input(UInt(5.W))
        val wdata = Input(SInt(32.W))
        val rdata1 = Output(SInt(32.W))
        val rdata2 = Output(SInt(32.W))
        val wen = Input(Bool())

    })

     val regs =Reg(Vec(32, SInt(32.W)))

    io.rdata1 := regs(io.raddr1)
    io.rdata2 := regs(io.raddr2)

    when (io.wen===1.U && (io.waddr =/= 0.U))
    {regs(io.waddr) := io.wdata}
}