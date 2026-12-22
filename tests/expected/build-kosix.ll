; ModuleID = 'xore.linked'
source_filename = "xore.linked"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-kosix"

module asm
    "    .text"
    "    .globl _start"
    "    .type _start, @function"
    "_start:"
    "    xorl %ebp, %ebp"
    "    movq %rsp, xore.kosix.stack(%rip)"
    "    andq $-16, %rsp"
    "    callq xore.start"
    "    movl %eax, %edi"
    "    xorl %eax, %eax"
    "    syscall"
    "    ud2"
    "    .globl xore_kosix_stack"
    "    .type xore_kosix_stack, @function"
    "xore_kosix_stack:"
    "    movq xore.kosix.stack(%rip), %rax"
    "    retq"
    "    .globl xore_kosix_address"
    "    .type xore_kosix_address, @function"
    "xore_kosix_address:"
    "    movq %rdi, %rax"
    "    retq"
    "    .bss"
    "    .p2align 3"
    "xore.kosix.stack:"
    "    .quad 0"

@str = private unnamed_addr constant [17 x i8] c"xore on KosixOS\0A\00"

declare i64 @xore_kosix_address(ptr) local_unnamed_addr

define range(i32 0, 2) i32 @xore.start() local_unnamed_addr {
entry:
  %0 = tail call i64 @xore_kosix_address(ptr nonnull @str)
  %1 = tail call i64 asm sideeffect inteldialect "\0A        mov rax, $0\0A        mov rdi, $2\0A        mov rsi, $3\0A        mov rdx, $4\0A        syscall\0A        mov $0, rax\0A    ", "=r,0,r,r,r,~{rax},~{rdi},~{rsi},~{rdx},~{rcx},~{r11},~{memory},~{dirflag},~{fpsr},~{flags}"(i64 50, i64 1, i64 %0, i64 16) #1
  %2 = icmp ne i64 %1, 16
  %3 = zext i1 %2 to i32
  ret i32 %3
}

; Function Attrs: nobuiltin
define weak ptr @memcpy(ptr %destination, ptr %source, i64 %count) local_unnamed_addr #0 {
entry:
  %done1 = icmp eq i64 %count, 0
  br i1 %done1, label %end, label %iter.check

iter.check:                                       ; preds = %entry
  %destination3 = ptrtoaddr ptr %destination to i64
  %source4 = ptrtoaddr ptr %source to i64
  %min.iters.check = icmp ult i64 %count, 4
  %0 = sub i64 %source4, %destination3
  %diff.check = icmp ugt i64 %0, -32
  %or.cond = select i1 %min.iters.check, i1 true, i1 %diff.check
  br i1 %or.cond, label %copy.preheader, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check5 = icmp ult i64 %count, 32
  br i1 %min.iters.check5, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %count, 28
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
  %n.vec8 = and i64 %count, -4
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index9 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next11, %vec.epilog.vector.body ]
  %6 = getelementptr i8, ptr %source, i64 %index9
  %7 = getelementptr i8, ptr %destination, i64 %index9
  %wide.load10 = load <4 x i8>, ptr %6, align 1
  store <4 x i8> %wide.load10, ptr %7, align 1
  %index.next11 = add nuw i64 %index9, 4
  %8 = icmp eq i64 %index.next11, %n.vec8
  br i1 %8, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !4

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n12 = icmp eq i64 %count, %n.vec8
  br i1 %cmp.n12, label %end, label %copy.preheader

copy.preheader:                                   ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %i2.ph = phi i64 [ 0, %iter.check ], [ %n.vec, %vec.epilog.iter.check ], [ %n.vec8, %vec.epilog.middle.block ]
  %xtraiter = and i64 %count, 3
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %copy.prol.loopexit, label %copy.prol

copy.prol:                                        ; preds = %copy.preheader, %copy.prol
  %i2.prol = phi i64 [ %next.prol, %copy.prol ], [ %i2.ph, %copy.preheader ]
  %prol.iter = phi i64 [ %prol.iter.next, %copy.prol ], [ 0, %copy.preheader ]
  %from.prol = getelementptr i8, ptr %source, i64 %i2.prol
  %to.prol = getelementptr i8, ptr %destination, i64 %i2.prol
  %byte.prol = load i8, ptr %from.prol, align 1
  store i8 %byte.prol, ptr %to.prol, align 1
  %next.prol = add nuw i64 %i2.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %copy.prol.loopexit, label %copy.prol, !llvm.loop !5

copy.prol.loopexit:                               ; preds = %copy.prol, %copy.preheader
  %i2.unr = phi i64 [ %i2.ph, %copy.preheader ], [ %next.prol, %copy.prol ]
  %9 = sub i64 %i2.ph, %count
  %10 = icmp ugt i64 %9, -4
  br i1 %10, label %end, label %copy

