.class public abstract Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/FastRecyclerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "FastRecyclerViewAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Landroidx/recyclerview/widget/t2;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/honeyspace/common/log/LogTag;"
    }
.end annotation


# instance fields
.field private final observable:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;

.field private final tag:Ljava/lang/String;

.field public universalSwitchAction:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "FastRecyclerViewAdapter"

    iput-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->tag:Ljava/lang/String;

    new-instance v0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->observable:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;

    return-void
.end method


# virtual methods
.method public addPage(Landroidx/recyclerview/widget/t2;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    return-void
.end method

.method public addRemainHolderItems(Landroidx/recyclerview/widget/t2;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    return-void
.end method

.method public bindEmptyViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    return-void
.end method

.method public bindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    .line 1
    return-void
.end method

.method public bindViewHolder(Landroidx/recyclerview/widget/t2;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;IZ)V"
        }
    .end annotation

    .line 2
    return-void
.end method

.method public changePage(II)V
    .locals 0

    return-void
.end method

.method public clearPages()V
    .locals 0

    return-void
.end method

.method public abstract createViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I)TT;"
        }
    .end annotation
.end method

.method public findCloseTarget(Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;Lan/c;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 0

    const-string p0, "targetItem"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "pageList"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public findViewById(II)Landroid/view/View;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract getItemCount()I
.end method

.method public getSharedData()Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getUniversalSwitchAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->universalSwitchAction:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "universalSwitchAction"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getViewHolder(I)Landroidx/recyclerview/widget/t2;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public isPlusCelllayoutHolderView(I)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final notifyAddEmptyViewHolder(I)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->observable:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;->notifyAddEmptyViewHolder(I)V

    return-void
.end method

.method public final notifyDataSetChanged()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->observable:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;->notifyChanged()V

    return-void
.end method

.method public final notifyPageInserted(I)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->observable:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;->notifyPageInserted(I)V

    return-void
.end method

.method public final notifyRemoveViewHolder(I)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->observable:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;->notifyRemoveViewHolder(I)V

    return-void
.end method

.method public registerAdapterDataObserver(Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;)V
    .locals 1

    const-string v0, "observer"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->observable:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;

    invoke-virtual {p0, p1}, Landroid/database/Observable;->registerObserver(Ljava/lang/Object;)V

    return-void
.end method

.method public release()V
    .locals 0

    return-void
.end method

.method public removePage(I)V
    .locals 0

    return-void
.end method

.method public setUniversalSwitchAction(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->universalSwitchAction:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    return-void
.end method

.method public unregisterAdapterDataObserver(Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;)V
    .locals 2

    const-string v0, "observer"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->observable:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter$FastRecyclerViewAdapterDataObservable;

    invoke-virtual {v0, p1}, Landroid/database/Observable;->unregisterObserver(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unregisterAdapterDataObserver IllegalStateException "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public updateItemAccessibility(I)V
    .locals 0

    return-void
.end method

.method public updateItemForKeyboard(I)V
    .locals 0

    return-void
.end method

.method public updatePageAccessibility(I)V
    .locals 0

    return-void
.end method
