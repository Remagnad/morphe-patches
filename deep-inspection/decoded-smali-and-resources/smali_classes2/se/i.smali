.class public final Lse/i;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lse/j;


# direct methods
.method public constructor <init>(Lse/j;)V
    .locals 0

    iput-object p1, p0, Lse/i;->e:Lse/j;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Ljava/util/List;

    check-cast p2, Ljava/util/List;

    const-string v0, "requestedIds"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "thumbnailData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loadThumbnail, requestedIds = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lse/i;->e:Lse/j;

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lse/r;->u()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    new-instance p1, Lse/d;

    const/4 v0, 0x2

    invoke-direct {p1, p0, v0}, Lse/d;-><init>(Lse/j;I)V

    new-instance v0, Lse/d;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lse/d;-><init>(Lse/j;I)V

    iget-object p0, p0, Lse/j;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0, p2, p1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setSceneData(Ljava/util/List;Lum/a;Lum/a;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
