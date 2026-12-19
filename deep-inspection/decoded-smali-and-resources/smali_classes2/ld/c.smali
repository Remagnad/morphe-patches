.class public final Lld/c;
.super Lld/f;
.source "SourceFile"


# instance fields
.field public final l:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final m:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/HoneyDataSource;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lld/f;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lld/c;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string p1, "FilteredItemProvider[HiddenApps]"

    iput-object p1, p0, Lld/c;->m:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/concurrent/CopyOnWriteArraySet;
    .locals 3

    iget-object v0, p0, Lld/c;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHiddenAppList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljc/q1;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    new-instance p0, Lcom/honeyspace/ui/common/quickoption/c;

    const/4 v2, 0x1

    invoke-direct {p0, v2, v1}, Lcom/honeyspace/ui/common/quickoption/c;-><init>(ILum/c;)V

    invoke-interface {v0, p0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    sget-object v0, Ljc/c0;->u:Ljc/c0;

    new-instance v1, Lcom/honeyspace/ui/common/widget/d;

    const/16 v2, 0x13

    invoke-direct {v1, v2, v0}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0, p0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final d(ZZ)V
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lld/f;->j:Z

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lld/c;->m:Ljava/lang/String;

    return-object p0
.end method
