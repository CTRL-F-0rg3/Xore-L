; ModuleID = 'xore.linked'
source_filename = "xore.linked"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@str.1 = private unnamed_addr constant [6 x i8] c"green\00"
@str.4 = private unnamed_addr constant [5 x i8] c"%.*s\00"
@str.1.5 = private unnamed_addr constant [5 x i8] c"%lld\00"
@str.3.7 = private unnamed_addr constant [5 x i8] c"%.1f\00"
@str.4.8 = private unnamed_addr constant [6 x i8] c"%.15g\00"
@str.5 = private unnamed_addr constant [5 x i8] c"true\00"
@xore.argv = internal unnamed_addr global ptr null

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
define noundef i32 @main(i32 %0, ptr %1) local_unnamed_addr #0 {
entry:
  store ptr %1, ptr @xore.argv, align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.4.8, double 3.141590e+00)
  %3 = tail call i32 @putchar(i32 10)
  %4 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.3.7, double 7.000000e+00)
  %5 = tail call i32 @putchar(i32 10)
  %6 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.3.7, double 0.000000e+00)
  %7 = tail call i32 @putchar(i32 10)
  %8 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.4, i32 5, ptr nonnull @str.1)
  %9 = tail call i32 @putchar(i32 10)
  %10 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.4, i32 4, ptr nonnull @str.5)
  %11 = tail call i32 @putchar(i32 10)
  %12 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.4, i32 4, ptr nonnull @str.5)
  %13 = tail call i32 @putchar(i32 10)
  %14 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.3.7, double 1.000000e+00)
  %15 = tail call i32 @putchar(i32 10)
  %16 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.1.5, i64 42)
  %17 = tail call i32 @putchar(i32 10)
  ret i32 0
}

attributes #0 = { nofree nounwind }
