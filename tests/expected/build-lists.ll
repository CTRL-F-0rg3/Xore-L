; ModuleID = 'xore.linked'
source_filename = "xore.linked"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%main.Tree = type { i32, [3 x i64] }

@str.1 = private unnamed_addr constant [4 x i8] c"Ala\00"
@str.3 = private unnamed_addr constant [7 x i8] c" lat, \00"
@str.5 = private unnamed_addr constant [7 x i8] c", {ok}\00"
@str.6 = private unnamed_addr constant [5 x i8] c"%.*s\00"
@str.2.8 = private unnamed_addr constant [5 x i8] c"%llu\00"
@str.26 = private unnamed_addr constant [5 x i8] c"%lld\00"
@str.3.31 = private unnamed_addr constant [6 x i8] c"%.15g\00"
@xore.argv = internal unnamed_addr global ptr null

; Function Attrs: nofree nosync nounwind memory(read, inaccessiblemem: write, target_mem: none)
define internal fastcc i64 @main.sum(%main.Tree %0) unnamed_addr #0 {
entry:
  %.fca.0.extract7 = extractvalue %main.Tree %0, 0
  %.fca.1.0.extract8 = extractvalue %main.Tree %0, 1, 0
  %.fca.1.1.extract9 = extractvalue %main.Tree %0, 1, 1
  %1 = icmp eq i32 %.fca.0.extract7, 0
  br i1 %1, label %match.end, label %match.next

match.end:                                        ; preds = %for.body, %match.next, %entry
  %2 = phi i64 [ %.fca.1.0.extract8, %entry ], [ 0, %match.next ], [ %8, %for.body ]
  ret i64 %2

match.next:                                       ; preds = %entry
  %3 = icmp eq i32 %.fca.0.extract7, 1
  tail call void @llvm.assume(i1 %3)
  %4 = inttoptr i64 %.fca.1.0.extract8 to ptr
  %.not = icmp eq i64 %.fca.1.1.extract9, 0
  br i1 %.not, label %match.end, label %for.body

for.body:                                         ; preds = %match.next, %for.body
  %for.index.016 = phi i64 [ %9, %for.body ], [ 0, %match.next ]
  %total.015 = phi i64 [ %8, %for.body ], [ 0, %match.next ]
  %5 = getelementptr inbounds [32 x i8], ptr %4, i64 %for.index.016
  %6 = load %main.Tree, ptr %5, align 4
  %7 = tail call fastcc i64 @main.sum(%main.Tree %6)
  %8 = add i64 %7, %total.015
  %9 = add nuw i64 %for.index.016, 1
  %exitcond.not = icmp eq i64 %9, %.fca.1.1.extract9
  br i1 %exitcond.not, label %match.end, label %for.body
}

; Function Attrs: mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @realloc(ptr allocptr captures(none), i64 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #2

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)
declare void @free(ptr allocptr noundef captures(none)) local_unnamed_addr #3

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write)
declare noalias noundef ptr @malloc(i64 noundef) local_unnamed_addr #4

; Function Attrs: nounwind memory(readwrite, target_mem: none)
define internal fastcc void @xore.drop.main.Tree(ptr nofree readonly captures(none) %0) unnamed_addr #5 {
entry:
  %1 = load i32, ptr %0, align 4
  %2 = icmp eq i32 %1, 1
  br i1 %2, label %then, label %end

then:                                             ; preds = %entry
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8
  %.not = icmp eq i64 %6, 0
  br i1 %.not, label %xore.drop.list.main.Tree.exit, label %loop.body.i

loop.body.i:                                      ; preds = %then, %loop.body.i
  %7 = phi i64 [ %9, %loop.body.i ], [ 0, %then ]
  %8 = getelementptr inbounds [32 x i8], ptr %4, i64 %7
  tail call fastcc void @xore.drop.main.Tree(ptr %8), !inline_history !0
  %9 = add nuw i64 %7, 1
  %exitcond.not = icmp eq i64 %9, %6
  br i1 %exitcond.not, label %xore.drop.list.main.Tree.exit, label %loop.body.i

