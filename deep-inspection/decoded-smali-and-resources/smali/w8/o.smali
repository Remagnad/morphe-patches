.class public final Lw8/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lf3/d0;

.field public final b:Lw8/e;

.field public final c:Loc/a;

.field public final d:Lw8/n;

.field public final e:Lw8/n;

.field public final f:Lw8/n;


# direct methods
.method public constructor <init>(Lcom/honeyspace/data/db/IconDB;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Loc/a;

    invoke-direct {v0}, Loc/a;-><init>()V

    iput-object v0, p0, Lw8/o;->c:Loc/a;

    iput-object p1, p0, Lw8/o;->a:Lf3/d0;

    new-instance v0, Lw8/e;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lw8/e;-><init>(Ljava/lang/Object;Lf3/d0;I)V

    iput-object v0, p0, Lw8/o;->b:Lw8/e;

    new-instance v0, Lw8/m;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2}, Lw8/m;-><init>(Lw8/o;Lcom/honeyspace/data/db/IconDB;I)V

    new-instance v0, Lw8/m;

    invoke-direct {v0, p0, p1, v1}, Lw8/m;-><init>(Lw8/o;Lcom/honeyspace/data/db/IconDB;I)V

    new-instance v0, Lw8/n;

    invoke-direct {v0, p1, v2}, Lw8/n;-><init>(Lcom/honeyspace/data/db/IconDB;I)V

    iput-object v0, p0, Lw8/o;->d:Lw8/n;

    new-instance v0, Lw8/n;

    invoke-direct {v0, p1, v1}, Lw8/n;-><init>(Lcom/honeyspace/data/db/IconDB;I)V

    new-instance v0, Lw8/n;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, Lw8/n;-><init>(Lcom/honeyspace/data/db/IconDB;I)V

    iput-object v0, p0, Lw8/o;->e:Lw8/n;

    new-instance v0, Lw8/n;

    const/4 v1, 0x3

    invoke-direct {v0, p1, v1}, Lw8/n;-><init>(Lcom/honeyspace/data/db/IconDB;I)V

    iput-object v0, p0, Lw8/o;->f:Lw8/n;

    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    const-string v0, "SELECT * FROM icon WHERE component_name = ? AND profile_id = ?"

    const/4 v1, 0x2

    invoke-static {v1, v0}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2, p2}, Lf3/l0;->i(ILjava/lang/String;)V

    int-to-long p1, p1

    invoke-virtual {v0, v1, p1, p2}, Lf3/l0;->x(IJ)V

    new-instance p1, Landroid/os/CancellationSignal;

    invoke-direct {p1}, Landroid/os/CancellationSignal;-><init>()V

    new-instance p2, Lw8/l;

    const/4 v1, 0x0

    invoke-direct {p2, p0, v0, v1}, Lw8/l;-><init>(Lw8/o;Lf3/l0;I)V

    iget-object p0, p0, Lw8/o;->a:Lf3/d0;

    invoke-static {p0, p1, p2, p3}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final b(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    new-instance v0, Lw8/j;

    invoke-direct {v0, p0, p2, p1}, Lw8/j;-><init>(Lw8/o;Ljava/lang/String;I)V

    iget-object p0, p0, Lw8/o;->a:Lf3/d0;

    invoke-static {p0, v0, p3}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
