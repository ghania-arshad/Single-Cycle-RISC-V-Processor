import chisel3._ 
import chiseltest._ 
import org.scalatest.freespec.AnyFreeSpec

//import chiseltest.experimental.TestOptionBuilder._ 
import chiseltest.simulator.VerilatorBackendAnnotation

class datamemoryTest extends AnyFreeSpec with ChiselScalatestTester{
    "it should store" in {
        test(new datamemory()).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
        dut.io.wr_en.poke(true.B)

        dut.io.rd_en.poke(true.B)

        dut.io.data.poke(121.S)

        dut.clock.step(1)
       
        



    }
}}