.class public final Lf3/x;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lf3/u;

.field public final c:Ljava/util/concurrent/Executor;

.field public final d:Landroid/content/Context;

.field public e:I

.field public f:Lf3/s;

.field public g:Lf3/q;

.field public final h:Lf3/w;

.field public final i:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final j:Landroid/support/v4/media/k;

.field public final k:Lf3/v;

.field public final l:Lf3/v;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Lf3/u;Ljava/util/concurrent/Executor;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lf3/x;->a:Ljava/lang/String;

    iput-object p4, p0, Lf3/x;->b:Lf3/u;

    iput-object p5, p0, Lf3/x;->c:Ljava/util/concurrent/Executor;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lf3/x;->d:Landroid/content/Context;

    new-instance p2, Lf3/w;

    invoke-direct {p2, p0}, Lf3/w;-><init>(Lf3/x;)V

    iput-object p2, p0, Lf3/x;->h:Lf3/w;

    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p5, 0x0

    invoke-direct {p2, p5}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lf3/x;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance p2, Landroid/support/v4/media/k;

    const/4 v0, 0x1

    invoke-direct {p2, v0, p0}, Landroid/support/v4/media/k;-><init>(ILjava/lang/Object;)V

    iput-object p2, p0, Lf3/x;->j:Landroid/support/v4/media/k;

    new-instance v1, Lf3/v;

    invoke-direct {v1, p0, p5}, Lf3/v;-><init>(Lf3/x;I)V

    iput-object v1, p0, Lf3/x;->k:Lf3/v;

    new-instance v1, Lf3/v;

    invoke-direct {v1, p0, v0}, Lf3/v;-><init>(Lf3/x;I)V

    iput-object v1, p0, Lf3/x;->l:Lf3/v;

    iget-object p4, p4, Lf3/u;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {p4}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p4

    new-array p5, p5, [Ljava/lang/String;

    invoke-interface {p4, p5}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p4

    const-string p5, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>"

    invoke-static {p4, p5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p4, [Ljava/lang/String;

    new-instance p5, Lf3/f;

    invoke-direct {p5, p0, p4}, Lf3/f;-><init>(Lf3/x;[Ljava/lang/String;)V

    iput-object p5, p0, Lf3/x;->f:Lf3/s;

    invoke-virtual {p1, p3, p2, v0}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method
