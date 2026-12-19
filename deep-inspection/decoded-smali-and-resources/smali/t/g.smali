.class public abstract Lt/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Landroid/support/v4/media/n;

.field public static final b:Ljava/lang/Object;

.field public static final c:Ljava/util/ArrayList;

.field public static final d:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/support/v4/media/n;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/support/v4/media/n;-><init>(ILjava/lang/Object;)V

    sput-object v0, Lt/g;->a:Landroid/support/v4/media/n;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lt/g;->b:Ljava/lang/Object;

    sget-object v0, Lt/e;->k:Lt/e;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lt/g;->c:Ljava/util/ArrayList;

    new-instance v1, Lt/b;

    invoke-direct {v1}, Lt/b;-><init>()V

    invoke-virtual {v0}, Lt/e;->t()Lt/e;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lt/g;->d:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "currentGlobalSnapshot.get()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lt/c;

    return-void
.end method

.method public static final a()Lt/c;
    .locals 11

    sget-object v0, Lt/g;->a:Landroid/support/v4/media/n;

    iget-object v0, v0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr/d;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    iget v3, v0, Lr/d;->a:I

    const/4 v4, -0x1

    add-int/2addr v3, v4

    if-eq v3, v4, :cond_4

    iget-object v5, v0, Lr/d;->b:[J

    const/4 v6, 0x0

    if-eqz v3, :cond_2

    :goto_0
    if-gt v6, v3, :cond_1

    add-int v4, v6, v3

    ushr-int/lit8 v4, v4, 0x1

    aget-wide v7, v5, v4

    sub-long/2addr v7, v1

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-gez v7, :cond_0

    add-int/lit8 v6, v4, 0x1

    goto :goto_0

    :cond_0
    if-lez v7, :cond_4

    add-int/lit8 v3, v4, -0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v6, v6, 0x1

    neg-int v4, v6

    goto :goto_1

    :cond_2
    aget-wide v7, v5, v6

    cmp-long v1, v7, v1

    if-nez v1, :cond_3

    move v4, v6

    goto :goto_1

    :cond_3
    if-lez v1, :cond_4

    const/4 v4, -0x2

    :cond_4
    :goto_1
    if-ltz v4, :cond_5

    iget-object v0, v0, Lr/d;->c:[Ljava/lang/Object;

    aget-object v0, v0, v4

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    :goto_2
    check-cast v0, Lt/c;

    if-nez v0, :cond_6

    sget-object v0, Lt/g;->d:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "currentGlobalSnapshot.get()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lt/c;

    :cond_6
    return-object v0
.end method
