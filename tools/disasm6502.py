#!/usr/bin/env python3
"""Conservative NMOS 6502/Ricoh 2A03 linear disassembler.

Only documented opcodes are decoded. Unofficial opcodes are emitted as .byte,
so they cannot silently be mistaken for official instructions. This tool does
not perform control-flow analysis or infer MMC3 bank state.
"""
from __future__ import annotations
import argparse
from pathlib import Path

# opcode: (mnemonic, addressing mode, byte length)
OPS = {}
def add(m, mode, codes, size):
    for code in codes.split():
        OPS[int(code, 16)] = (m, mode, size)

add('BRK','imp','00',1); add('ORA','izx','01',2); add('ORA','zp','05',2); add('ASL','zp','06',2)
add('PHP','imp','08',1); add('ORA','imm','09',2); add('ASL','acc','0A',1); add('ORA','abs','0D',3); add('ASL','abs','0E',3)
add('BPL','rel','10',2); add('ORA','izy','11',2); add('ORA','zpx','15',2); add('ASL','zpx','16',2); add('CLC','imp','18',1); add('ORA','aby','19',3); add('ORA','abx','1D',3); add('ASL','abx','1E',3)
add('JSR','abs','20',3); add('AND','izx','21',2); add('BIT','zp','24',2); add('AND','zp','25',2); add('ROL','zp','26',2); add('PLP','imp','28',1); add('AND','imm','29',2); add('ROL','acc','2A',1); add('BIT','abs','2C',3); add('AND','abs','2D',3); add('ROL','abs','2E',3)
add('BMI','rel','30',2); add('AND','izy','31',2); add('AND','zpx','35',2); add('ROL','zpx','36',2); add('SEC','imp','38',1); add('AND','aby','39',3); add('AND','abx','3D',3); add('ROL','abx','3E',3)
add('RTI','imp','40',1); add('EOR','izx','41',2); add('EOR','zp','45',2); add('LSR','zp','46',2); add('PHA','imp','48',1); add('EOR','imm','49',2); add('LSR','acc','4A',1); add('JMP','abs','4C',3); add('EOR','abs','4D',3); add('LSR','abs','4E',3)
add('BVC','rel','50',2); add('EOR','izy','51',2); add('EOR','zpx','55',2); add('LSR','zpx','56',2); add('CLI','imp','58',1); add('EOR','aby','59',3); add('EOR','abx','5D',3); add('LSR','abx','5E',3)
add('RTS','imp','60',1); add('ADC','izx','61',2); add('ADC','zp','65',2); add('ROR','zp','66',2); add('PLA','imp','68',1); add('ADC','imm','69',2); add('ROR','acc','6A',1); add('JMP','ind','6C',3); add('ADC','abs','6D',3); add('ROR','abs','6E',3)
add('BVS','rel','70',2); add('ADC','izy','71',2); add('ADC','zpx','75',2); add('ROR','zpx','76',2); add('SEI','imp','78',1); add('ADC','aby','79',3); add('ADC','abx','7D',3); add('ROR','abx','7E',3)
add('STA','izx','81',2); add('STY','zp','84',2); add('STA','zp','85',2); add('STX','zp','86',2); add('DEY','imp','88',1); add('TXA','imp','8A',1); add('STY','abs','8C',3); add('STA','abs','8D',3); add('STX','abs','8E',3)
add('BCC','rel','90',2); add('STA','izy','91',2); add('STY','zpx','94',2); add('STA','zpx','95',2); add('STX','zpy','96',2); add('TYA','imp','98',1); add('STA','aby','99',3); add('TXS','imp','9A',1); add('STA','abx','9D',3)
add('LDY','imm','A0',2); add('LDA','izx','A1',2); add('LDX','imm','A2',2); add('LDY','zp','A4',2); add('LDA','zp','A5',2); add('LDX','zp','A6',2); add('TAY','imp','A8',1); add('LDA','imm','A9',2); add('TAX','imp','AA',1); add('LDY','abs','AC',3); add('LDA','abs','AD',3); add('LDX','abs','AE',3)
add('BCS','rel','B0',2); add('LDA','izy','B1',2); add('LDY','zpx','B4',2); add('LDA','zpx','B5',2); add('LDX','zpy','B6',2); add('CLV','imp','B8',1); add('LDA','aby','B9',3); add('TSX','imp','BA',1); add('LDY','abx','BC',3); add('LDA','abx','BD',3); add('LDX','aby','BE',3)
add('CPY','imm','C0',2); add('CMP','izx','C1',2); add('CPY','zp','C4',2); add('CMP','zp','C5',2); add('DEC','zp','C6',2); add('INY','imp','C8',1); add('CMP','imm','C9',2); add('DEX','imp','CA',1); add('CPY','abs','CC',3); add('CMP','abs','CD',3); add('DEC','abs','CE',3)
add('BNE','rel','D0',2); add('CMP','izy','D1',2); add('CMP','zpx','D5',2); add('DEC','zpx','D6',2); add('CLD','imp','D8',1); add('CMP','aby','D9',3); add('CMP','abx','DD',3); add('DEC','abx','DE',3)
add('CPX','imm','E0',2); add('SBC','izx','E1',2); add('CPX','zp','E4',2); add('SBC','zp','E5',2); add('INC','zp','E6',2); add('INX','imp','E8',1); add('SBC','imm','E9',2); add('NOP','imp','EA',1); add('CPX','abs','EC',3); add('SBC','abs','ED',3); add('INC','abs','EE',3)
add('BEQ','rel','F0',2); add('SBC','izy','F1',2); add('SBC','zpx','F5',2); add('INC','zpx','F6',2); add('SED','imp','F8',1); add('SBC','aby','F9',3); add('SBC','abx','FD',3); add('INC','abx','FE',3)

