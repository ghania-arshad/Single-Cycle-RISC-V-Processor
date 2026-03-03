import chisel3._
import chisel3.tester._
import org.scalatest.FreeSpec
import chisel3.experimental.BundleLiterals._

class AllTest extends FreeSpec with ChiselScalatestTester {

  "It should test core" in {
    test(new All()) { dut =>
      // dut.io.a.poke(true.B)
      // dut.io.b.poke(false.B)
      // dut.io.y.expect(false.B)
      dut.clock.step(500)
    }
  }
}
