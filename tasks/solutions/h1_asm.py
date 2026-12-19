# assembler for H1 (symbolic program -> word list); independent of Velm
OPS = dict(PUSH=1,ADD=2,SUB=3,MUL=4,DIV=5,MOD=6,DUP=7,SWAP=8,LOAD=9,STORE=10,LOADX=11,STOREX=12,JMP=13,JZ=14,LT=15,PRINT=16,CALL=17,RET=18,HALT=19,DOT=20,FMA=21,REV=22,MIX=23)
SRC = """
PUSH 7
STORE 31
PUSH 0
STORE 30
L1: LOAD 30
PUSH 12
LT
JZ L1e
LOAD 31
PUSH 37
MUL
PUSH 11
ADD
PUSH 101
MOD
STORE 31
LOAD 30
LOAD 31
STOREX
LOAD 30
PUSH 1
ADD
STORE 30
JMP L1
L1e: PUSH 0
STORE 30
L2: LOAD 30
PUSH 12
LT
JZ L2e
LOAD 30
PUSH 12
ADD
LOAD 30
LOADX
PUSH 2
MUL
LOAD 30
SUB
STOREX
LOAD 30
PUSH 1
ADD
STORE 30
JMP L2
L2e: PUSH 0
PUSH 12
PUSH 12
DOT
PRINT
PUSH 0
PUSH 12
REV
PUSH 0
PUSH 12
PUSH 12
DOT
PRINT
PUSH 0
LOADX
PUSH 11
LOADX
CALL GCD
PRINT
PUSH 5
LOADX
PUSH 6
LOADX
MUL
PUSH 7
LOADX
PUSH 3
ADD
CALL GCD
PRINT
PUSH 14
CALL G
PRINT
PUSH 9
CALL G
PRINT
PUSH 0
STORE 40
PUSH 1
STORE 30
L3: LOAD 30
PUSH 10
LT
JZ L3e
PUSH 1
STORE 41
L4: LOAD 41
LOAD 30
PUSH 1
ADD
LT
JZ L4e
LOAD 40
LOAD 30
LOAD 41
MUL
LOAD 41
ADD
PUSH 7
FMA
STORE 40
LOAD 41
PUSH 1
ADD
STORE 41
JMP L4
L4e: LOAD 30
PUSH 1
ADD
STORE 30
JMP L3
L3e: LOAD 40
PRINT
LOAD 40
LOAD 30
PUSH 3
LOADX
MIX
PRINT
LOAD 40
PUSH 7
DIV
PRINT
PUSH 0
LOAD 40
SUB
PUSH 9
DIV
PRINT
PUSH 3
PUSH 0
PUSH 2
SUB
LOAD 40
MIX
PRINT
HALT
GCD: DUP
JZ GCDe
DUP
STORE 50
MOD
LOAD 50
SWAP
JMP GCD
GCDe: SUB
RET
G: DUP
JZ Gb
DUP
DUP
PUSH 1
SUB
CALL G
SWAP
FMA
RET
Gb: PUSH 1
ADD
RET
"""
def assemble(src=SRC):
    lines = [l.strip() for l in src.strip().splitlines() if l.strip()]
    labels, items = {}, []
    for l in lines:
        if ":" in l.split()[0]:
            lab, rest = l.split(":", 1); labels[lab] = len(items); l = rest.strip()
            if not l: continue
        items.append(l.split())
    words = []
    for it in items:
        op = OPS[it[0]]; arg = 0
        if len(it) > 1: arg = labels[it[1]] if it[1] in labels else int(it[1])
        words.append(1000 * op + arg)
    return words
if __name__ == "__main__":
    w = assemble(); print(len(w)); print(w)
