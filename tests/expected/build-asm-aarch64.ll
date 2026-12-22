; ModuleID = 'xore.linked'
source_filename = "xore.linked"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-none-elf"

module asm
    "    .text"
    "    .globl _start"
    "    .type _start, @function"
    "_start:"
    "    adrp x9, xore.entry.registers"
    "    add x9, x9, :lo12:xore.entry.registers"
    "    stp x0, x1, [x9]"
    "    stp x2, x3, [x9, #16]"
    "    bl xore.start"
    "1:  wfi"
    "    b 1b"
    "    .globl xore_entry_register"
    "    .type xore_entry_register, @function"
    "xore_entry_register:"
    "    and x0, x0, #3"
    "    adrp x9, xore.entry.registers"
    "    add x9, x9, :lo12:xore.entry.registers"
    "    ldr x0, [x9, x0, lsl #3]"
    "    ret"
    "    .bss"
    "    .p2align 3"
    "xore.entry.registers:"
    "    .zero 32"
    "    .text"

; Function Attrs: nounwind
define i32 @xore.start() local_unnamed_addr #0 {
entry:
  %0 = tail call i64 asm sideeffect "\0A        mov x0, $0\0A        blr $2\0A        mov $0, x0\0A    ", "=r,0,r,~{x0},~{x1},~{x2},~{x3},~{x4},~{x5},~{x6},~{x7},~{x8},~{x9},~{x10},~{x11},~{x12},~{x13},~{x14},~{x15},~{x16},~{x17},~{x18},~{x30},~{q0},~{q1},~{q2},~{q3},~{q4},~{q5},~{q6},~{q7},~{q16},~{q17},~{q18},~{q19},~{q20},~{q21},~{q22},~{q23},~{q24},~{q25},~{q26},~{q27},~{q28},~{q29},~{q30},~{q31},~{memory},~{nzcv}"(i64 7, i64 4096) #0
  %1 = trunc i64 %0 to i32
  ret i32 %1
}

; Function Attrs: nobuiltin
define weak ptr @memcpy(ptr %destination, ptr %source, i64 %count) local_unnamed_addr #1 {
entry:
  %done1 = icmp eq i64 %count, 0
  br i1 %done1, label %end, label %iter.check

iter.check:                                       ; preds = %entry
  %destination3 = ptrtoaddr ptr %destination to i64
  %source4 = ptrtoaddr ptr %source to i64
  %min.iters.check = icmp ult i64 %count, 8
  %0 = sub i64 %source4, %destination3
  %diff.check = icmp ugt i64 %0, -32
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %copy.preheader, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check5 = icmp ult i64 %count, 32
  br i1 %min.iters.check5, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %count, 24
  %n.vec = and i64 %count, -32
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %1 = getelementptr i8, ptr %source, i64 %index
  %2 = getelementptr i8, ptr %destination, i64 %index
  %3 = getelementptr i8, ptr %1, i64 16
  %wide.load = load <16 x i8>, ptr %1, align 1
  %wide.load6 = load <16 x i8>, ptr %3, align 1
  %4 = getelementptr i8, ptr %2, i64 16
  store <16 x i8> %wide.load, ptr %2, align 1
  store <16 x i8> %wide.load6, ptr %4, align 1
  %index.next = add nuw i64 %index, 32
  %5 = icmp eq i64 %index.next, %n.vec
  br i1 %5, label %middle.block, label %vector.body, !llvm.loop !0

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %count, %n.vec
  br i1 %cmp.n, label %end, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %copy.preheader, label %vec.epilog.ph, !prof !3

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec8 = and i64 %count, -8
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index9 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next11, %vec.epilog.vector.body ]
  %6 = getelementptr i8, ptr %source, i64 %index9
  %7 = getelementptr i8, ptr %destination, i64 %index9
  %wide.load10 = load <8 x i8>, ptr %6, align 1
  store <8 x i8> %wide.load10, ptr %7, align 1
  %index.next11 = add nuw i64 %index9, 8
  %8 = icmp eq i64 %index.next11, %n.vec8
  br i1 %8, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !4

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n12 = icmp eq i64 %count, %n.vec8
  br i1 %cmp.n12, label %end, label %copy.preheader

