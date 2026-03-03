import chisel3._

class datamemory extends Module {
    val io = IO(new Bundle {
    val wr_en = Input (Bool())
    val rd_en = Input (Bool())
    val addr = Input(UInt(5.W))
    val data = Input(SInt(32.W))
    val outdata = Output(SInt(32.W))
})

io.outdata := 0.S

val datamemory = Mem(1024, SInt(32.W))
when(io.wr_en ) {
  datamemory.write(io.addr, io.data)
}

when(io.rd_en ) {
    io.outdata:= datamemory.read(io.addr)
}}
