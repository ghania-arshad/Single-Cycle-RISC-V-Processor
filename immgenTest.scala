import chisel3._ 
import chiseltest._ 
import org.scalatest.freespec.AnyFreeSpec

//import chiseltest.experimental.TestOptionBuilder._ 
import chiseltest.simulator.VerilatorBackendAnnotation

class immgenTest extends AnyFreeSpec with ChiselScalatestTester{
    "it should generate immediate" in {
        test(new immgen).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
        // val inst= "b111111111111_00001_000_00010_0010011".U(32.W)

        dut.io.inst.poke("h02102c23".U)
        dut.io.imm_s.expect(56.S)
        
        dut.clock.step(20)
        }
    }
}