copy.preheader:                                   ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %i2.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec8, %vec.epilog.middle.block ]
  br label %copy

copy:                                             ; preds = %copy.preheader, %copy
  %i2 = phi i64 [ %next, %copy ], [ %i2.ph, %copy.preheader ]
  %from = getelementptr i8, ptr %source, i64 %i2
  %to = getelementptr i8, ptr %destination, i64 %i2
  %byte = load i8, ptr %from, align 1
  store i8 %byte, ptr %to, align 1
  %next = add nuw i64 %i2, 1
  %done = icmp eq i64 %next, %count
  br i1 %done, label %end, label %copy, !llvm.loop !5

end:                                              ; preds = %copy, %middle.block, %vec.epilog.middle.block, %entry
  ret ptr %destination
}

; Function Attrs: nobuiltin
define weak ptr @memmove(ptr %destination, ptr %source, i64 %count) local_unnamed_addr #1 {
entry:
  %destination4 = ptrtoaddr ptr %destination to i64
  %source3 = ptrtoaddr ptr %source to i64
  %forward = icmp ult ptr %destination, %source
  br i1 %forward, label %copy_forward, label %backward_check.preheader

backward_check.preheader:                         ; preds = %entry
  %done1 = icmp eq i64 %count, 0
  br i1 %done1, label %common.ret, label %iter.check

iter.check:                                       ; preds = %backward_check.preheader
  %min.iters.check = icmp ult i64 %count, 8
  %0 = sub i64 %destination4, %source3
  %diff.check = icmp ugt i64 %0, -32
  %or.cond = or i1 %min.iters.check, %diff.check
  br i1 %or.cond, label %backward.preheader, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check5 = icmp ult i64 %count, 32
  br i1 %min.iters.check5, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %count, 24
  %n.vec = and i64 %count, -32
  %1 = and i64 %count, 31
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %2 = xor i64 %index, -1
  %3 = add i64 %count, %2
  %4 = getelementptr i8, ptr %source, i64 %3
  %5 = getelementptr i8, ptr %destination, i64 %3
  %6 = getelementptr i8, ptr %4, i64 -15
  %7 = getelementptr i8, ptr %4, i64 -31
  %wide.load = load <16 x i8>, ptr %6, align 1
  %wide.load6 = load <16 x i8>, ptr %7, align 1
  %8 = getelementptr i8, ptr %5, i64 -15
  %9 = getelementptr i8, ptr %5, i64 -31
  store <16 x i8> %wide.load, ptr %8, align 1
  store <16 x i8> %wide.load6, ptr %9, align 1
  %index.next = add nuw i64 %index, 32
  %10 = icmp eq i64 %index.next, %n.vec
  br i1 %10, label %middle.block, label %vector.body, !llvm.loop !6

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %count, %n.vec
  br i1 %cmp.n, label %common.ret, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %backward.preheader, label %vec.epilog.ph, !prof !3

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec8 = and i64 %count, -8
  %11 = and i64 %count, 7
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index9 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next11, %vec.epilog.vector.body ]
  %12 = xor i64 %index9, -1
  %13 = add i64 %count, %12
  %14 = getelementptr i8, ptr %source, i64 %13
  %15 = getelementptr i8, ptr %destination, i64 %13
  %16 = getelementptr i8, ptr %14, i64 -7
  %wide.load10 = load <8 x i8>, ptr %16, align 1
  %17 = getelementptr i8, ptr %15, i64 -7
  store <8 x i8> %wide.load10, ptr %17, align 1
  %index.next11 = add nuw i64 %index9, 8
  %18 = icmp eq i64 %index.next11, %n.vec8
  br i1 %18, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !7

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n12 = icmp eq i64 %count, %n.vec8
  br i1 %cmp.n12, label %common.ret, label %backward.preheader

backward.preheader:                               ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %i2.ph = phi i64 [ %count, %iter.check ], [ %1, %vec.epilog.iter.check ], [ %11, %vec.epilog.middle.block ]
  br label %backward

common.ret:                                       ; preds = %backward, %middle.block, %vec.epilog.middle.block, %backward_check.preheader, %copy_forward
  ret ptr %destination

