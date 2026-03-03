import chisel3._

class pc extends Module {
   val io = IO(new Bundle {
    val current = Input(UInt(32.W))
    val pcount = Output(UInt(32.W))
    val pcnew = Output(UInt(32.W))
   

})
val reg = RegInit(0.U(32.W))
reg := io.current
io.pcnew := reg + 4.U
io.pcount := reg

}
	