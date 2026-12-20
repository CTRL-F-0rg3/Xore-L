; ModuleID = 'xore.linked'
source_filename = "xore.linked"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@str = private unnamed_addr constant [5 x i8] c"zero\00"
@str.1 = private unnamed_addr constant [6 x i8] c"small\00"
@str.2 = private unnamed_addr constant [7 x i8] c"medium\00"
@str.3 = private unnamed_addr constant [9 x i8] c"negative\00"
@str.4 = private unnamed_addr constant [6 x i8] c"large\00"
@str.8 = private unnamed_addr constant [3 x i8] c", \00"
@str.9 = private unnamed_addr constant [5 x i8] c"xore\00"
@str.10 = private unnamed_addr constant [6 x i8] c"Hello\00"
@str.11 = private unnamed_addr constant [6 x i8] c"Siema\00"
@str.12 = private unnamed_addr constant [20 x i8] c"index out of bounds\00"
@str.15 = private unnamed_addr constant [5 x i8] c"%.*s\00"
@str.1.16 = private unnamed_addr constant [5 x i8] c"%lld\00"
@str.2.17 = private unnamed_addr constant [5 x i8] c"%llu\00"
@str.4.19 = private unnamed_addr constant [6 x i8] c"%.15g\00"
@str.34 = private unnamed_addr constant [8 x i8] c"panic: \00"
@str.1.35 = private unnamed_addr constant [2 x i8] c"\0A\00"
@xore.argv = internal unnamed_addr global ptr null

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #0

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #0

; Function Attrs: nofree nounwind
define internal fastcc void @std.io.print_int(i64 %0) unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.1.16, i64 %0)
  %2 = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
define internal fastcc void @std.io.print_uint(i64 range(i64 0, 4294967296) %0) unnamed_addr #0 {
entry:
  %1 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.17, i64 range(i64 0, 4294967296) %0)
  %2 = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
define internal fastcc void @std.io.print_float() unnamed_addr #0 {
entry:
  %0 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.4.19, double 2.500000e-01)
  %1 = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree nounwind
define internal fastcc void @std.io.print_char() unnamed_addr #0 {
entry:
  %0 = tail call i32 @putchar(i32 65)
  %1 = tail call i32 @putchar(i32 10)
  ret void
}

; Function Attrs: nofree
declare noundef i64 @write(i32 noundef, ptr noundef readonly captures(none), i64 noundef) local_unnamed_addr #1

; Function Attrs: cold
define internal fastcc void @std.rt.panic({ ptr, i64 } %0) unnamed_addr #2 {
entry:
  %1 = tail call i32 @fflush(i64 0)
  %2 = tail call i64 @write(i32 2, ptr nonnull @str.34, i64 7)
  %.fca.0.extract.i = extractvalue { ptr, i64 } %0, 0
  %.fca.1.extract.i = extractvalue { ptr, i64 } %0, 1
  %3 = tail call i64 @write(i32 2, ptr %.fca.0.extract.i, i64 %.fca.1.extract.i)
  %4 = tail call i64 @write(i32 2, ptr nonnull @str.1.35, i64 1)
  tail call void @exit(i32 101) #2
  ret void
}

declare i32 @fflush(i64) local_unnamed_addr

; Function Attrs: nofree
declare void @exit(i32) local_unnamed_addr #1

; Function Attrs: noreturn
define noundef i32 @main(i32 %0, ptr %1) local_unnamed_addr #3 {
entry:
  store ptr %1, ptr @xore.argv, align 8
  %2 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.15, i32 4, ptr nonnull @str)
  %3 = tail call i32 @putchar(i32 10)
  %4 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.15, i32 5, ptr nonnull @str.1)
  %5 = tail call i32 @putchar(i32 10)
  %6 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.15, i32 6, ptr nonnull @str.2)
  %7 = tail call i32 @putchar(i32 10)
  %8 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.15, i32 8, ptr nonnull @str.3)
  %9 = tail call i32 @putchar(i32 10)
  %10 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.15, i32 5, ptr nonnull @str.4)
  %11 = tail call i32 @putchar(i32 10)
  %12 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.1.16, i64 10)
  %13 = tail call i32 @putchar(i32 10)
  %14 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.1.16, i64 9)
  %15 = tail call i32 @putchar(i32 10)
  %16 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.17, i64 range(i64 0, 4294967296) 14)
  %17 = tail call i32 @putchar(i32 10)
  %18 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.17, i64 range(i64 0, 4294967296) 0)
  %19 = tail call i32 @putchar(i32 10)
  %20 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.15, i32 5, ptr nonnull @str.10)
  %21 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.15, i32 2, ptr nonnull @str.8)
  %22 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.15, i32 4, ptr nonnull @str.9)
  %23 = tail call i32 @putchar(i32 10)
  %24 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.15, i32 5, ptr nonnull @str.11)
  %25 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.15, i32 2, ptr nonnull @str.8)
  %26 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.15, i32 4, ptr nonnull @str.9)
  %27 = tail call i32 @putchar(i32 10)
  %28 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.1.16, i64 16)
  %29 = tail call i32 @putchar(i32 10)
  %30 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.1.16, i64 42)
  %31 = tail call i32 @putchar(i32 10)
  br label %for.body.i

for.body.i:                                       ; preds = %for.increment.i, %entry
  %b.0.i = phi i32 [ 0, %entry ], [ %34, %for.increment.i ]
  %sum.0.i = phi i32 [ 0, %entry ], [ %sum.123.i, %for.increment.i ]
  %32 = and i32 %b.0.i, 1
  %33 = icmp eq i32 %32, 0
  br i1 %33, label %for.increment.i, label %if.end.i

for.increment.i:                                  ; preds = %for.next.thread.i, %for.body.i
  %sum.123.i = phi i32 [ %37, %for.next.thread.i ], [ %sum.0.i, %for.body.i ]
  %34 = add nuw nsw i32 %b.0.i, 1
  br label %for.body.i

for.end.i:                                        ; preds = %if.end.i
  %35 = zext i32 %sum.0.i to i64
  tail call fastcc void @std.io.print_uint(i64 %35)
  tail call fastcc void @std.io.print_int(i64 256)
  tail call fastcc void @std.io.print_int(i64 -3)
  tail call fastcc void @std.io.print_int(i64 -2)
  tail call fastcc void @std.io.print_uint(i64 255)
  tail call fastcc void @std.io.print_int(i64 -5)
  tail call fastcc void @std.io.print_char()
  tail call fastcc void @std.io.print_int(i64 5)
  tail call fastcc void @std.io.print_float()
  tail call fastcc void @std.rt.panic({ ptr, i64 } { ptr @str.12, i64 19 })
  unreachable

if.end.i:                                         ; preds = %for.body.i
  %36 = icmp samesign ugt i32 %b.0.i, 200
  br i1 %36, label %for.end.i, label %for.next.thread.i

for.next.thread.i:                                ; preds = %if.end.i
  %37 = add i32 %sum.0.i, %b.0.i
  br label %for.increment.i
}

attributes #0 = { nofree nounwind }
attributes #1 = { nofree }
attributes #2 = { cold }
attributes #3 = { noreturn }
