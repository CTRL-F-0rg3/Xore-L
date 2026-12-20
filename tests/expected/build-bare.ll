; ModuleID = 'xore.linked'
source_filename = "xore.linked"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(write, argmem: none, inaccessiblemem: none, target_mem: none)
define i32 @main(i32 %0, ptr %1) local_unnamed_addr #0 {
entry:
  br label %while.body.i.2.i

while.body.i.2.i:                                 ; preds = %entry, %while.body.i.2.i
  %n.07.i.2.i = phi i64 [ %7, %while.body.i.2.i ], [ 27, %entry ]
  %steps.06.i.2.i = phi i32 [ %8, %while.body.i.2.i ], [ 0, %entry ]
  %2 = and i64 %n.07.i.2.i, 1
  %3 = icmp eq i64 %2, 0
  %4 = lshr exact i64 %n.07.i.2.i, 1
  %5 = mul i64 %n.07.i.2.i, 3
  %6 = add i64 %5, 1
  %7 = select i1 %3, i64 %4, i64 %6
  %8 = add i32 %steps.06.i.2.i, 1
  %.not.i.2.i = icmp eq i64 %7, 1
  br i1 %.not.i.2.i, label %while.body.i.3.i, label %while.body.i.2.i

while.body.i.3.i:                                 ; preds = %while.body.i.2.i, %while.body.i.3.i
  %n.07.i.3.i = phi i64 [ %14, %while.body.i.3.i ], [ 97, %while.body.i.2.i ]
  %steps.06.i.3.i = phi i32 [ %15, %while.body.i.3.i ], [ 0, %while.body.i.2.i ]
  %9 = and i64 %n.07.i.3.i, 1
  %10 = icmp eq i64 %9, 0
  %11 = lshr exact i64 %n.07.i.3.i, 1
  %12 = mul i64 %n.07.i.3.i, 3
  %13 = add i64 %12, 1
  %14 = select i1 %10, i64 %11, i64 %13
  %15 = add i32 %steps.06.i.3.i, 1
  %.not.i.3.i = icmp eq i64 %14, 1
  br i1 %.not.i.3.i, label %main.main.exit, label %while.body.i.3.i

main.main.exit:                                   ; preds = %while.body.i.3.i
  %16 = add i32 %steps.06.i.2.i, 22
  %17 = add i32 %16, %15
  ret i32 %17
}

attributes #0 = { nofree norecurse nosync nounwind memory(write, argmem: none, inaccessiblemem: none, target_mem: none) }
