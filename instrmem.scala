import chisel3._
import chisel3.util.experimental.loadMemoryFromFile
class instrmem extends Module {
    val io = IO(new Bundle {
    val addr = Input(UInt(10.W))
    val data = Output(UInt(32.W))
})

val instrmem = Mem(2, UInt(32.W))

io.data := instrmem(io.addr)
loadMemoryFromFile(instrmem,"/home/labit/program.hex")
}