; ModuleID = 'xore.linked'
source_filename = "xore.linked"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@str = private unnamed_addr constant [17 x i8] c"division by zero\00"
@str.1 = private unnamed_addr constant [14 x i8] c"Witaj w xore!\00"
@str.4 = private unnamed_addr constant [5 x i8] c"%.*s\00"
@str.1.5 = private unnamed_addr constant [5 x i8] c"%lld\00"
@str.2.6 = private unnamed_addr constant [5 x i8] c"%llu\00"
@str.3.7 = private unnamed_addr constant [5 x i8] c"%.1f\00"
@str.4.8 = private unnamed_addr constant [6 x i8] c"%.15g\00"
@str.1.22 = private unnamed_addr constant [2 x i8] c"\0A\00"
@str.2.23 = private unnamed_addr constant [8 x i8] c"error: \00"
@xore.argv = internal unnamed_addr global ptr null

; Function Attrs: nofree nosync nounwind memory(none)
define internal fastcc i64 @main.fib(i64 %0) unnamed_addr #0 {
entry:
  %switch11 = icmp ult i64 %0, 2
  br i1 %switch11, label %match.end, label %match.next1

match.end:                                        ; preds = %match.next1, %entry
  %accumulator.tr.lcssa = phi i64 [ 0, %entry ], [ %4, %match.next1 ]
  %.tr.lcssa = phi i64 [ %0, %entry ], [ %3, %match.next1 ]
  %accumulator.ret.tr = add i64 %.tr.lcssa, %accumulator.tr.lcssa
  ret i64 %accumulator.ret.tr

match.next1:                                      ; preds = %entry, %match.next1
  %.tr13 = phi i64 [ %3, %match.next1 ], [ %0, %entry ]
  %accumulator.tr12 = phi i64 [ %4, %match.next1 ], [ 0, %entry ]
  %1 = add i64 %.tr13, -1
  %2 = tail call fastcc i64 @main.fib(i64 %1)
  %3 = add i64 %.tr13, -2
  %4 = add i64 %2, %accumulator.tr12
  %switch = icmp ult i64 %3, 2
  br i1 %switch, label %match.end, label %match.next1
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #1

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #1

; Function Attrs: nofree
declare noundef i64 @write(i32 noundef, ptr noundef readonly captures(none), i64 noundef) local_unnamed_addr #2

declare i32 @fflush(i64) local_unnamed_addr

define noundef range(i32 0, 2) i32 @main(i32 %0, ptr %1) local_unnamed_addr {
common.ret:
  store ptr %1, ptr @xore.argv, align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.4, i32 13, ptr nonnull @str.1)
  %3 = tail call i32 @putchar(i32 10)
  %4 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.4.8, double f0x3FD3333333333334)
  %5 = tail call i32 @putchar(i32 10)
  %6 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.4.8, double f0x3FF6A09E667F3BCC)
  %7 = tail call i32 @putchar(i32 10)
  %8 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.4.8, double f0x400921FB54442D18)
  %9 = tail call i32 @putchar(i32 10)
  %10 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.3.7, double 5.000000e+00)
  %11 = tail call i32 @putchar(i32 10)
  %12 = tail call fastcc i64 @main.fib(i64 0)
  %13 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.6, i64 %12)
  %14 = tail call i32 @putchar(i32 10)
  %15 = tail call fastcc i64 @main.fib(i64 1)
  %16 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.6, i64 %15)
  %17 = tail call i32 @putchar(i32 10)
  %18 = tail call fastcc i64 @main.fib(i64 2)
  %19 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.6, i64 %18)
  %20 = tail call i32 @putchar(i32 10)
  %21 = tail call fastcc i64 @main.fib(i64 3)
  %22 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.6, i64 %21)
  %23 = tail call i32 @putchar(i32 10)
  %24 = tail call fastcc i64 @main.fib(i64 4)
  %25 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.6, i64 %24)
  %26 = tail call i32 @putchar(i32 10)
  %27 = tail call fastcc i64 @main.fib(i64 5)
  %28 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.6, i64 %27)
  %29 = tail call i32 @putchar(i32 10)
  %30 = tail call fastcc i64 @main.fib(i64 6)
  %31 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.6, i64 %30)
  %32 = tail call i32 @putchar(i32 10)
  %33 = tail call fastcc i64 @main.fib(i64 7)
  %34 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.6, i64 %33)
  %35 = tail call i32 @putchar(i32 10)
  %36 = tail call fastcc i64 @main.fib(i64 8)
  %37 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.6, i64 %36)
  %38 = tail call i32 @putchar(i32 10)
  %39 = tail call fastcc i64 @main.fib(i64 9)
  %40 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.6, i64 %39)
  %41 = tail call i32 @putchar(i32 10)
  %42 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.4.8, double 2.500000e+00)
  %43 = tail call i32 @putchar(i32 10)
  %44 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.3.7, double -1.000000e+00)
  %45 = tail call i32 @putchar(i32 10)
  %46 = tail call i32 @putchar(i32 197)
  %47 = tail call i32 @putchar(i32 188)
  %48 = tail call i32 @putchar(i32 10)
  %49 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.1.5, i64 range(i64 -2147483648, 2147483648) 1024)
  %50 = tail call i32 @putchar(i32 10)
  %51 = tail call i32 @fflush(i64 0)
  %52 = tail call i64 @write(i32 2, ptr nonnull @str.2.23, i64 7)
  %53 = tail call i64 @write(i32 2, ptr nonnull @str, i64 16)
  %54 = tail call i64 @write(i32 2, ptr nonnull @str.1.22, i64 1)
  ret i32 1
}

attributes #0 = { nofree nosync nounwind memory(none) }
attributes #1 = { nofree nounwind }
attributes #2 = { nofree }