xore.drop.list.main.Tree.exit:                    ; preds = %loop.body.i, %then
  tail call void @free(ptr %4), !inline_history !0
  br label %end

end:                                              ; preds = %xore.drop.list.main.Tree.exit, %entry
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #6

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #6

declare i32 @snprintf(i64, i64, ptr, ...) local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr captures(none)) local_unnamed_addr #7

define noundef i32 @main(i32 %0, ptr %1) local_unnamed_addr {
entry:
  %tree.i = alloca %main.Tree, align 8
  store ptr %1, ptr @xore.argv, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %tree.i)
  %malloc.i.i = tail call dereferenceable_or_null(32) ptr @malloc(i64 32)
  store i64 0, ptr %malloc.i.i, align 1
  %2 = getelementptr inbounds nuw i8, ptr %malloc.i.i, i64 8
  store i64 1, ptr %2, align 1
  %3 = getelementptr inbounds nuw i8, ptr %malloc.i.i, i64 16
  store i64 4, ptr %3, align 1
  %4 = getelementptr inbounds nuw i8, ptr %malloc.i.i, i64 24
  store i64 9, ptr %4, align 1
  %5 = tail call dereferenceable_or_null(64) ptr @realloc(ptr nonnull %malloc.i.i, i64 64)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 32
  store i64 16, ptr %6, align 1
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 40
  store i64 25, ptr %7, align 1
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 48
  store i64 36, ptr %8, align 1
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 56
  store i64 49, ptr %9, align 1
  %10 = tail call dereferenceable_or_null(128) ptr @realloc(ptr %5, i64 128)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 64
  store i64 64, ptr %11, align 1
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 72
  store i64 81, ptr %12, align 1
  %13 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.8, i64 10)
  %14 = tail call i32 @putchar(i32 10)
  %15 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.26, i64 81)
  %16 = tail call i32 @putchar(i32 10)
  %17 = tail call dereferenceable_or_null(80) ptr @malloc(i64 80)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(80) %17, ptr noundef nonnull align 1 dereferenceable(80) %10, i64 80, i1 false)
  store i64 100, ptr %10, align 4
  %18 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.26, i64 100)
  %19 = tail call i32 @putchar(i32 10)
  %20 = load i64, ptr %17, align 4
  %21 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.26, i64 %20)
  %22 = tail call i32 @putchar(i32 10)
  %23 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.26, i64 81)
  %24 = tail call i32 @putchar(i32 10)
  %25 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.8, i64 9)
  %26 = tail call i32 @putchar(i32 10)
  %27 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.2.8, i64 9)
  %28 = tail call i32 @putchar(i32 10)
  %29 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %30 = load i64, ptr %29, align 4
  %31 = icmp eq i64 %30, 49
  br i1 %31, label %if.end.i107.i, label %if.end.i.1.i

if.end.i.1.i:                                     ; preds = %entry
  %32 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %33 = load i64, ptr %32, align 4
  %34 = icmp eq i64 %33, 49
  br i1 %34, label %if.end.i107.i, label %if.end.i.2.i

if.end.i.2.i:                                     ; preds = %if.end.i.1.i
  %35 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %36 = load i64, ptr %35, align 4
  %37 = icmp eq i64 %36, 49
  br i1 %37, label %if.end.i107.i, label %if.end.i.3.i

if.end.i.3.i:                                     ; preds = %if.end.i.2.i
  %38 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %39 = load i64, ptr %38, align 4
  %40 = icmp eq i64 %39, 49
  br i1 %40, label %if.end.i107.i, label %if.end.i.4.i

if.end.i.4.i:                                     ; preds = %if.end.i.3.i
  %41 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %42 = load i64, ptr %41, align 4
  %43 = icmp eq i64 %42, 49
  br i1 %43, label %if.end.i107.i, label %if.end.i.5.i

