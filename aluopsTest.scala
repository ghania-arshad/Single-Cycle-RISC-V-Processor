import chisel3._
import chiseltest._
import org.scalatest.freespec.AnyFreeSpec
import chiseltest.simulator.VerilatorBackendAnnotation

class aluopsTest extends AnyFreeSpec with ChiselScalatestTester {

  "ALU should perform ADD correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
      // add x2, 20, 10
        dut.io.ops.poke(ALUOps.ADD)
        dut.io.rs1Val.poke(10.S)
        dut.io.rs2Val.poke(20.S)
        dut.clock.step(1)
        dut.io.aluOut.expect(30.S)
    }
  }

  "ALU should perform SUB correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
      // sub x2, 20, 10
        dut.io.ops.poke(ALUOps.SUB)
        dut.io.rs1Val.poke(30.S)
        dut.io.rs2Val.poke(20.S)
        dut.clock.step(1)
        dut.io.aluOut.expect(10.S)
    }
  }
    "ALU should perform SLL correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
      // SLL shift 3 (binary 0000_0011) by 2 positions -> expected 12 (binary 0000_1100)
      dut.io.ops.poke(ALUOps.SLL)

      dut.io.rs1Val.poke(3.S)
      dut.io.rs2Val.poke(2.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(12.S)
    }
}

  "ALU should perform SLT correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
      // SLT Test: 5 < 10, so output should be 1
      dut.io.ops.poke(ALUOps.SLT)
      dut.io.rs1Val.poke(5.S)
      dut.io.rs2Val.poke(10.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(1.S)
    }
  }
    "ALU should perform SLTU1 correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
      // SLTU1 Example: 5 < 10 unsigned -> output 1
      dut.io.ops.poke(ALUOps.SLTU1)
      dut.io.rs1Val.poke(5.S)
      dut.io.rs2Val.poke(10.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(1.S)
    }
}
    "ALU should perform SLTU2 correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
      // SLTU2 Example: 10 < 5 unsigned -> output 0
      dut.io.ops.poke(ALUOps.SLTU2)
      dut.io.rs1Val.poke(10.S)
      dut.io.rs2Val.poke(5.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(0.S)
    }
}
  "ALU should perform XOR correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
        // XOR Example: 0b1010 XOR 0b1100 = 0b0110 (10 ^ 12 = 6)
      dut.io.ops.poke(ALUOps.XOR)
      dut.io.rs1Val.poke(10.S)
      dut.io.rs2Val.poke(12.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(6.S)
    }
  }
    "ALU should perform SRL correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
        // SRL Example: 16 (0001 0000) >> 2 = 4 (0000 0100) (logical shift right)
      dut.io.ops.poke(ALUOps.SRL)
      dut.io.rs1Val.poke(16.S)
      dut.io.rs2Val.poke(2.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(4.S)
    }
    }
      "ALU should perform OR correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
    // OR Example: 0b1010 OR 0b1100 = 0b1110 (10 | 12 = 14)
      dut.io.ops.poke(ALUOps.OR)
      dut.io.rs1Val.poke(10.S)
      dut.io.rs2Val.poke(12.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(14.S)
    }
      }
        "ALU should perform AND correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
     // Example: 0b1010 AND 0b1100 = 0b1000 (10 & 12 = 8)
      dut.io.ops.poke(ALUOps.AND)
      dut.io.rs1Val.poke(10.S)
      dut.io.rs2Val.poke(12.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(8.S)
}}
  "ALU should perform SRA correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
      dut.io.ops.poke(ALUOps.SRA)

      // Example: -16 >> 2 (arithmetic shift right)
      // Binary of -16 (32-bit) is: 1111...11110000
      // After shifting right by 2, sign bit stays: 1111...11111100 = -4
      dut.io.rs1Val.poke((-16).S)
      dut.io.rs2Val.poke(2.S)
      dut.clock.step(1)
      dut.io.aluOut.expect((-4).S)
    }
}
  "ALU should perform BEQ correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
          // rs1Val == rs2Val -> output 1
      dut.io.ops.poke(ALUOps.BEQ)
      dut.io.rs1Val.poke(42.S)
      dut.io.rs2Val.poke(42.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(1.S)
}
  }
    "ALU should perform BNE correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>

      // rs1Val != rs2Val -> output 1
      dut.io.ops.poke(ALUOps.BNE)
      dut.io.rs1Val.poke(15.S)
      dut.io.rs2Val.poke(20.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(1.S)
    }
    }
      "ALU should perform BLT correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>

      // rs1Val < rs2Val -> output 1
      dut.io.ops.poke(ALUOps.BLT)
      dut.io.rs1Val.poke(10.S)
      dut.io.rs2Val.poke(20.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(1.S)
}}
  "ALU should perform BGE correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
     // rs1Val >= rs2Val -> output 1
      dut.io.ops.poke(ALUOps.BGE)
      dut.io.rs1Val.poke(30.S)
      dut.io.rs2Val.poke(20.S)
      dut.clock.step(1)
      dut.io.aluOut.expect(1.S)
    }}
      "ALU should perform BGEU correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
     // rs1Val >= rs2Val (unsigned) -> output 1
      dut.io.ops.poke(ALUOps.BGEU)
      dut.io.rs1Val.poke(20.S)   // 20 unsigned = 20
      dut.io.rs2Val.poke(10.S)   // 10 unsigned = 10
      dut.clock.step(1)
      dut.io.aluOut.expect(1.S)
}}
  "ALU should perform JAL correctly" in {
    test(new aluops).withAnnotations(Seq(VerilatorBackendAnnotation)) { dut =>
    // JAL typically outputs rs1Val 
      dut.io.ops.poke(ALUOps.JAL)
      dut.io.rs1Val.poke(1234.S)
      dut.io.rs2Val.poke(0.S)  

      dut.clock.step(1)
      dut.io.aluOut.expect(1234.S)
}}
}
    
