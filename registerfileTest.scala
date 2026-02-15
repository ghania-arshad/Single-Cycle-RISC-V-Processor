import chisel3._ 
import chiseltest._ 
import org.scalatest.freespec.AnyFreeSpec

//import chiseltest.experimental.TestOptionBuilder._ 
import chiseltest.simulator.VerilatorBackendAnnotation

class registerfileTest extends AnyFreeSpec with ChiselScalatestTester{
    "it should register" in {
        test(new registerfile()).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
        dut.io.wen.poke(true.B)
        dut.io.waddr.poke(2.U)
        dut.io.wdata.poke(11.S)
        dut.clock.step(1)
        dut.io.wen.poke(false.B)
        dut.io.raddr1.poke(2.U)
        dut.clock.step(20)
        }


    }

}