if.end.i.5.i:                                     ; preds = %if.end.i.4.i
  %44 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %45 = load i64, ptr %44, align 4
  %46 = icmp eq i64 %45, 49
  br i1 %46, label %if.end.i107.i, label %if.end.i.6.i

if.end.i.6.i:                                     ; preds = %if.end.i.5.i
  %47 = getelementptr inbounds nuw i8, ptr %10, i64 56
  %48 = load i64, ptr %47, align 4
  %49 = icmp eq i64 %48, 49
  %spec.select.i = select i1 %49, i64 7, i64 -1
  br label %if.end.i107.i

if.end.i107.i:                                    ; preds = %if.end.i.6.i, %if.end.i.5.i, %if.end.i.4.i, %if.end.i.3.i, %if.end.i.2.i, %if.end.i.1.i, %entry
  %50 = phi i64 [ 6, %if.end.i.5.i ], [ %spec.select.i, %if.end.i.6.i ], [ 1, %entry ], [ 4, %if.end.i.3.i ], [ 2, %if.end.i.1.i ], [ 5, %if.end.i.4.i ], [ 3, %if.end.i.2.i ]
  %51 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.26, i64 %50)
  %52 = tail call i32 @putchar(i32 10)
  %53 = icmp eq i64 %30, 50
  br i1 %53, label %if.end.i117.i, label %if.end.i107.1.i

if.end.i107.1.i:                                  ; preds = %if.end.i107.i
  %54 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %55 = load i64, ptr %54, align 4
  %56 = icmp eq i64 %55, 50
  br i1 %56, label %if.end.i117.i, label %if.end.i107.2.i

if.end.i107.2.i:                                  ; preds = %if.end.i107.1.i
  %57 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %58 = load i64, ptr %57, align 4
  %59 = icmp eq i64 %58, 50
  br i1 %59, label %if.end.i117.i, label %if.end.i107.3.i

if.end.i107.3.i:                                  ; preds = %if.end.i107.2.i
  %60 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %61 = load i64, ptr %60, align 4
  %62 = icmp eq i64 %61, 50
  br i1 %62, label %if.end.i117.i, label %if.end.i107.4.i

if.end.i107.4.i:                                  ; preds = %if.end.i107.3.i
  %63 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %64 = load i64, ptr %63, align 4
  %65 = icmp eq i64 %64, 50
  br i1 %65, label %if.end.i117.i, label %if.end.i107.5.i

if.end.i107.5.i:                                  ; preds = %if.end.i107.4.i
  %66 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %67 = load i64, ptr %66, align 4
  %68 = icmp eq i64 %67, 50
  br i1 %68, label %if.end.i117.i, label %if.end.i107.6.i

if.end.i107.6.i:                                  ; preds = %if.end.i107.5.i
  %69 = getelementptr inbounds nuw i8, ptr %10, i64 56
  %70 = load i64, ptr %69, align 4
  %71 = icmp eq i64 %70, 50
  %spec.select155.i = select i1 %71, i64 7, i64 -1
  br label %if.end.i117.i

if.end.i117.i:                                    ; preds = %if.end.i107.6.i, %if.end.i107.5.i, %if.end.i107.4.i, %if.end.i107.3.i, %if.end.i107.2.i, %if.end.i107.1.i, %if.end.i107.i
  %72 = phi i64 [ 6, %if.end.i107.5.i ], [ %spec.select155.i, %if.end.i107.6.i ], [ 1, %if.end.i107.i ], [ 4, %if.end.i107.3.i ], [ 2, %if.end.i107.1.i ], [ 5, %if.end.i107.4.i ], [ 3, %if.end.i107.2.i ]
  %73 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.26, i64 %72)
  %74 = tail call i32 @putchar(i32 10)
  %75 = icmp eq i64 %30, 16
  br i1 %75, label %main.main.exit, label %if.end.i117.1.i

if.end.i117.1.i:                                  ; preds = %if.end.i117.i
  %76 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %77 = load i64, ptr %76, align 4
  %78 = icmp eq i64 %77, 16
  br i1 %78, label %main.main.exit, label %if.end.i117.2.i

