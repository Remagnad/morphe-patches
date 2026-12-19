.class final Lcom/honeyspace/ui/common/FastRecyclerView$observePageMoved$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/FastRecyclerView;->observePageMoved(Lcom/honeyspace/ui/common/entity/HoneyPot;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/FastRecyclerView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/FastRecyclerView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView$observePageMoved$1;->this$0:Lcom/honeyspace/ui/common/FastRecyclerView;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$observePageMoved$1;->invoke(Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;)V
    .locals 5

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$observePageMoved$1;->this$0:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->getPageRank()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView$observePageMoved$1;->this$0:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-static {v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->access$getCurrentPage$p(Lcom/honeyspace/ui/common/FastRecyclerView;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "observePageMoved:  "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->getPageRank()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView$observePageMoved$1;->this$0:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-static {v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->access$getCurrentPage$p(Lcom/honeyspace/ui/common/FastRecyclerView;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$observePageMoved$1;->this$0:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->getPageRank()I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->getAnimationDuration()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(II)V

    .line 5
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$observePageMoved$1;->this$0:Lcom/honeyspace/ui/common/FastRecyclerView;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->insertNavigatePageEventLog(Z)V

    :cond_0
    return-void
.end method
