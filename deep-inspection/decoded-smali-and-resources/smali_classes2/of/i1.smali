.class public final Lof/i1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;)V
    .locals 0

    iput-object p1, p0, Lof/i1;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->getPageRank()I

    move-result v0

    const/4 v1, -0x1

    iget-object p0, p0, Lof/i1;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O0()V

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->getAnimationDuration()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->getPageRank()I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->getAnimationDuration()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(II)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->getPageRank()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    :goto_0
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->insertNavigatePageEventLog(Z)V

    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
