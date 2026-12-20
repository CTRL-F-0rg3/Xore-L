; ModuleID = 'xore.linked'
source_filename = "xore.linked"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%main.Counter = type { i32, i32 }

@str = private unnamed_addr constant [5 x i8] c"zero\00"
@str.1 = private unnamed_addr constant [6 x i8] c"small\00"
@str.2 = private unnamed_addr constant [7 x i8] c"medium\00"
@str.3 = private unnamed_addr constant [9 x i8] c"negative\00"
@str.4 = private unnamed_addr constant [6 x i8] c"large\00"
@str.5 = private unnamed_addr constant [29 x i8] c"`requires` of `isqrt` failed\00"
@str.6 = private unnamed_addr constant [28 x i8] c"`ensures` of `isqrt` failed\00"
@str.7 = private unnamed_addr constant [12 x i8] c"not a digit\00"
@str.8 = private unnamed_addr constant [3 x i8] c", \00"
@str.9 = private unnamed_addr constant [5 x i8] c"xore\00"
@str.10 = private unnamed_addr constant [6 x i8] c"Hello\00"
@str.11 = private unnamed_addr constant [6 x i8] c"Siema\00"
@str.12 = private unnamed_addr constant [20 x i8] c"index out of bounds\00"
@str.13 = private unnamed_addr constant [26 x i8] c"attempt to divide by zero\00"
@str.14 = private unnamed_addr constant [32 x i8] c"attempt to divide with overflow\00"
@str.15 = private unnamed_addr constant [5 x i8] c"%.*s\00"
@str.1.16 = private unnamed_addr constant [5 x i8] c"%lld\00"
@str.2.17 = private unnamed_addr constant [5 x i8] c"%llu\00"
@str.3.18 = private unnamed_addr constant [5 x i8] c"%.1f\00"
@str.4.19 = private unnamed_addr constant [6 x i8] c"%.15g\00"
@str.5.20 = private unnamed_addr constant [5 x i8] c"true\00"
@str.6.21 = private unnamed_addr constant [6 x i8] c"false\00"
@str.34 = private unnamed_addr constant [8 x i8] c"panic: \00"
@str.1.35 = private unnamed_addr constant [2 x i8] c"\0A\00"
@str.2.36 = private unnamed_addr constant [8 x i8] c"error: \00"
@str.37 = private unnamed_addr constant [5 x i8] c"%lld\00"
@str.1.38 = private unnamed_addr constant [5 x i8] c"%llu\00"
@str.2.39 = private unnamed_addr constant [5 x i8] c"%.1f\00"
@str.3.40 = private unnamed_addr constant [6 x i8] c"%.15g\00"
@str.4.41 = private unnamed_addr constant [5 x i8] c"true\00"
@str.5.42 = private unnamed_addr constant [6 x i8] c"false\00"
@str.6.43 = private unnamed_addr constant [3 x i8] c"%c\00"
@str.7.44 = private unnamed_addr constant [5 x i8] c"%c%c\00"
@str.8.45 = private unnamed_addr constant [7 x i8] c"%c%c%c\00"
@str.9.46 = private unnamed_addr constant [9 x i8] c"%c%c%c%c\00"
@xore.argc = internal global i32 0
@xore.argv = internal global ptr null

define internal { ptr, i64 } @main.classify(i32 %0) {
entry:
  %n = alloca i32, align 4
  %x = alloca i32, align 4
  %result = alloca { ptr, i64 }, align 8
  %return = alloca { ptr, i64 }, align 8
  store i32 %0, ptr %n, align 4
  br label %body

success:                                          ; preds = %match.end
  %1 = load { ptr, i64 }, ptr %result, align 8
  store { ptr, i64 } %1, ptr %return, align 8
  br label %exit

exit:                                             ; preds = %success
  %2 = load { ptr, i64 }, ptr %return, align 8
  ret { ptr, i64 } %2

body:                                             ; preds = %entry
  %3 = load i32, ptr %n, align 4
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %pattern.ok, label %match.next

match.end:                                        ; preds = %match.next9, %match.body, %pattern.ok8, %pattern.matched, %pattern.ok
  %5 = phi { ptr, i64 } [ { ptr @str, i64 4 }, %pattern.ok ], [ { ptr @str.1, i64 5 }, %pattern.matched ], [ { ptr @str.2, i64 6 }, %pattern.ok8 ], [ { ptr @str.3, i64 8 }, %match.body ], [ { ptr @str.4, i64 5 }, %match.next9 ]
  store { ptr, i64 } %5, ptr %result, align 8
  br label %success

match.next:                                       ; preds = %body
  %6 = load i32, ptr %n, align 4
  %7 = icmp eq i32 %6, 1
  br i1 %7, label %pattern.ok2, label %pattern.or

pattern.ok:                                       ; preds = %body
  br label %match.end

match.next1:                                      ; preds = %pattern.or5
  %8 = load i32, ptr %n, align 4
  %9 = icmp sge i32 %8, 4
  %10 = icmp sle i32 %8, 9
  %11 = and i1 %9, %10
  br i1 %11, label %pattern.ok8, label %match.next7

pattern.matched:                                  ; preds = %pattern.ok6, %pattern.ok4, %pattern.ok2
  br label %match.end

pattern.or:                                       ; preds = %match.next
  %12 = load i32, ptr %n, align 4
  %13 = icmp eq i32 %12, 2
  br i1 %13, label %pattern.ok4, label %pattern.or3

pattern.ok2:                                      ; preds = %match.next
  br label %pattern.matched

pattern.or3:                                      ; preds = %pattern.or
  %14 = load i32, ptr %n, align 4
  %15 = icmp eq i32 %14, 3
  br i1 %15, label %pattern.ok6, label %pattern.or5

pattern.ok4:                                      ; preds = %pattern.or
  br label %pattern.matched

pattern.or5:                                      ; preds = %pattern.or3
  br label %match.next1

pattern.ok6:                                      ; preds = %pattern.or3
  br label %pattern.matched

match.next7:                                      ; preds = %match.next1
  %16 = load i32, ptr %n, align 4
  store i32 %16, ptr %x, align 4
  %17 = load i32, ptr %x, align 4
  %18 = icmp slt i32 %17, 0
  br i1 %18, label %match.body, label %match.next9

pattern.ok8:                                      ; preds = %match.next1
  br label %match.end

match.next9:                                      ; preds = %match.next7
  br label %match.end

match.body:                                       ; preds = %match.next7
  br label %match.end

match.next10:                                     ; No predecessors!
  unreachable
}

