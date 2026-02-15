import chisel3._
import chiseltest._
import org.scalatest.freespec.AnyFreeSpec
import chiseltest.simulator.VerilatorBackendAnnotation

class alucontrolTest extends AnyFreeSpec with ChiselScalatestTester {

  "alucontrol should perform cntrl correctly" in {
    test(new alucontrol).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
      dut.io.aluop.poke("b000".U)
      dut.io.funct3.poke(0.U)
      dut.io.funct7.poke(0.U)
      dut.io.cntrl.expect("b00000".U)

      dut.io.aluop.poke("b001".U)
      dut.io.cntrl.expect("b01000".U)

      dut.io.aluop.poke("b100".U)
      dut.io.funct3.poke("b101".U)
      dut.io.funct7.poke(0.U)
      dut.io.cntrl.expect("b00101".U)


    }}}