def format_insn(pc: int, b: bytes) -> tuple[str, int]:
    op = b[0]
    if op not in OPS:
        return "%04X  %02X             .byte $%02X ; unofficial/unknown opcode" % (pc, op, op), 1
    m, mode, size = OPS[op]
    raw = b[:size]
    if len(raw) < size:
        return "%04X  %02X             .byte $%02X ; truncated instruction" % (pc, op, op), 1
    v = raw[1] if size > 1 else 0
    w = v | (raw[2] << 8) if size > 2 else v
    operand = {
      'imp':'', 'acc':'A', 'imm':'#$%02X' % v, 'zp':'$%02X' % v,
      'zpx':'$%02X,X' % v, 'zpy':'$%02X,Y' % v, 'abs':'$%04X' % w,
      'abx':'$%04X,X' % w, 'aby':'$%04X,Y' % w, 'ind':'($%04X)' % w,
      'izx':'($%02X,X)' % v, 'izy':'($%02X),Y' % v,
      'rel':'$%04X' % ((pc + 2 + (v if v < 128 else v - 256)) & 0xFFFF)
    }[mode]
    byte_text = ' '.join('%02X' % x for x in raw)
    return ("%04X  %-8s %-4s %s" % (pc, byte_text, m, operand)).rstrip(), size

def disassemble(data: bytes, start: int, count: int) -> str:
    out, pos = [], 0
    while pos < min(count, len(data)):
        line, n = format_insn((start + pos) & 0xFFFF, data[pos:pos+3])
        out.append(line)
        pos += n
    return chr(10).join(out) + chr(10)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('rom', type=Path)
    ap.add_argument('--bank', type=int, required=True, help='physical 8 KiB PRG bank')
    ap.add_argument('--cpu-base', type=lambda x: int(x, 0), required=True)
    ap.add_argument('--offset', type=lambda x: int(x, 0), default=0)
    ap.add_argument('--length', type=lambda x: int(x, 0), default=0x100)
    ap.add_argument('--output', type=Path)
    a = ap.parse_args()
    raw = a.rom.read_bytes()
    bank_start = 16 + a.bank * 0x2000
    if bank_start + 0x2000 > len(raw): raise SystemExit('PRG bank outside ROM')
    if not 0 <= a.offset < 0x2000: raise SystemExit('bank offset must be in 0..0x1fff')
    text = disassemble(raw[bank_start+a.offset:bank_start+min(0x2000,a.offset+a.length)], a.cpu_base+a.offset, a.length)
    if a.output: a.output.write_text(text)
    else: print(text, end='')

if __name__ == '__main__': main()