define internal i32 @main.clamp(i32 %0, i32 %1, i32 %2) {
entry:
  %v = alloca i32, align 4
  %lo = alloca i32, align 4
  %hi = alloca i32, align 4
  %result = alloca i32, align 4
  %return = alloca i32, align 4
  store i32 %0, ptr %v, align 4
  store i32 %1, ptr %lo, align 4
  store i32 %2, ptr %hi, align 4
  br label %body

success:                                          ; preds = %if.end3, %if.then1, %if.then
  %3 = load i32, ptr %result, align 4
  store i32 %3, ptr %return, align 4
  br label %exit

exit:                                             ; preds = %success
  %4 = load i32, ptr %return, align 4
  ret i32 %4

body:                                             ; preds = %entry
  %5 = load i32, ptr %v, align 4
  %6 = load i32, ptr %lo, align 4
  %7 = icmp slt i32 %5, %6
  br i1 %7, label %if.then, label %if.else

if.then:                                          ; preds = %body
  %8 = load i32, ptr %lo, align 4
  store i32 %8, ptr %result, align 4
  br label %success

if.else:                                          ; preds = %body
  br label %if.end

if.end:                                           ; preds = %if.else
  %9 = load i32, ptr %v, align 4
  %10 = load i32, ptr %hi, align 4
  %11 = icmp sgt i32 %9, %10
  br i1 %11, label %if.then1, label %if.else2

if.then1:                                         ; preds = %if.end
  %12 = load i32, ptr %hi, align 4
  store i32 %12, ptr %result, align 4
  br label %success

if.else2:                                         ; preds = %if.end
  br label %if.end3

if.end3:                                          ; preds = %if.else2
  %13 = load i32, ptr %v, align 4
  store i32 %13, ptr %result, align 4
  br label %success
}

define internal i64 @main.isqrt(i64 %0) {
entry:
  %n = alloca i64, align 8
  %r = alloca i64, align 8
  %r1 = alloca i64, align 8
  %result = alloca i64, align 8
  %return = alloca i64, align 8
  store i64 %0, ptr %n, align 4
  br label %body

success:                                          ; preds = %while.end
  %1 = load i64, ptr %result, align 4
  store i64 %1, ptr %r, align 4
  %2 = load i64, ptr %r, align 4
  %3 = load i64, ptr %r, align 4
  %4 = mul i64 %2, %3
  %5 = load i64, ptr %n, align 4
  %6 = icmp sle i64 %4, %5
  br i1 %6, label %and.right, label %and.end

exit:                                             ; preds = %assert.ok2
  %7 = load i64, ptr %return, align 4
  ret i64 %7

body:                                             ; preds = %entry
  %8 = load i64, ptr %n, align 4
  %9 = icmp sge i64 %8, 0
  br i1 %9, label %assert.ok, label %assert.fail

assert.ok:                                        ; preds = %body
  store i64 0, ptr %r1, align 4
  br label %while.check

assert.fail:                                      ; preds = %body
  call void @std.rt.panic({ ptr, i64 } { ptr @str.5, i64 28 })
  unreachable

while.check:                                      ; preds = %while.body, %assert.ok
  %10 = load i64, ptr %r1, align 4
  %11 = add i64 %10, 1
  %12 = load i64, ptr %r1, align 4
  %13 = add i64 %12, 1
  %14 = mul i64 %11, %13
  %15 = load i64, ptr %n, align 4
  %16 = icmp sle i64 %14, %15
  br i1 %16, label %while.body, label %while.end

while.body:                                       ; preds = %while.check
  %17 = load i64, ptr %r1, align 4
  %18 = add i64 %17, 1
  store i64 %18, ptr %r1, align 4
  br label %while.check

while.end:                                        ; preds = %while.check
  %19 = load i64, ptr %r1, align 4
  store i64 %19, ptr %result, align 4
  br label %success

and.right:                                        ; preds = %success
  %20 = load i64, ptr %r, align 4
  %21 = add i64 %20, 1
  %22 = load i64, ptr %r, align 4
  %23 = add i64 %22, 1
  %24 = mul i64 %21, %23
  %25 = load i64, ptr %n, align 4
  %26 = icmp sgt i64 %24, %25
  br label %and.end

and.end:                                          ; preds = %and.right, %success
  %27 = phi i1 [ false, %success ], [ %26, %and.right ]
  br i1 %27, label %assert.ok2, label %assert.fail3

assert.ok2:                                       ; preds = %and.end
  store i64 %1, ptr %return, align 4
  br label %exit

assert.fail3:                                     ; preds = %and.end
  call void @std.rt.panic({ ptr, i64 } { ptr @str.6, i64 27 })
  unreachable
}

define internal { i1, i8, { ptr, i64 } } @main.parse_digit(i32 %0) {
entry:
  %c = alloca i32, align 4
  %result = alloca i8, align 1
  %return = alloca { i1, i8, { ptr, i64 } }, align 8
  store i32 %0, ptr %c, align 4
  br label %body

success:                                          ; preds = %if.end
  %1 = load i8, ptr %result, align 1
  %2 = insertvalue { i1, i8, { ptr, i64 } } { i1 false, i8 poison, { ptr, i64 } poison }, i8 %1, 1
  store { i1, i8, { ptr, i64 } } %2, ptr %return, align 8
  br label %exit

exit:                                             ; preds = %success, %if.then
  %3 = load { i1, i8, { ptr, i64 } }, ptr %return, align 8
  ret { i1, i8, { ptr, i64 } } %3

body:                                             ; preds = %entry
  %4 = load i32, ptr %c, align 4
  %5 = icmp ult i32 %4, 48
  br i1 %5, label %or.end, label %or.right

or.right:                                         ; preds = %body
  %6 = load i32, ptr %c, align 4
  %7 = icmp ugt i32 %6, 57
  br label %or.end

or.end:                                           ; preds = %or.right, %body
  %8 = phi i1 [ true, %body ], [ %7, %or.right ]
  br i1 %8, label %if.then, label %if.else

if.then:                                          ; preds = %or.end
  store { i1, i8, { ptr, i64 } } { i1 true, i8 poison, { ptr, i64 } { ptr @str.7, i64 11 } }, ptr %return, align 8
  br label %exit

if.else:                                          ; preds = %or.end
  br label %if.end

if.end:                                           ; preds = %if.else
  %9 = load i32, ptr %c, align 4
  %10 = trunc i32 %9 to i8
  %11 = sub i8 %10, 48
  store i8 %11, ptr %result, align 1
  br label %success
}