copy_forward:                                     ; preds = %entry
  %unused = tail call ptr @memcpy(ptr %destination, ptr nonnull %source, i64 %count)
  br label %common.ret

backward:                                         ; preds = %backward.preheader, %backward
  %i2 = phi i64 [ %previous, %backward ], [ %i2.ph, %backward.preheader ]
  %previous = add i64 %i2, -1
  %from = getelementptr i8, ptr %source, i64 %previous
  %to = getelementptr i8, ptr %destination, i64 %previous
  %byte = load i8, ptr %from, align 1
  store i8 %byte, ptr %to, align 1
  %done = icmp eq i64 %previous, 0
  br i1 %done, label %common.ret, label %backward, !llvm.loop !8
}

; Function Attrs: nobuiltin
define weak ptr @memset(ptr %destination, i32 %value, i64 %count) local_unnamed_addr #1 {
entry:
  %byte = trunc i32 %value to i8
  %done1 = icmp eq i64 %count, 0
  br i1 %done1, label %end, label %iter.check

iter.check:                                       ; preds = %entry
  %min.iters.check = icmp ult i64 %count, 8
  br i1 %min.iters.check, label %fill.preheader, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check3 = icmp ult i64 %count, 32
  br i1 %min.iters.check3, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %count, 24
  %n.vec = and i64 %count, -32
  %broadcast.splatinsert = insertelement <16 x i8> poison, i8 %byte, i64 0
  %broadcast.splat = shufflevector <16 x i8> %broadcast.splatinsert, <16 x i8> poison, <16 x i32> zeroinitializer
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %0 = getelementptr i8, ptr %destination, i64 %index
  %1 = getelementptr i8, ptr %0, i64 16
  store <16 x i8> %broadcast.splat, ptr %0, align 1
  store <16 x i8> %broadcast.splat, ptr %1, align 1
  %index.next = add nuw i64 %index, 32
  %2 = icmp eq i64 %index.next, %n.vec
  br i1 %2, label %middle.block, label %vector.body, !llvm.loop !9

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %count, %n.vec
  br i1 %cmp.n, label %end, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %fill.preheader, label %vec.epilog.ph, !prof !3

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec5 = and i64 %count, -8
  %broadcast.splatinsert6 = insertelement <8 x i8> poison, i8 %byte, i64 0
  %broadcast.splat7 = shufflevector <8 x i8> %broadcast.splatinsert6, <8 x i8> poison, <8 x i32> zeroinitializer
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index8 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next9, %vec.epilog.vector.body ]
  %3 = getelementptr i8, ptr %destination, i64 %index8
  store <8 x i8> %broadcast.splat7, ptr %3, align 1
  %index.next9 = add nuw i64 %index8, 8
  %4 = icmp eq i64 %index.next9, %n.vec5
  br i1 %4, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !10

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n10 = icmp eq i64 %count, %n.vec5
  br i1 %cmp.n10, label %end, label %fill.preheader

fill.preheader:                                   ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %i2.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec5, %vec.epilog.middle.block ]
  br label %fill

fill:                                             ; preds = %fill.preheader, %fill
  %i2 = phi i64 [ %next, %fill ], [ %i2.ph, %fill.preheader ]
  %to = getelementptr i8, ptr %destination, i64 %i2
  store i8 %byte, ptr %to, align 1
  %next = add nuw i64 %i2, 1
  %done = icmp eq i64 %next, %count
  br i1 %done, label %end, label %fill, !llvm.loop !11

end:                                              ; preds = %fill, %middle.block, %vec.epilog.middle.block, %entry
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

!0 = distinct !{!0, !1, !2}
!1 = !{!"llvm.loop.isvectorized", i32 1}
!2 = !{!"llvm.loop.unroll.runtime.disable"}
!3 = !{!"branch_weights", i32 8, i32 24}
!4 = distinct !{!4, !1, !2}
!5 = distinct !{!5, !1}
!6 = distinct !{!6, !1, !2}
!7 = distinct !{!7, !1, !2}
!8 = distinct !{!8, !1}
!9 = distinct !{!9, !1, !2}
!10 = distinct !{!10, !1, !2}
!11 = distinct !{!11, !2, !1}
