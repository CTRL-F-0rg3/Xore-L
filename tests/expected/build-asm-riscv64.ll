; ModuleID = 'xore.linked'
source_filename = "xore.linked"
target datalayout = "e-m:e-p:64:64-i64:64-i128:128-n32:64-S128"
target triple = "riscv64-unknown-none-elf"

module asm
    "    .text"
    "    .globl _start"
    "    .type _start, @function"
    "_start:"
    "    lla t0, xore.entry.registers"
    "    sd a0, 0(t0)"
    "    sd a1, 8(t0)"
    "    sd a2, 16(t0)"
    "    sd a3, 24(t0)"
    "    call xore.start"
    "1:  wfi"
    "    j 1b"
    "    .globl xore_entry_register"
    "    .type xore_entry_register, @function"
    "xore_entry_register:"
    "    andi a0, a0, 3"
    "    slli a0, a0, 3"
    "    lla t0, xore.entry.registers"
    "    add t0, t0, a0"
    "    ld a0, 0(t0)"
    "    ret"
    "    .bss"
    "    .p2align 3"
    "xore.entry.registers:"
    "    .zero 32"
    "    .text"

; Function Attrs: nounwind
define i32 @xore.start() local_unnamed_addr #0 {
entry:
  %0 = tail call i64 asm sideeffect "\0A        mv a0, $0\0A        mv t1, $2\0A        jalr t1\0A        mv $0, a0\0A    ", "=r,0,r,~{x10},~{x6},~{x1},~{x5},~{x7},~{x11},~{x12},~{x13},~{x14},~{x15},~{x16},~{x17},~{x28},~{x29},~{x30},~{x31},~{memory}"(i64 7, i64 4096) #0
  %1 = trunc i64 %0 to i32
  ret i32 %1
}

; Function Attrs: nobuiltin
define weak ptr @memcpy(ptr %destination, ptr %source, i64 %count) local_unnamed_addr #1 {
entry:
  %done1 = icmp eq i64 %count, 0
  br i1 %done1, label %end, label %copy

copy:                                             ; preds = %entry, %copy
  %i2 = phi i64 [ %next, %copy ], [ 0, %entry ]
  %from = getelementptr i8, ptr %source, i64 %i2
  %to = getelementptr i8, ptr %destination, i64 %i2
  %byte = load i8, ptr %from, align 1
  store i8 %byte, ptr %to, align 1
  %next = add nuw i64 %i2, 1
  %done = icmp eq i64 %next, %count
  br i1 %done, label %end, label %copy

end:                                              ; preds = %copy, %entry
  ret ptr %destination
}

; Function Attrs: nobuiltin
define weak ptr @memmove(ptr %destination, ptr %source, i64 %count) local_unnamed_addr #1 {
entry:
  %forward = icmp ult ptr %destination, %source
  br i1 %forward, label %copy_forward, label %backward_check.preheader

backward_check.preheader:                         ; preds = %entry
  %done1 = icmp eq i64 %count, 0
  br i1 %done1, label %common.ret, label %backward

common.ret:                                       ; preds = %backward, %backward_check.preheader, %copy_forward
  ret ptr %destination

copy_forward:                                     ; preds = %entry
  %unused = tail call ptr @memcpy(ptr %destination, ptr nonnull %source, i64 %count)
  br label %common.ret

backward:                                         ; preds = %backward_check.preheader, %backward
  %i2 = phi i64 [ %previous, %backward ], [ %count, %backward_check.preheader ]
  %previous = add i64 %i2, -1
  %from = getelementptr i8, ptr %source, i64 %previous
  %to = getelementptr i8, ptr %destination, i64 %previous
  %byte = load i8, ptr %from, align 1
  store i8 %byte, ptr %to, align 1
  %done = icmp eq i64 %previous, 0
  br i1 %done, label %common.ret, label %backward
}

; Function Attrs: nobuiltin
define weak ptr @memset(ptr %destination, i32 %value, i64 %count) local_unnamed_addr #1 {
entry:
  %byte = trunc i32 %value to i8
  %done1 = icmp eq i64 %count, 0
  br i1 %done1, label %end, label %fill

fill:                                             ; preds = %entry, %fill
  %i2 = phi i64 [ %next, %fill ], [ 0, %entry ]
  %to = getelementptr i8, ptr %destination, i64 %i2
  store i8 %byte, ptr %to, align 1
  %next = add nuw i64 %i2, 1
  %done = icmp eq i64 %next, %count
  br i1 %done, label %end, label %fill

end:                                              ; preds = %fill, %entry
  ret ptr %destination
}

; Function Attrs: nobuiltin
define weak i32 @memcmp(ptr %left, ptr %right, i64 %count) local_unnamed_addr #1 {
entry:
  %done1 = icmp eq i64 %count, 0
  br i1 %done1, label %common.ret, label %compare

check:                                            ; preds = %compare
  %next = add nuw i64 %i2, 1
  %done = icmp eq i64 %next, %count
  br i1 %done, label %common.ret, label %compare

compare:                                          ; preds = %entry, %check
  %i2 = phi i64 [ %next, %check ], [ 0, %entry ]
  %left_byte_pointer = getelementptr i8, ptr %left, i64 %i2
  %right_byte_pointer = getelementptr i8, ptr %right, i64 %i2
  %left_byte = load i8, ptr %left_byte_pointer, align 1
  %right_byte = load i8, ptr %right_byte_pointer, align 1
  %differs.not = icmp eq i8 %left_byte, %right_byte
  br i1 %differs.not, label %check, label %different

common.ret:                                       ; preds = %check, %entry, %different
  %common.ret.op = phi i32 [ %difference, %different ], [ 0, %entry ], [ 0, %check ]
  ret i32 %common.ret.op

different:                                        ; preds = %compare
  %a = zext i8 %left_byte to i32
  %b = zext i8 %right_byte to i32
  %difference = sub nsw i32 %a, %b
  br label %common.ret
}

attributes #0 = { nounwind }
attributes #1 = { nobuiltin "no-builtins" }
