.class public final Lcom/honeyspace/core/repository/a;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/honeyspace/core/repository/c;

.field public final synthetic b:Lkotlinx/coroutines/channels/ProducerScope;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/c;Lkotlinx/coroutines/channels/ProducerScope;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/a;->a:Lcom/honeyspace/core/repository/c;

    iput-object p2, p0, Lcom/honeyspace/core/repository/a;->b:Lkotlinx/coroutines/channels/ProducerScope;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public final onChange(Z)V
    .locals 4

    iget-object p1, p0, Lcom/honeyspace/core/repository/a;->a:Lcom/honeyspace/core/repository/c;

    invoke-static {p1}, Lcom/honeyspace/core/repository/c;->a(Lcom/honeyspace/core/repository/c;)V

    iget-object v0, p1, Lcom/honeyspace/core/repository/c;->m:Ljava/util/LinkedHashSet;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onChange - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {p1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iget-object p1, p1, Lcom/honeyspace/core/repository/c;->j:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {v1, v0, v3, v2, p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;-><init>([Ljava/lang/String;Landroid/os/UserHandle;ZLjava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/a;->b:Lkotlinx/coroutines/channels/ProducerScope;

    invoke-interface {p0, v1}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