copy:                                             ; preds = %copy.prol.loopexit, %copy
  %i2 = phi i64 [ %next.3, %copy ], [ %i2.unr, %copy.prol.loopexit ]
  %from = getelementptr i8, ptr %source, i64 %i2
  %to = getelementptr i8, ptr %destination, i64 %i2
  %byte = load i8, ptr %from, align 1
  store i8 %byte, ptr %to, align 1
  %next = add nuw i64 %i2, 1
  %from.1 = getelementptr i8, ptr %source, i64 %next
  %to.1 = getelementptr i8, ptr %destination, i64 %next
  %byte.1 = load i8, ptr %from.1, align 1
  store i8 %byte.1, ptr %to.1, align 1
  %next.1 = add nuw i64 %i2, 2
  %from.2 = getelementptr i8, ptr %source, i64 %next.1
  %to.2 = getelementptr i8, ptr %destination, i64 %next.1
  %byte.2 = load i8, ptr %from.2, align 1
  store i8 %byte.2, ptr %to.2, align 1
  %next.2 = add nuw i64 %i2, 3
  %from.3 = getelementptr i8, ptr %source, i64 %next.2
  %to.3 = getelementptr i8, ptr %destination, i64 %next.2
  %byte.3 = load i8, ptr %from.3, align 1
  store i8 %byte.3, ptr %to.3, align 1
  %next.3 = add nuw i64 %i2, 4
  %done.3 = icmp eq i64 %next.3, %count
  br i1 %done.3, label %end, label %copy, !llvm.loop !7

end:                                              ; preds = %copy.prol.loopexit, %copy, %middle.block, %vec.epilog.middle.block, %entry
  ret ptr %destination
}

; Function Attrs: nobuiltin
define weak ptr @memmove(ptr %destination, ptr %source, i64 %count) local_unnamed_addr #0 {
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
  br i1 %10, label %middle.block, label %vector.body, !llvm.loop !8

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %count, %n.vec
  br i1 %cmp.n, label %common.ret, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %backward.preheader, label %vec.epilog.ph, !prof !9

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
  br i1 %18, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !10

vec.epilog.middle.block:                          ; preds = %vec.epilog.vector.body
  %cmp.n12 = icmp eq i64 %count, %n.vec8
  br i1 %cmp.n12, label %common.ret, label %backward.preheader

backward.preheader:                               ; preds = %iter.check, %vec.epilog.iter.check, %vec.epilog.middle.block
  %i2.ph = phi i64 [ %count, %iter.check ], [ %1, %vec.epilog.iter.check ], [ %11, %vec.epilog.middle.block ]
  %19 = add i64 %i2.ph, -1
  %xtraiter = and i64 %i2.ph, 3
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %backward.prol.loopexit, label %backward.prol

backward.prol:                                    ; preds = %backward.preheader, %backward.prol
  %i2.prol = phi i64 [ %previous.prol, %backward.prol ], [ %i2.ph, %backward.preheader ]
  %prol.iter = phi i64 [ %prol.iter.next, %backward.prol ], [ 0, %backward.preheader ]
  %previous.prol = add i64 %i2.prol, -1
  %from.prol = getelementptr i8, ptr %source, i64 %previous.prol
  %to.prol = getelementptr i8, ptr %destination, i64 %previous.prol
  %byte.prol = load i8, ptr %from.prol, align 1
  store i8 %byte.prol, ptr %to.prol, align 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %backward.prol.loopexit, label %backward.prol, !llvm.loop !11

backward.prol.loopexit:                           ; preds = %backward.prol, %backward.preheader
  %i2.unr = phi i64 [ %i2.ph, %backward.preheader ], [ %previous.prol, %backward.prol ]
  %20 = icmp ult i64 %19, 3
  br i1 %20, label %common.ret, label %backward

common.ret:                                       ; preds = %backward.prol.loopexit, %backward, %middle.block, %vec.epilog.middle.block, %backward_check.preheader, %copy_forward
  ret ptr %destination

copy_forward:                                     ; preds = %entry
  %unused = tail call ptr @memcpy(ptr %destination, ptr nonnull %source, i64 %count)
  br label %common.ret