define internal i8 @main.digit_or_zero(i32 %0) {
entry:
  %c = alloca i32, align 4
  %d = alloca i8, align 1
  %result = alloca i8, align 1
  %return = alloca i8, align 1
  store i32 %0, ptr %c, align 4
  br label %body

success:                                          ; preds = %where.ok, %where.else
  %1 = load i8, ptr %result, align 1
  store i8 %1, ptr %return, align 1
  br label %exit

exit:                                             ; preds = %success
  %2 = load i8, ptr %return, align 1
  ret i8 %2

body:                                             ; preds = %entry
  %3 = load i32, ptr %c, align 4
  %4 = call { i1, i8, { ptr, i64 } } @main.parse_digit(i32 %3)
  %5 = extractvalue { i1, i8, { ptr, i64 } } %4, 0
  br i1 %5, label %where.else, label %where.ok

where.else:                                       ; preds = %body
  store i8 0, ptr %result, align 1
  br label %success

where.ok:                                         ; preds = %body
  %6 = extractvalue { i1, i8, { ptr, i64 } } %4, 1
  store i8 %6, ptr %d, align 1
  %7 = load i8, ptr %d, align 1
  %8 = mul i8 %7, 2
  store i8 %8, ptr %result, align 1
  br label %success
}

define internal void @main.greet({ ptr, i64 } %0, { ptr, i64 } %1) {
entry:
  %name = alloca { ptr, i64 }, align 8
  %greeting = alloca { ptr, i64 }, align 8
  %result = alloca {}, align 8
  store { ptr, i64 } %0, ptr %name, align 8
  store { ptr, i64 } %1, ptr %greeting, align 8
  br label %body

success:                                          ; preds = %body
  %2 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %3 = load { ptr, i64 }, ptr %greeting, align 8
  call void @std.io.write_str({ ptr, i64 } %3)
  call void @std.io.write_str({ ptr, i64 } { ptr @str.8, i64 2 })
  %4 = load { ptr, i64 }, ptr %name, align 8
  call void @std.io.print_str({ ptr, i64 } %4)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

define internal i32 @main.main() {
entry:
  %new1 = alloca %main.Counter, align 8
  %new = alloca %main.Counter, align 8
  %counter = alloca %main.Counter, align 8
  %grid = alloca [2 x [3 x i32]], align 4
  %sum = alloca i32, align 4
  %b = alloca i32, align 4
  %byte = alloca i8, align 1
  %items = alloca [3 x i32], align 4
  %index = alloca i64, align 8
  %result = alloca i32, align 4
  %return = alloca i32, align 4
  br label %body

success:                                          ; preds = %assert.ok21
  %0 = load i32, ptr %result, align 4
  store i32 %0, ptr %return, align 4
  br label %exit

exit:                                             ; preds = %success
  %1 = load i32, ptr %return, align 4
  ret i32 %1

body:                                             ; preds = %entry
  %2 = call { ptr, i64 } @main.classify(i32 0)
  call void @std.io.print_str({ ptr, i64 } %2)
  %3 = call { ptr, i64 } @main.classify(i32 2)
  call void @std.io.print_str({ ptr, i64 } %3)
  %4 = call { ptr, i64 } @main.classify(i32 7)
  call void @std.io.print_str({ ptr, i64 } %4)
  %5 = call { ptr, i64 } @main.classify(i32 -4)
  call void @std.io.print_str({ ptr, i64 } %5)
  %6 = call { ptr, i64 } @main.classify(i32 100)
  call void @std.io.print_str({ ptr, i64 } %6)
  %7 = call i32 @main.clamp(i32 15, i32 0, i32 10)
  %8 = sext i32 %7 to i64
  call void @std.io.print_int(i64 %8)
  %9 = call i64 @main.isqrt(i64 99)
  call void @std.io.print_int(i64 %9)
  %10 = call i8 @main.digit_or_zero(i32 55)
  %11 = zext i8 %10 to i64
  call void @std.io.print_uint(i64 %11)
  %12 = call i8 @main.digit_or_zero(i32 120)
  %13 = zext i8 %12 to i64
  call void @std.io.print_uint(i64 %13)
  call void @main.greet({ ptr, i64 } { ptr @str.9, i64 4 }, { ptr, i64 } { ptr @str.10, i64 5 })
  call void @main.greet({ ptr, i64 } { ptr @str.9, i64 4 }, { ptr, i64 } { ptr @str.11, i64 5 })
  %14 = call %main.Counter @main.Counter.new(i32 3)
  store %main.Counter %14, ptr %counter, align 4
  %15 = load %main.Counter, ptr %counter, align 4
  %16 = call %main.Counter @main.Counter.next(%main.Counter %15)
  %17 = call %main.Counter @main.Counter.next(%main.Counter %16)
  store %main.Counter %17, ptr %new, align 4
  call void @llvm.memmove.p0.p0.i64(ptr %counter, ptr %new, i64 ptrtoint (ptr getelementptr (%main.Counter, ptr null, i32 1) to i64), i1 false)
  %18 = getelementptr inbounds nuw %main.Counter, ptr %counter, i32 0, i32 1
  store i32 10, ptr %18, align 4
  %19 = load %main.Counter, ptr %counter, align 4
  %20 = call %main.Counter @main.Counter.next(%main.Counter %19)
  store %main.Counter %20, ptr %new1, align 4
  call void @llvm.memmove.p0.p0.i64(ptr %counter, ptr %new1, i64 ptrtoint (ptr getelementptr (%main.Counter, ptr null, i32 1) to i64), i1 false)
  %21 = getelementptr inbounds nuw %main.Counter, ptr %counter, i32 0, i32 0
  %22 = load i32, ptr %21, align 4
  %23 = sext i32 %22 to i64
  call void @std.io.print_int(i64 %23)
  call void @llvm.memset.p0.i64(ptr %grid, i8 0, i64 ptrtoint (ptr getelementptr ([2 x [3 x i32]], ptr null, i32 1) to i64), i1 false)
  br i1 true, label %assert.ok, label %assert.fail

assert.ok:                                        ; preds = %body
  %24 = getelementptr inbounds [2 x [3 x i32]], ptr %grid, i64 0, i64 1
  br i1 true, label %assert.ok2, label %assert.fail3

assert.fail:                                      ; preds = %body
  call void @std.rt.panic({ ptr, i64 } { ptr @str.12, i64 19 })
  unreachable

assert.ok2:                                       ; preds = %assert.ok
  %25 = getelementptr inbounds [3 x i32], ptr %24, i64 0, i64 2
  store i32 42, ptr %25, align 4
  br i1 true, label %assert.ok4, label %assert.fail5

assert.fail3:                                     ; preds = %assert.ok
  call void @std.rt.panic({ ptr, i64 } { ptr @str.12, i64 19 })
  unreachable

assert.ok4:                                       ; preds = %assert.ok2
  %26 = getelementptr inbounds [2 x [3 x i32]], ptr %grid, i64 0, i64 1
  br i1 true, label %assert.ok6, label %assert.fail7

assert.fail5:                                     ; preds = %assert.ok2
  call void @std.rt.panic({ ptr, i64 } { ptr @str.12, i64 19 })
  unreachable

assert.ok6:                                       ; preds = %assert.ok4
  %27 = getelementptr inbounds [3 x i32], ptr %26, i64 0, i64 2
  %28 = load i32, ptr %27, align 4
  %29 = sext i32 %28 to i64
  call void @std.io.print_int(i64 %29)
  store i32 0, ptr %sum, align 4
  store i32 0, ptr %b, align 4
  br label %for.check

assert.fail7:                                     ; preds = %assert.ok4
  call void @std.rt.panic({ ptr, i64 } { ptr @str.12, i64 19 })
  unreachable

for.check:                                        ; preds = %for.increment, %assert.ok6
  %30 = load i32, ptr %b, align 4
  %31 = icmp sle i32 %30, 255
  br i1 %31, label %for.body, label %for.end

for.body:                                         ; preds = %for.check
  %32 = load i32, ptr %b, align 4
  %33 = trunc i32 %32 to i8
  store i8 %33, ptr %byte, align 1
  %34 = load i8, ptr %byte, align 1
  br i1 true, label %assert.ok8, label %assert.fail9

for.next:                                         ; preds = %if.end12, %if.then
  %35 = load i32, ptr %b, align 4
  %36 = icmp eq i32 %35, 255
  br i1 %36, label %for.end, label %for.increment

for.increment:                                    ; preds = %for.next
  %37 = add i32 %35, 1
  store i32 %37, ptr %b, align 4
  br label %for.check

for.end:                                          ; preds = %for.next, %if.then10, %for.check
  %38 = load i32, ptr %sum, align 4
  %39 = zext i32 %38 to i64
  call void @std.io.print_uint(i64 %39)
  call void @std.io.print_int(i64 256)
  br i1 true, label %assert.ok13, label %assert.fail14

assert.ok8:                                       ; preds = %for.body
  %40 = urem i8 %34, 2
  %41 = icmp eq i8 %40, 0
  br i1 %41, label %if.then, label %if.else

assert.fail9:                                     ; preds = %for.body
  call void @std.rt.panic({ ptr, i64 } { ptr @str.13, i64 25 })
  unreachable

if.then:                                          ; preds = %assert.ok8
  br label %for.next

if.else:                                          ; preds = %assert.ok8
  br label %if.end

if.end:                                           ; preds = %if.else
  %42 = load i8, ptr %byte, align 1
  %43 = icmp ugt i8 %42, -56
  br i1 %43, label %if.then10, label %if.else11

if.then10:                                        ; preds = %if.end
  br label %for.end

if.else11:                                        ; preds = %if.end
  br label %if.end12

if.end12:                                         ; preds = %if.else11
  %44 = load i8, ptr %byte, align 1
  %45 = zext i8 %44 to i32
  %46 = load i32, ptr %sum, align 4
  %47 = add i32 %46, %45
  store i32 %47, ptr %sum, align 4
  br label %for.next

assert.ok13:                                      ; preds = %for.end
  br i1 true, label %assert.ok15, label %assert.fail16

assert.fail14:                                    ; preds = %for.end
  call void @std.rt.panic({ ptr, i64 } { ptr @str.13, i64 25 })
  unreachable

assert.ok15:                                      ; preds = %assert.ok13
  call void @std.io.print_int(i64 -3)
  br i1 true, label %assert.ok17, label %assert.fail18

assert.fail16:                                    ; preds = %assert.ok13
  call void @std.rt.panic({ ptr, i64 } { ptr @str.14, i64 31 })
  unreachable

assert.ok17:                                      ; preds = %assert.ok15
  br i1 true, label %assert.ok19, label %assert.fail20

assert.fail18:                                    ; preds = %assert.ok15
  call void @std.rt.panic({ ptr, i64 } { ptr @str.13, i64 25 })
  unreachable

assert.ok19:                                      ; preds = %assert.ok17
  call void @std.io.print_int(i64 -2)
  %48 = call i8 @llvm.fptoui.sat.i8.f64(double 3.007000e+02)
  %49 = zext i8 %48 to i64
  call void @std.io.print_uint(i64 %49)
  %50 = call i32 @llvm.fptosi.sat.i32.f64(double -5.500000e+00)
  %51 = sext i32 %50 to i64
  call void @std.io.print_int(i64 %51)
  call void @std.io.print_char(i32 65)
  %52 = call i32 @main.clamp(i32 10, i32 0, i32 5)
  %53 = sext i32 %52 to i64
  call void @std.io.print_int(i64 %53)
  %54 = call double @llvm.powi.f64.i32(double 2.000000e+00, i32 -2)
  call void @std.io.print_float(double %54)
  %55 = getelementptr inbounds [3 x i32], ptr %items, i64 0, i64 0
  store i32 1, ptr %55, align 4
  %56 = getelementptr inbounds [3 x i32], ptr %items, i64 0, i64 1
  store i32 2, ptr %56, align 4
  %57 = getelementptr inbounds [3 x i32], ptr %items, i64 0, i64 2
  store i32 3, ptr %57, align 4
  store i64 3, ptr %index, align 4
  %58 = load i64, ptr %index, align 4
  %59 = icmp ult i64 %58, 3
  br i1 %59, label %assert.ok21, label %assert.fail22

assert.fail20:                                    ; preds = %assert.ok17
  call void @std.rt.panic({ ptr, i64 } { ptr @str.14, i64 31 })
  unreachable

assert.ok21:                                      ; preds = %assert.ok19
  %60 = getelementptr inbounds [3 x i32], ptr %items, i64 0, i64 %58
  %61 = load i32, ptr %60, align 4
  %62 = sext i32 %61 to i64
  call void @std.io.print_int(i64 %62)
  store i32 0, ptr %result, align 4
  br label %success

assert.fail22:                                    ; preds = %assert.ok19
  call void @std.rt.panic({ ptr, i64 } { ptr @str.12, i64 19 })
  unreachable
}

define internal %main.Counter @main.Counter.new(i32 %0) {
entry:
  %step = alloca i32, align 4
  %result = alloca %main.Counter, align 8
  %return = alloca %main.Counter, align 8
  store i32 %0, ptr %step, align 4
  br label %body

success:                                          ; preds = %body
  %1 = load %main.Counter, ptr %result, align 4
  store %main.Counter %1, ptr %return, align 4
  br label %exit

exit:                                             ; preds = %success
  %2 = load %main.Counter, ptr %return, align 4
  ret %main.Counter %2

body:                                             ; preds = %entry
  %3 = load i32, ptr %step, align 4
  %4 = insertvalue %main.Counter { i32 0, i32 poison }, i32 %3, 1
  store %main.Counter %4, ptr %result, align 4
  br label %success
}

define internal %main.Counter @main.Counter.next(%main.Counter %0) {
entry:
  %self = alloca %main.Counter, align 8
  %_base = alloca %main.Counter, align 8
  %result = alloca %main.Counter, align 8
  %return = alloca %main.Counter, align 8
  store %main.Counter %0, ptr %self, align 4
  br label %body

success:                                          ; preds = %body
  %1 = load %main.Counter, ptr %result, align 4
  store %main.Counter %1, ptr %return, align 4
  br label %exit

exit:                                             ; preds = %success
  %2 = load %main.Counter, ptr %return, align 4
  ret %main.Counter %2

body:                                             ; preds = %entry
  call void @llvm.memmove.p0.p0.i64(ptr %_base, ptr %self, i64 ptrtoint (ptr getelementptr (%main.Counter, ptr null, i32 1) to i64), i1 false)
  %3 = getelementptr inbounds nuw %main.Counter, ptr %self, i32 0, i32 0
  %4 = load i32, ptr %3, align 4
  %5 = getelementptr inbounds nuw %main.Counter, ptr %self, i32 0, i32 1
  %6 = load i32, ptr %5, align 4
  %7 = add i32 %4, %6
  %8 = insertvalue %main.Counter poison, i32 %7, 0
  %9 = getelementptr inbounds nuw %main.Counter, ptr %_base, i32 0, i32 1
  %10 = load i32, ptr %9, align 4
  %11 = insertvalue %main.Counter %8, i32 %10, 1
  store %main.Counter %11, ptr %result, align 4
  br label %success
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.fptoui.sat.i8.f64(double) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fptosi.sat.i32.f64(double) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.powi.f64.i32(double, i32) #2

define internal void @std.io.write_str({ ptr, i64 } %0) {
entry:
  %text = alloca { ptr, i64 }, align 8
  %result = alloca {}, align 8
  store { ptr, i64 } %0, ptr %text, align 8
  br label %body

success:                                          ; preds = %body
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load { ptr, i64 }, ptr %text, align 8
  %3 = extractvalue { ptr, i64 } %2, 1
  %4 = trunc i64 %3 to i32
  %5 = load { ptr, i64 }, ptr %text, align 8
  %6 = extractvalue { ptr, i64 } %5, 0
  %7 = call i32 (ptr, ...) @printf(ptr @str.15, i32 %4, ptr %6)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

declare i32 @printf(ptr, ...)

define internal void @std.io.write_int(i64 %0) {
entry:
  %value = alloca i64, align 8
  %result = alloca {}, align 8
  store i64 %0, ptr %value, align 4
  br label %body

success:                                          ; preds = %body
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load i64, ptr %value, align 4
  %3 = call i32 (ptr, ...) @printf(ptr @str.1.16, i64 %2)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

define internal void @std.io.write_uint(i64 %0) {
entry:
  %value = alloca i64, align 8
  %result = alloca {}, align 8
  store i64 %0, ptr %value, align 4
  br label %body

success:                                          ; preds = %body
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load i64, ptr %value, align 4
  %3 = call i32 (ptr, ...) @printf(ptr @str.2.17, i64 %2)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

define internal void @std.io.write_float(double %0) {
entry:
  %value = alloca double, align 8
  %is_whole = alloca i1, align 1
  %result = alloca {}, align 8
  store double %0, ptr %value, align 8
  br label %body

success:                                          ; preds = %if.end
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load double, ptr %value, align 8
  %3 = load double, ptr %value, align 8
  %4 = call i64 @llvm.fptosi.sat.i64.f64(double %3)
  %5 = sitofp i64 %4 to double
  %6 = fcmp oeq double %2, %5
  store i1 %6, ptr %is_whole, align 1
  %7 = load i1, ptr %is_whole, align 1
  br i1 %7, label %and.right, label %and.end

and.right:                                        ; preds = %body
  %8 = load double, ptr %value, align 8
  %9 = fcmp olt double %8, 1.000000e+15
  br label %and.end

and.end:                                          ; preds = %and.right, %body
  %10 = phi i1 [ false, %body ], [ %9, %and.right ]
  br i1 %10, label %and.right1, label %and.end2

and.right1:                                       ; preds = %and.end
  %11 = load double, ptr %value, align 8
  %12 = fcmp ogt double %11, -1.000000e+15
  br label %and.end2

and.end2:                                         ; preds = %and.right1, %and.end
  %13 = phi i1 [ false, %and.end ], [ %12, %and.right1 ]
  br i1 %13, label %if.then, label %if.else

if.then:                                          ; preds = %and.end2
  %14 = load double, ptr %value, align 8
  %15 = call i32 (ptr, ...) @printf(ptr @str.3.18, double %14)
  br label %if.end

if.else:                                          ; preds = %and.end2
  %16 = load double, ptr %value, align 8
  %17 = call i32 (ptr, ...) @printf(ptr @str.4.19, double %16)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fptosi.sat.i64.f64(double) #2

define internal void @std.io.write_bool(i1 %0) {
entry:
  %value = alloca i1, align 1
  %result = alloca {}, align 8
  store i1 %0, ptr %value, align 1
  br label %body

success:                                          ; preds = %if.end
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load i1, ptr %value, align 1
  br i1 %2, label %if.then, label %if.else

if.then:                                          ; preds = %body
  call void @std.io.write_str({ ptr, i64 } { ptr @str.5.20, i64 4 })
  br label %if.end

if.else:                                          ; preds = %body
  call void @std.io.write_str({ ptr, i64 } { ptr @str.6.21, i64 5 })
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

define internal void @std.io.write_char(i32 %0) {
entry:
  %c = alloca i32, align 4
  %code = alloca i32, align 4
  %result = alloca {}, align 8
  store i32 %0, ptr %c, align 4
  br label %body

success:                                          ; preds = %if.end
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load i32, ptr %c, align 4
  store i32 %2, ptr %code, align 4
  %3 = load i32, ptr %code, align 4
  %4 = icmp ult i32 %3, 128
  br i1 %4, label %if.then, label %if.else

if.then:                                          ; preds = %body
  %5 = load i32, ptr %code, align 4
  %6 = call i32 @putchar(i32 %5)
  br label %if.end

if.else:                                          ; preds = %body
  %7 = load i32, ptr %code, align 4
  %8 = icmp ult i32 %7, 2048
  br i1 %8, label %if.then1, label %if.else2

if.end:                                           ; preds = %if.end3, %if.then
  store {} zeroinitializer, ptr %result, align 1
  br label %success

if.then1:                                         ; preds = %if.else
  %9 = load i32, ptr %code, align 4
  %10 = lshr i32 %9, 6
  %11 = or i32 192, %10
  %12 = call i32 @putchar(i32 %11)
  %13 = load i32, ptr %code, align 4
  %14 = and i32 %13, 63
  %15 = or i32 128, %14
  %16 = call i32 @putchar(i32 %15)
  br label %if.end3

if.else2:                                         ; preds = %if.else
  %17 = load i32, ptr %code, align 4
  %18 = icmp ult i32 %17, 65536
  br i1 %18, label %if.then4, label %if.else5

if.end3:                                          ; preds = %if.end6, %if.then1
  br label %if.end

if.then4:                                         ; preds = %if.else2
  %19 = load i32, ptr %code, align 4
  %20 = lshr i32 %19, 12
  %21 = or i32 224, %20
  %22 = call i32 @putchar(i32 %21)
  %23 = load i32, ptr %code, align 4
  %24 = lshr i32 %23, 6
  %25 = and i32 %24, 63
  %26 = or i32 128, %25
  %27 = call i32 @putchar(i32 %26)
  %28 = load i32, ptr %code, align 4
  %29 = and i32 %28, 63
  %30 = or i32 128, %29
  %31 = call i32 @putchar(i32 %30)
  br label %if.end6

if.else5:                                         ; preds = %if.else2
  %32 = load i32, ptr %code, align 4
  %33 = lshr i32 %32, 18
  %34 = or i32 240, %33
  %35 = call i32 @putchar(i32 %34)
  %36 = load i32, ptr %code, align 4
  %37 = lshr i32 %36, 12
  %38 = and i32 %37, 63
  %39 = or i32 128, %38
  %40 = call i32 @putchar(i32 %39)
  %41 = load i32, ptr %code, align 4
  %42 = lshr i32 %41, 6
  %43 = and i32 %42, 63
  %44 = or i32 128, %43
  %45 = call i32 @putchar(i32 %44)
  %46 = load i32, ptr %code, align 4
  %47 = and i32 %46, 63
  %48 = or i32 128, %47
  %49 = call i32 @putchar(i32 %48)
  br label %if.end6

if.end6:                                          ; preds = %if.else5, %if.then4
  br label %if.end3
}

declare i32 @putchar(i32)

define internal void @std.io.print_str({ ptr, i64 } %0) {
entry:
  %text = alloca { ptr, i64 }, align 8
  %result = alloca {}, align 8
  store { ptr, i64 } %0, ptr %text, align 8
  br label %body

success:                                          ; preds = %body
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load { ptr, i64 }, ptr %text, align 8
  call void @std.io.write_str({ ptr, i64 } %2)
  %3 = call i32 @putchar(i32 10)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

define internal void @std.io.print_int(i64 %0) {
entry:
  %value = alloca i64, align 8
  %result = alloca {}, align 8
  store i64 %0, ptr %value, align 4
  br label %body

success:                                          ; preds = %body
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load i64, ptr %value, align 4
  call void @std.io.write_int(i64 %2)
  %3 = call i32 @putchar(i32 10)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

define internal void @std.io.print_uint(i64 %0) {
entry:
  %value = alloca i64, align 8
  %result = alloca {}, align 8
  store i64 %0, ptr %value, align 4
  br label %body

success:                                          ; preds = %body
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load i64, ptr %value, align 4
  call void @std.io.write_uint(i64 %2)
  %3 = call i32 @putchar(i32 10)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

define internal void @std.io.print_float(double %0) {
entry:
  %value = alloca double, align 8
  %result = alloca {}, align 8
  store double %0, ptr %value, align 8
  br label %body

success:                                          ; preds = %body
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load double, ptr %value, align 8
  call void @std.io.write_float(double %2)
  %3 = call i32 @putchar(i32 10)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

define internal void @std.io.print_bool(i1 %0) {
entry:
  %value = alloca i1, align 1
  %result = alloca {}, align 8
  store i1 %0, ptr %value, align 1
  br label %body

success:                                          ; preds = %body
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load i1, ptr %value, align 1
  call void @std.io.write_bool(i1 %2)
  %3 = call i32 @putchar(i32 10)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

define internal void @std.io.print_char(i32 %0) {
entry:
  %c = alloca i32, align 4
  %result = alloca {}, align 8
  store i32 %0, ptr %c, align 4
  br label %body

success:                                          ; preds = %body
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load i32, ptr %c, align 4
  call void @std.io.write_char(i32 %2)
  %3 = call i32 @putchar(i32 10)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

define internal void @std.rt.write_error({ ptr, i64 } %0) {
entry:
  %text = alloca { ptr, i64 }, align 8
  %result = alloca {}, align 8
  store { ptr, i64 } %0, ptr %text, align 8
  br label %body

success:                                          ; preds = %body
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = load { ptr, i64 }, ptr %text, align 8
  %3 = extractvalue { ptr, i64 } %2, 0
  %4 = load { ptr, i64 }, ptr %text, align 8
  %5 = extractvalue { ptr, i64 } %4, 1
  %6 = call i64 @write(i32 2, ptr %3, i64 %5)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

declare i64 @write(i32, ptr, i64)

define internal void @std.rt.panic({ ptr, i64 } %0) {
entry:
  %message = alloca { ptr, i64 }, align 8
  %result = alloca {}, align 8
  store { ptr, i64 } %0, ptr %message, align 8
  br label %body

success:                                          ; preds = %body
  %1 = load {}, ptr %result, align 1
  br label %exit

exit:                                             ; preds = %success
  ret void

body:                                             ; preds = %entry
  %2 = call i32 @fflush(i64 0)
  call void @std.rt.write_error({ ptr, i64 } { ptr @str.34, i64 7 })
  %3 = load { ptr, i64 }, ptr %message, align 8
  call void @std.rt.write_error({ ptr, i64 } %3)
  call void @std.rt.write_error({ ptr, i64 } { ptr @str.1.35, i64 1 })
  call void @exit(i32 101)
  store {} zeroinitializer, ptr %result, align 1
  br label %success
}

declare i32 @fflush(i64)

declare void @exit(i32)

define internal i32 @std.rt.main_failed({ ptr, i64 } %0) {
entry:
  %message = alloca { ptr, i64 }, align 8
  %result = alloca i32, align 4
  %return = alloca i32, align 4
  store { ptr, i64 } %0, ptr %message, align 8
  br label %body

success:                                          ; preds = %body
  %1 = load i32, ptr %result, align 4
  store i32 %1, ptr %return, align 4
  br label %exit

exit:                                             ; preds = %success
  %2 = load i32, ptr %return, align 4
  ret i32 %2

body:                                             ; preds = %entry
  %3 = call i32 @fflush(i64 0)
  call void @std.rt.write_error({ ptr, i64 } { ptr @str.2.36, i64 7 })
  %4 = load { ptr, i64 }, ptr %message, align 8
  call void @std.rt.write_error({ ptr, i64 } %4)
  call void @std.rt.write_error({ ptr, i64 } { ptr @str.1.35, i64 1 })
  store i32 1, ptr %result, align 4
  br label %success
}

define internal { ptr, i64 } @std.fmt.int_text(i64 %0) {
entry:
  %value = alloca i64, align 8
  %buffer = alloca i64, align 8
  %result = alloca { ptr, i64 }, align 8
  %return = alloca { ptr, i64 }, align 8
  store i64 %0, ptr %value, align 4
  br label %body

success:                                          ; preds = %body
  %1 = load { ptr, i64 }, ptr %result, align 8
  store { ptr, i64 } %1, ptr %return, align 8
  br label %exit

exit:                                             ; preds = %success
  %2 = load { ptr, i64 }, ptr %return, align 8
  ret { ptr, i64 } %2

body:                                             ; preds = %entry
  %3 = call i64 @malloc(i64 40)
  store i64 %3, ptr %buffer, align 4
  %4 = load i64, ptr %buffer, align 4
  %5 = load i64, ptr %value, align 4
  %6 = call i32 (i64, i64, ptr, ...) @snprintf(i64 %4, i64 40, ptr @str.37, i64 %5)
  %7 = load i64, ptr %buffer, align 4
  %8 = call ptr @xore_pointer_text(i64 %7)
  %9 = call i64 @strlen(ptr %8)
  %10 = insertvalue { ptr, i64 } poison, ptr %8, 0
  %11 = insertvalue { ptr, i64 } %10, i64 %9, 1
  store { ptr, i64 } %11, ptr %result, align 8
  br label %success
}

declare i64 @malloc(i64)

declare i32 @snprintf(i64, i64, ptr, ...)

declare i64 @strlen(ptr)

define internal { ptr, i64 } @std.fmt.uint_text(i64 %0) {
entry:
  %value = alloca i64, align 8
  %buffer = alloca i64, align 8
  %result = alloca { ptr, i64 }, align 8
  %return = alloca { ptr, i64 }, align 8
  store i64 %0, ptr %value, align 4
  br label %body

success:                                          ; preds = %body
  %1 = load { ptr, i64 }, ptr %result, align 8
  store { ptr, i64 } %1, ptr %return, align 8
  br label %exit

exit:                                             ; preds = %success
  %2 = load { ptr, i64 }, ptr %return, align 8
  ret { ptr, i64 } %2

body:                                             ; preds = %entry
  %3 = call i64 @malloc(i64 40)
  store i64 %3, ptr %buffer, align 4
  %4 = load i64, ptr %buffer, align 4
  %5 = load i64, ptr %value, align 4
  %6 = call i32 (i64, i64, ptr, ...) @snprintf(i64 %4, i64 40, ptr @str.1.38, i64 %5)
  %7 = load i64, ptr %buffer, align 4
  %8 = call ptr @xore_pointer_text(i64 %7)
  %9 = call i64 @strlen(ptr %8)
  %10 = insertvalue { ptr, i64 } poison, ptr %8, 0
  %11 = insertvalue { ptr, i64 } %10, i64 %9, 1
  store { ptr, i64 } %11, ptr %result, align 8
  br label %success
}

define internal { ptr, i64 } @std.fmt.float_text(double %0) {
entry:
  %value = alloca double, align 8
  %buffer = alloca i64, align 8
  %is_whole = alloca i1, align 1
  %result = alloca { ptr, i64 }, align 8
  %return = alloca { ptr, i64 }, align 8
  store double %0, ptr %value, align 8
  br label %body

success:                                          ; preds = %if.end
  %1 = load { ptr, i64 }, ptr %result, align 8
  store { ptr, i64 } %1, ptr %return, align 8
  br label %exit

exit:                                             ; preds = %success
  %2 = load { ptr, i64 }, ptr %return, align 8
  ret { ptr, i64 } %2

body:                                             ; preds = %entry
  %3 = call i64 @malloc(i64 40)
  store i64 %3, ptr %buffer, align 4
  %4 = load double, ptr %value, align 8
  %5 = load double, ptr %value, align 8
  %6 = call i64 @llvm.fptosi.sat.i64.f64(double %5)
  %7 = sitofp i64 %6 to double
  %8 = fcmp oeq double %4, %7
  store i1 %8, ptr %is_whole, align 1
  %9 = load i1, ptr %is_whole, align 1
  br i1 %9, label %and.right, label %and.end

and.right:                                        ; preds = %body
  %10 = load double, ptr %value, align 8
  %11 = fcmp olt double %10, 1.000000e+15
  br label %and.end

and.end:                                          ; preds = %and.right, %body
  %12 = phi i1 [ false, %body ], [ %11, %and.right ]
  br i1 %12, label %and.right1, label %and.end2

and.right1:                                       ; preds = %and.end
  %13 = load double, ptr %value, align 8
  %14 = fcmp ogt double %13, -1.000000e+15
  br label %and.end2

and.end2:                                         ; preds = %and.right1, %and.end
  %15 = phi i1 [ false, %and.end ], [ %14, %and.right1 ]
  br i1 %15, label %if.then, label %if.else

if.then:                                          ; preds = %and.end2
  %16 = load i64, ptr %buffer, align 4
  %17 = load double, ptr %value, align 8
  %18 = call i32 (i64, i64, ptr, ...) @snprintf(i64 %16, i64 40, ptr @str.2.39, double %17)
  br label %if.end

if.else:                                          ; preds = %and.end2
  %19 = load i64, ptr %buffer, align 4
  %20 = load double, ptr %value, align 8
  %21 = call i32 (i64, i64, ptr, ...) @snprintf(i64 %19, i64 40, ptr @str.3.40, double %20)
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %22 = load i64, ptr %buffer, align 4
  %23 = call ptr @xore_pointer_text(i64 %22)
  %24 = call i64 @strlen(ptr %23)
  %25 = insertvalue { ptr, i64 } poison, ptr %23, 0
  %26 = insertvalue { ptr, i64 } %25, i64 %24, 1
  store { ptr, i64 } %26, ptr %result, align 8
  br label %success
}

define internal { ptr, i64 } @std.fmt.bool_text(i1 %0) {
entry:
  %value = alloca i1, align 1
  %result = alloca { ptr, i64 }, align 8
  %return = alloca { ptr, i64 }, align 8
  store i1 %0, ptr %value, align 1
  br label %body

success:                                          ; preds = %if.end
  %1 = load { ptr, i64 }, ptr %result, align 8
  store { ptr, i64 } %1, ptr %return, align 8
  br label %exit

exit:                                             ; preds = %success
  %2 = load { ptr, i64 }, ptr %return, align 8
  ret { ptr, i64 } %2

body:                                             ; preds = %entry
  %3 = load i1, ptr %value, align 1
  br i1 %3, label %if.then, label %if.else

if.then:                                          ; preds = %body
  br label %if.end

if.else:                                          ; preds = %body
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %4 = phi { ptr, i64 } [ { ptr @str.4.41, i64 4 }, %if.then ], [ { ptr @str.5.42, i64 5 }, %if.else ]
  store { ptr, i64 } %4, ptr %result, align 8
  br label %success
}

define internal { ptr, i64 } @std.fmt.char_text(i32 %0) {
entry:
  %c = alloca i32, align 4
  %code = alloca i32, align 4
  %buffer = alloca i64, align 8
  %result = alloca { ptr, i64 }, align 8
  %return = alloca { ptr, i64 }, align 8
  store i32 %0, ptr %c, align 4
  br label %body

success:                                          ; preds = %if.end
  %1 = load { ptr, i64 }, ptr %result, align 8
  store { ptr, i64 } %1, ptr %return, align 8
  br label %exit

exit:                                             ; preds = %success
  %2 = load { ptr, i64 }, ptr %return, align 8
  ret { ptr, i64 } %2

body:                                             ; preds = %entry
  %3 = load i32, ptr %c, align 4
  store i32 %3, ptr %code, align 4
  %4 = call i64 @malloc(i64 5)
  store i64 %4, ptr %buffer, align 4
  %5 = load i32, ptr %code, align 4
  %6 = icmp ult i32 %5, 128
  br i1 %6, label %if.then, label %if.else

if.then:                                          ; preds = %body
  %7 = load i64, ptr %buffer, align 4
  %8 = load i32, ptr %code, align 4
  %9 = call i32 (i64, i64, ptr, ...) @snprintf(i64 %7, i64 5, ptr @str.6.43, i32 %8)
  br label %if.end

if.else:                                          ; preds = %body
  %10 = load i32, ptr %code, align 4
  %11 = icmp ult i32 %10, 2048
  br i1 %11, label %if.then1, label %if.else2

if.end:                                           ; preds = %if.end3, %if.then
  %12 = load i64, ptr %buffer, align 4
  %13 = call ptr @xore_pointer_text(i64 %12)
  %14 = call i64 @strlen(ptr %13)
  %15 = insertvalue { ptr, i64 } poison, ptr %13, 0
  %16 = insertvalue { ptr, i64 } %15, i64 %14, 1
  store { ptr, i64 } %16, ptr %result, align 8
  br label %success

if.then1:                                         ; preds = %if.else
  %17 = load i64, ptr %buffer, align 4
  %18 = load i32, ptr %code, align 4
  %19 = lshr i32 %18, 6
  %20 = or i32 192, %19
  %21 = load i32, ptr %code, align 4
  %22 = and i32 %21, 63
  %23 = or i32 128, %22
  %24 = call i32 (i64, i64, ptr, ...) @snprintf(i64 %17, i64 5, ptr @str.7.44, i32 %20, i32 %23)
  br label %if.end3

if.else2:                                         ; preds = %if.else
  %25 = load i32, ptr %code, align 4
  %26 = icmp ult i32 %25, 65536
  br i1 %26, label %if.then4, label %if.else5

if.end3:                                          ; preds = %if.end6, %if.then1
  br label %if.end

if.then4:                                         ; preds = %if.else2
  %27 = load i64, ptr %buffer, align 4
  %28 = load i32, ptr %code, align 4
  %29 = lshr i32 %28, 12
  %30 = or i32 224, %29
  %31 = load i32, ptr %code, align 4
  %32 = lshr i32 %31, 6
  %33 = and i32 %32, 63
  %34 = or i32 128, %33
  %35 = load i32, ptr %code, align 4
  %36 = and i32 %35, 63
  %37 = or i32 128, %36
  %38 = call i32 (i64, i64, ptr, ...) @snprintf(i64 %27, i64 5, ptr @str.8.45, i32 %30, i32 %34, i32 %37)
  br label %if.end6

if.else5:                                         ; preds = %if.else2
  %39 = load i64, ptr %buffer, align 4
  %40 = load i32, ptr %code, align 4
  %41 = lshr i32 %40, 18
  %42 = or i32 240, %41
  %43 = load i32, ptr %code, align 4
  %44 = lshr i32 %43, 12
  %45 = and i32 %44, 63
  %46 = or i32 128, %45
  %47 = load i32, ptr %code, align 4
  %48 = lshr i32 %47, 6
  %49 = and i32 %48, 63
  %50 = or i32 128, %49
  %51 = load i32, ptr %code, align 4
  %52 = and i32 %51, 63
  %53 = or i32 128, %52
  %54 = call i32 (i64, i64, ptr, ...) @snprintf(i64 %39, i64 5, ptr @str.9.46, i32 %42, i32 %46, i32 %50, i32 %53)
  br label %if.end6

if.end6:                                          ; preds = %if.else5, %if.then4
  br label %if.end3
}

define i32 @main(i32 %0, ptr %1) {
entry:
  call void @xore.save_arguments(i32 %0, ptr %1)
  %2 = call i32 @main.main()
  ret i32 %2
}

define internal i64 @xore_c_string(ptr %text, i64 %length) {
entry:
  %size = add i64 %length, 1
  %copy = call ptr @malloc(i64 %size)
  call void @llvm.memcpy.p0.p0.i64(ptr %copy, ptr %text, i64 %length, i1 false)
  %end = getelementptr i8, ptr %copy, i64 %length
  store i8 0, ptr %end, align 1
  %address = ptrtoint ptr %copy to i64
  ret i64 %address
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #0

define internal ptr @xore_pointer_text(i64 %address) {
entry:
  %pointer = inttoptr i64 %address to ptr
  ret ptr %pointer
}

define internal void @xore.save_arguments(i32 %count, ptr %values) {
entry:
  store i32 %count, ptr @xore.argc, align 4
  store ptr %values, ptr @xore.argv, align 8
  ret void
}

define internal i64 @xore_argument_count() {
entry:
  %count = load i32, ptr @xore.argc, align 4
  %wide = sext i32 %count to i64
  ret i64 %wide
}

define internal ptr @xore_argument(i64 %index) {
entry:
  %values = load ptr, ptr @xore.argv, align 8
  %slot = getelementptr ptr, ptr %values, i64 %index
  %value = load ptr, ptr %slot, align 8
  ret ptr %value
}

attributes #0 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: write) }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