if.end.i117.2.i:                                  ; preds = %if.end.i117.1.i
  %79 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %80 = load i64, ptr %79, align 4
  %81 = icmp eq i64 %80, 16
  br i1 %81, label %main.main.exit, label %if.end.i117.3.i

if.end.i117.3.i:                                  ; preds = %if.end.i117.2.i
  %82 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %83 = load i64, ptr %82, align 4
  %84 = icmp eq i64 %83, 16
  br i1 %84, label %main.main.exit, label %if.end.i117.4.i

if.end.i117.4.i:                                  ; preds = %if.end.i117.3.i
  %85 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %86 = load i64, ptr %85, align 4
  %87 = icmp eq i64 %86, 16
  br i1 %87, label %main.main.exit, label %if.end.i117.5.i

if.end.i117.5.i:                                  ; preds = %if.end.i117.4.i
  %88 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %89 = load i64, ptr %88, align 4
  %90 = icmp eq i64 %89, 16
  br i1 %90, label %main.main.exit, label %if.end.i117.6.i

if.end.i117.6.i:                                  ; preds = %if.end.i117.5.i
  %91 = getelementptr inbounds nuw i8, ptr %10, i64 56
  %92 = load i64, ptr %91, align 4
  %93 = icmp eq i64 %92, 16
  %spec.select156.i = select i1 %93, i64 7, i64 -1
  br label %main.main.exit

