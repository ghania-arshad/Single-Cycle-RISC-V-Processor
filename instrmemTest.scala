import chisel3._
import chiseltest._
import org.scalatest.freespec.AnyFreeSpec
import chiseltest.simulator.VerilatorBackendAnnotation
import chiseltest.simulator.WriteVcdAnnotation

class InstrMemTest extends AnyFreeSpec with ChiselScalatestTester {
  "Instruction memory should load" in {
    test(new instrmem)
    //   .withAnnotations(Seq(
        // VerilatorBackendAnnotation,WriteVcdAnnotation)) 
        { dut =>

      
        dut.io.addr.poke(0.U)
        dut.clock.step(5)
      }
      }
  }

