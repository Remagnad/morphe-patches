.class public final Lcom/honeyspace/core/repository/k0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/database/HoneySpaceDataSource;


# instance fields
.field public spaceListDB:Lcom/honeyspace/data/db/SpaceListDB;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/data/db/SpaceListDB;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/k0;->spaceListDB:Lcom/honeyspace/data/db/SpaceListDB;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "spaceListDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final delete(Lcom/honeyspace/sdk/database/entity/SpaceData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/k0;->a()Lcom/honeyspace/data/db/SpaceListDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceListDB;->r()Lw8/h0;

    move-result-object p0

    iget-object v0, p0, Lw8/h0;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    new-instance v1, Lw8/f0;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, Lw8/f0;-><init>(Lw8/h0;Lcom/honeyspace/sdk/database/entity/SpaceData;I)V

    invoke-static {v0, v1, p2}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final get(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/k0;->a()Lcom/honeyspace/data/db/SpaceListDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceListDB;->r()Lw8/h0;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    const-string v1, "SELECT * FROM space WHERE db_name = ?"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    if-nez p1, :cond_0

    invoke-virtual {v1, v0}, Lf3/l0;->L(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v0, p1}, Lf3/l0;->i(ILjava/lang/String;)V

    :goto_0
    new-instance p1, Landroid/os/CancellationSignal;

    invoke-direct {p1}, Landroid/os/CancellationSignal;-><init>()V

    iget-object v2, p0, Lw8/h0;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    new-instance v3, Lw8/g0;

    invoke-direct {v3, p0, v1, v0}, Lw8/g0;-><init>(Lw8/h0;Lf3/l0;I)V

    invoke-static {v2, p1, v3, p2}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getAll(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/k0;->a()Lcom/honeyspace/data/db/SpaceListDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceListDB;->r()Lw8/h0;

    move-result-object p0

    invoke-virtual {p0, p1}, Lw8/h0;->q(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final insert(Lcom/honeyspace/sdk/database/entity/SpaceData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/k0;->a()Lcom/honeyspace/data/db/SpaceListDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceListDB;->r()Lw8/h0;

    move-result-object p0

    iget-object v0, p0, Lw8/h0;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    new-instance v1, Lw8/f0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lw8/f0;-><init>(Lw8/h0;Lcom/honeyspace/sdk/database/entity/SpaceData;I)V

    invoke-static {v0, v1, p2}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final update(Lcom/honeyspace/sdk/database/entity/SpaceData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/k0;->a()Lcom/honeyspace/data/db/SpaceListDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceListDB;->r()Lw8/h0;

    move-result-object p0

    iget-object v0, p0, Lw8/h0;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    new-instance v1, Lw8/f0;

    const/4 v2, 0x2

    invoke-direct {v1, p0, p1, v2}, Lw8/f0;-><init>(Lw8/h0;Lcom/honeyspace/sdk/database/entity/SpaceData;I)V

    invoke-static {v0, v1, p2}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
