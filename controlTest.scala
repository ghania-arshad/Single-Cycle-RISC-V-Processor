import chisel3._
import chiseltest._
import org.scalatest.freespec.AnyFreeSpec
import chiseltest.simulator.VerilatorBackendAnnotation

class controlTest extends AnyFreeSpec with ChiselScalatestTester {

      "Control signals for R_TYPE" in {
        test(new control) { dut =>
        dut.io.opcode.poke("b0110011".U)  // R_TYPE opcode
        dut.clock.step(1)
        dut.io.regWrite.expect(true.B)
        dut.io.memRead.expect(false.B)
        dut.io.memWrite.expect(false.B)
        dut.io.branch.expect(false.B)
        dut.io.aluOp.expect("b000".U)
        dut.io.operandBSel.expect(false.B)
        dut.io.memToReg.expect(false.B)
        }}
        "Control signals for LOAD" in {
        test(new control) { dut =>
        dut.io.opcode.poke("b0000011".U)  // LOAD opcode 
        dut.clock.step(1)
        dut.io.memRead.expect(true.B)
        dut.io.operandBSel.expect(true.B)
        dut.io.regWrite.expect(true.B)
        dut.io.memToReg.expect(true.B)
        dut.io.extendSel.expect("b000".U)
        dut.io.nextPCSel.expect("b000".U) 
        dut.io.aluOp.expect("b001".U)
        }}
        "Control signals for STORE" in {
        test(new control) { dut =>
        dut.io.opcode.poke("b0100011".U)  // STORE opcode
        dut.clock.step(1)
        dut.io.memWrite.expect(true.B)
        dut.io.operandBSel.expect(true.B)
        dut.io.extendSel.expect("b01".U) // S-type immediate extension
        dut.io.aluOp.expect("b010".U)    // example alu op code for store, adjust if needed
        }}
        "Control signals for BRANCH" in {
        test(new control) { dut =>
        dut.io.opcode.poke("b1100011".U)  // BRANCH opcode
        dut.clock.step(1)
        dut.io.branch.expect(true.B)
        dut.io.memWrite.expect(false.B)
        dut.io.memRead.expect(false.B)
        dut.io.regWrite.expect(false.B)
        dut.io.memToReg.expect(false.B)
        dut.io.nextPCSel.expect("b00".U)  
        dut.io.aluOp.expect("b011".U)     
        dut.io.operandBSel.expect(false.B)
        }}
        "Control signals for I-TYPE" in {
        test(new control) { dut =>
        dut.io.opcode.poke("b0010011".U)  // I-TYPE opcode
        dut.clock.step(1)
        dut.io.branch.expect(false.B)
        dut.io.memWrite.expect(false.B)
        dut.io.memRead.expect(false.B)
        dut.io.regWrite.expect(true.B)
        dut.io.memToReg.expect(false.B)
        dut.io.extendSel.expect("b000".U)   
        dut.io.aluOp.expect("b100".U)      
        dut.io.operandBSel.expect(true.B)   
        }}
        "Control signals for JAL" in {
        test(new control) { dut =>
        dut.io.opcode.poke("b1101111".U)  // JAL opcode
        dut.clock.step(1)
        dut.io.branch.expect(false.B)
        dut.io.memWrite.expect(false.B)
        dut.io.memRead.expect(false.B)
        dut.io.regWrite.expect(true.B)
        dut.io.memToReg.expect(false.B)
        dut.io.extendSel.expect("b000".U)  
        dut.io.nextPCSel.expect("b01".U)    
        dut.io.aluOp.expect("b101".U)      
        dut.io.operandASel.expect("b11".U)  
        }}
        "Control signals for JALR" in {
        test(new control) { dut =>
        dut.io.opcode.poke("b1100111".U)  // JALR opcode
        dut.clock.step(1)
        dut.io.branch.expect(false.B)
        dut.io.memWrite.expect(false.B)
        dut.io.memRead.expect(false.B)
        dut.io.regWrite.expect(true.B)
        dut.io.memToReg.expect(false.B)
        dut.io.nextPCSel.expect("b10".U)    
        dut.io.aluOp.expect("b101".U)      
        dut.io.operandASel.expect("b01".U)   
       
        }}
         "Control signals for LUI" in {
        test(new control) { dut =>
        dut.io.opcode.poke("b0110111".U)  // LUI opcode
        dut.clock.step(1)
        dut.io.branch.expect(false.B)
        dut.io.memWrite.expect(false.B)
        dut.io.memRead.expect(false.B)
        dut.io.regWrite.expect(true.B)
        dut.io.memToReg.expect(false.B)
        dut.io.extendSel.expect("b00".U)   // U-type immediate extension
        dut.io.nextPCSel.expect("b00".U)    // next PC = PC + 4
        dut.io.aluOp.expect("b111".U)      // ALU operation code (passthrough)
        dut.io.operandASel.expect("b00".U)  // rs1 not used
        dut.io.operandBSel.expect(true.B)   // use immediate as operand B
        }}
    

   
  }