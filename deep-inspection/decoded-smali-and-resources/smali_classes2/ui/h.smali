.class public final Lui/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lui/b;


# instance fields
.field public final a:Lf3/d0;

.field public final b:Lw8/e;

.field public final c:Lfe/e;

.field public final d:Lui/f;

.field public final e:Lui/f;

.field public final f:Lui/f;


# direct methods
.method public constructor <init>(Lf3/d0;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lui/h;->a:Lf3/d0;

    new-instance v0, Lw8/e;

    const/4 v1, 0x4

    invoke-direct {v0, p0, p1, v1}, Lw8/e;-><init>(Ljava/lang/Object;Lf3/d0;I)V

    iput-object v0, p0, Lui/h;->b:Lw8/e;

    new-instance v0, Lfe/e;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lfe/e;-><init>(Ljava/lang/Object;Lf3/d0;I)V

    iput-object v0, p0, Lui/h;->c:Lfe/e;

    new-instance v0, Lui/f;

    const/4 v2, 0x0

    invoke-direct {v0, p1, v2}, Lui/f;-><init>(Lf3/d0;I)V

    iput-object v0, p0, Lui/h;->d:Lui/f;

    new-instance v0, Lui/f;

    invoke-direct {v0, p1, v1}, Lui/f;-><init>(Lf3/d0;I)V

    iput-object v0, p0, Lui/h;->e:Lui/f;

    new-instance v0, Lui/f;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, Lui/f;-><init>(Lf3/d0;I)V

    iput-object v0, p0, Lui/h;->f:Lui/f;

    new-instance p0, Lui/f;

    const/4 v0, 0x3

    invoke-direct {p0, p1, v0}, Lui/f;-><init>(Lf3/d0;I)V

    return-void
.end method


# virtual methods
.method public final a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    const-string v0, "SELECT * FROM item WHERE id == ?"

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Lf3/l0;->x(IJ)V

    new-instance p1, Landroid/os/CancellationSignal;

    invoke-direct {p1}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v1, Lui/e;

    const/16 v2, 0x8

    invoke-direct {v1, p0, v0, v2}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, p1, v1, p2}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final b(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    const-string v0, "SELECT * FROM item WHERE container_id == ? ORDER BY position"

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Lf3/l0;->x(IJ)V

    new-instance p1, Landroid/os/CancellationSignal;

    invoke-direct {p1}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v1, Lui/e;

    const/16 v2, 0x9

    invoke-direct {v1, p0, v0, v2}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, p1, v1, p2}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final c(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    const-string v0, "SELECT * FROM item WHERE position == ? AND container_id == -1 ORDER BY position"

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Lf3/l0;->x(IJ)V

    new-instance p1, Landroid/os/CancellationSignal;

    invoke-direct {p1}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v1, Lui/e;

    const/16 v2, 0xa

    invoke-direct {v1, p0, v0, v2}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, p1, v1, p2}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    const/4 v0, 0x0

    const-string v1, "SELECT * FROM item WHERE container_id == -1 ORDER BY position"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    new-instance v1, Landroid/os/CancellationSignal;

    invoke-direct {v1}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v2, Lui/e;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v0, v3}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, v1, v2, p1}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final e(ILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 4

    const-string v0, "SELECT * FROM item WHERE id == ? AND type == 2"

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Lf3/l0;->x(IJ)V

    new-instance p1, Landroid/os/CancellationSignal;

    invoke-direct {p1}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v1, Lui/e;

    const/16 v2, 0xb

    invoke-direct {v1, p0, v0, v2}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, p1, v1, p2}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final f(IILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 5

    const-string v0, "SELECT * FROM item WHERE id == ? AND container_id == ?"

    const/4 v1, 0x2

    invoke-static {v1, v0}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    const/4 v2, 0x1

    int-to-long v3, p1

    invoke-virtual {v0, v2, v3, v4}, Lf3/l0;->x(IJ)V

    int-to-long p1, p2

    invoke-virtual {v0, v1, p1, p2}, Lf3/l0;->x(IJ)V

    new-instance p1, Landroid/os/CancellationSignal;

    invoke-direct {p1}, Landroid/os/CancellationSignal;-><init>()V

    new-instance p2, Lui/e;

    const/16 v1, 0xc

    invoke-direct {p2, p0, v0, v1}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, p1, p2, p3}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final g(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    new-instance v0, Lui/g;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lui/g;-><init>(Lui/h;Lui/i;I)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, v0, p2}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    new-instance v0, Lui/g;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lui/g;-><init>(Lui/h;Lui/i;I)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, v0, p2}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