main.main.exit:                                   ; preds = %if.end.i117.i, %if.end.i117.1.i, %if.end.i117.2.i, %if.end.i117.3.i, %if.end.i117.4.i, %if.end.i117.5.i, %if.end.i117.6.i
  %.sink.i = phi i64 [ 6, %if.end.i117.5.i ], [ %spec.select156.i, %if.end.i117.6.i ], [ 1, %if.end.i117.i ], [ 2, %if.end.i117.1.i ], [ 3, %if.end.i117.2.i ], [ 4, %if.end.i117.3.i ], [ 5, %if.end.i117.4.i ]
  %94 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.26, i64 %.sink.i)
  %95 = tail call i32 @putchar(i32 10)
  store i32 1, ptr %tree.i, align 8
  %96 = getelementptr inbounds nuw i8, ptr %tree.i, i64 8
  %97 = tail call dereferenceable_or_null(96) ptr @malloc(i64 96)
  store i32 0, ptr %97, align 4
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 8
  store i64 1, ptr %98, align 4
  %99 = getelementptr inbounds nuw i8, ptr %97, i64 32
  store i32 1, ptr %99, align 4
  %100 = getelementptr inbounds nuw i8, ptr %97, i64 40
  %101 = tail call dereferenceable_or_null(64) ptr @malloc(i64 64)
  store i32 0, ptr %101, align 4
  %102 = getelementptr inbounds nuw i8, ptr %101, i64 8
  store i64 2, ptr %102, align 4
  %103 = getelementptr inbounds nuw i8, ptr %101, i64 32
  store i32 0, ptr %103, align 4
  %104 = getelementptr inbounds nuw i8, ptr %101, i64 40
  store i64 3, ptr %104, align 4
  store ptr %101, ptr %100, align 8
  %.repack100.i = getelementptr inbounds nuw i8, ptr %97, i64 48
  store i64 2, ptr %.repack100.i, align 8
  %.repack102.i = getelementptr inbounds nuw i8, ptr %97, i64 56
  store i64 2, ptr %.repack102.i, align 8
  %105 = getelementptr inbounds nuw i8, ptr %97, i64 64
  store i32 0, ptr %105, align 8
  %106 = getelementptr inbounds nuw i8, ptr %97, i64 72
  store i64 4, ptr %106, align 8
  store ptr %97, ptr %96, align 8
  %.fca.1.gep.i = getelementptr inbounds nuw i8, ptr %tree.i, i64 16
  store i64 3, ptr %.fca.1.gep.i, align 8
  %.fca.2.gep.i = getelementptr inbounds nuw i8, ptr %tree.i, i64 24
  store i64 3, ptr %.fca.2.gep.i, align 8
  %.fca.1.0.load.cast.i = ptrtoint ptr %97 to i64
  %.fca.1.0.insert.i = insertvalue %main.Tree { i32 1, [3 x i64] poison }, i64 %.fca.1.0.load.cast.i, 1, 0
  %.fca.1.1.insert.i = insertvalue %main.Tree %.fca.1.0.insert.i, i64 3, 1, 1
  %.fca.1.2.insert.i = insertvalue %main.Tree %.fca.1.1.insert.i, i64 3, 1, 2
  %107 = tail call fastcc i64 @main.sum(%main.Tree %.fca.1.2.insert.i)
  %108 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.26, i64 %107)
  %109 = tail call i32 @putchar(i32 10)
  %110 = tail call i64 @malloc(i64 40)
  %111 = tail call i32 (i64, i64, ptr, ...) @snprintf(i64 %110, i64 40, ptr nonnull @str.26, i64 30)
  %pointer.i.i.i = inttoptr i64 %110 to ptr
  %112 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %pointer.i.i.i)
  %113 = tail call i64 @malloc(i64 40)
  %114 = tail call i32 (i64, i64, ptr, ...) @snprintf(i64 %113, i64 40, ptr nonnull @str.3.31, double 1.500000e+00)
  %pointer.i.i124.i = inttoptr i64 %113 to ptr
  %115 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) %pointer.i.i124.i)
  %116 = add i64 %112, 13
  %117 = add i64 %115, %116
  %118 = add i64 %117, 12
  %119 = add i64 %117, 13
  %120 = tail call ptr @malloc(i64 %119)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(3) %120, ptr noundef nonnull align 1 dereferenceable(3) @str.1, i64 3, i1 false)
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 3
  store i32 543255840, ptr %121, align 1
  %122 = getelementptr inbounds nuw i8, ptr %120, i64 7
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %122, ptr nonnull align 1 %pointer.i.i.i, i64 %112, i1 false)
  %123 = getelementptr i8, ptr %120, i64 %112
  %124 = getelementptr i8, ptr %123, i64 7
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %124, ptr noundef nonnull align 1 dereferenceable(6) @str.3, i64 6, i1 false)
  %125 = getelementptr inbounds i8, ptr %120, i64 %116
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 1 %125, ptr nonnull align 1 %pointer.i.i124.i, i64 %115, i1 false)
  %126 = getelementptr i8, ptr %120, i64 %117
  store i16 8236, ptr %126, align 1
  %127 = getelementptr i8, ptr %126, i64 2
  store i32 1702195828, ptr %127, align 1
  %128 = getelementptr i8, ptr %126, i64 6
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(6) %128, ptr noundef nonnull align 1 dereferenceable(6) @str.5, i64 6, i1 false)
  %129 = getelementptr inbounds i8, ptr %120, i64 %118
  store i8 0, ptr %129, align 1
  %130 = trunc i64 %118 to i32
  %131 = tail call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @str.6, i32 %130, ptr nonnull %120)
  %132 = tail call i32 @putchar(i32 10)
  call fastcc void @xore.drop.main.Tree(ptr nonnull %tree.i)
  tail call void @free(ptr nonnull %10)
  tail call void @free(ptr nonnull %17)
  call void @llvm.lifetime.end.p0(ptr nonnull %tree.i)
  ret i32 0
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #8

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #9

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #9

attributes #0 = { nofree nosync nounwind memory(read, inaccessiblemem: write, target_mem: none) }
attributes #1 = { mustprogress nounwind willreturn allockind("realloc") allocsize(1) memory(argmem: readwrite, inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite) "alloc-family"="malloc" }
attributes #4 = { mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite, errnomem: write) "alloc-family"="malloc" }
attributes #5 = { nounwind memory(readwrite, target_mem: none) }
attributes #6 = { nofree nounwind }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #8 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }

!0 = distinct !{null}