backward:                                         ; preds = %backward.prol.loopexit, %backward
  %i2 = phi i64 [ %previous.3, %backward ], [ %i2.unr, %backward.prol.loopexit ]
  %previous = add i64 %i2, -1
  %from = getelementptr i8, ptr %source, i64 %previous
  %to = getelementptr i8, ptr %destination, i64 %previous
  %byte = load i8, ptr %from, align 1
  store i8 %byte, ptr %to, align 1
  %previous.1 = add i64 %i2, -2
  %from.1 = getelementptr i8, ptr %source, i64 %previous.1
  %to.1 = getelementptr i8, ptr %destination, i64 %previous.1
  %byte.1 = load i8, ptr %from.1, align 1
  store i8 %byte.1, ptr %to.1, align 1
  %previous.2 = add i64 %i2, -3
  %from.2 = getelementptr i8, ptr %source, i64 %previous.2
  %to.2 = getelementptr i8, ptr %destination, i64 %previous.2
  %byte.2 = load i8, ptr %from.2, align 1
  store i8 %byte.2, ptr %to.2, align 1
  %previous.3 = add i64 %i2, -4
  %from.3 = getelementptr i8, ptr %source, i64 %previous.3
  %to.3 = getelementptr i8, ptr %destination, i64 %previous.3
  %byte.3 = load i8, ptr %from.3, align 1
  store i8 %byte.3, ptr %to.3, align 1
  %done.3 = icmp eq i64 %previous.3, 0
  br i1 %done.3, label %common.ret, label %backward, !llvm.loop !12
}

; Function Attrs: nobuiltin
define weak ptr @memset(ptr %destination, i32 %value, i64 %count) local_unnamed_addr #0 {
entry:
  %byte = trunc i32 %value to i8
  %done1 = icmp eq i64 %count, 0
  br i1 %done1, label %end, label %iter.check

iter.check:                                       ; preds = %entry
  %min.iters.check = icmp ult i64 %count, 4
  br i1 %min.iters.check, label %fill.preheader, label %vector.main.loop.iter.check

vector.main.loop.iter.check:                      ; preds = %iter.check
  %min.iters.check3 = icmp ult i64 %count, 32
  br i1 %min.iters.check3, label %vec.epilog.ph, label %vector.ph

vector.ph:                                        ; preds = %vector.main.loop.iter.check
  %n.mod.vf = and i64 %count, 28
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
  br i1 %2, label %middle.block, label %vector.body, !llvm.loop !13

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %count, %n.vec
  br i1 %cmp.n, label %end, label %vec.epilog.iter.check

vec.epilog.iter.check:                            ; preds = %middle.block
  %min.epilog.iters.check = icmp eq i64 %n.mod.vf, 0
  br i1 %min.epilog.iters.check, label %fill.preheader, label %vec.epilog.ph, !prof !3

vec.epilog.ph:                                    ; preds = %vector.main.loop.iter.check, %vec.epilog.iter.check
  %vec.epilog.resume.val = phi i64 [ %n.vec, %vec.epilog.iter.check ], [ 0, %vector.main.loop.iter.check ]
  %n.vec5 = and i64 %count, -4
  %broadcast.splatinsert6 = insertelement <4 x i8> poison, i8 %byte, i64 0
  %broadcast.splat7 = shufflevector <4 x i8> %broadcast.splatinsert6, <4 x i8> poison, <4 x i32> zeroinitializer
  br label %vec.epilog.vector.body

vec.epilog.vector.body:                           ; preds = %vec.epilog.vector.body, %vec.epilog.ph
  %index8 = phi i64 [ %vec.epilog.resume.val, %vec.epilog.ph ], [ %index.next9, %vec.epilog.vector.body ]
  %3 = getelementptr i8, ptr %destination, i64 %index8
  store <4 x i8> %broadcast.splat7, ptr %3, align 1
  %index.next9 = add nuw i64 %index8, 4
  %4 = icmp eq i64 %index.next9, %n.vec5
  br i1 %4, label %vec.epilog.middle.block, label %vec.epilog.vector.body, !llvm.loop !14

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
  br i1 %done, label %end, label %fill, !llvm.loop !15

end:                                              ; preds = %fill, %middle.block, %vec.epilog.middle.block, %entry
  ret ptr %destination
}

; Function Attrs: nobuiltin
define weak i32 @memcmp(ptr %left, ptr %right, i64 %count) local_unnamed_addr #0 {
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

attributes #0 = { nobuiltin "no-builtins" }
attributes #1 = { nounwind }

!0 = distinct !{!0, !1, !2}
!1 = !{!"llvm.loop.isvectorized", i32 1}
!2 = !{!"llvm.loop.unroll.runtime.disable"}
!3 = !{!"branch_weights", i32 4, i32 28}
!4 = distinct !{!4, !1, !2}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.unroll.disable"}
!7 = distinct !{!7, !1}
!8 = distinct !{!8, !1, !2}
!9 = !{!"branch_weights", i32 8, i32 24}
!10 = distinct !{!10, !1, !2}
!11 = distinct !{!11, !6}
!12 = distinct !{!12, !1}
!13 = distinct !{!13, !1, !2}
!14 = distinct !{!14, !1, !2}
!15 = distinct !{!15, !2, !1}
