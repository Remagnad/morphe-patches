.class public final synthetic Lhc/y1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhc/i2;

.field public final synthetic i:Lhc/z1;


# direct methods
.method public synthetic constructor <init>(Lhc/i2;Lhc/z1;I)V
    .locals 0

    iput p3, p0, Lhc/y1;->e:I

    iput-object p1, p0, Lhc/y1;->h:Lhc/i2;

    iput-object p2, p0, Lhc/y1;->i:Lhc/z1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 13

    iget v0, p0, Lhc/y1;->e:I

    const/4 v1, 0x0

    iget-object v2, p0, Lhc/y1;->i:Lhc/z1;

    const-string v3, "$holder"

    iget-object p0, p0, Lhc/y1;->h:Lhc/i2;

    const-string v4, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lhc/i2;->o:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/common/log/SALogging;

    iget-object v0, p0, Lhc/i2;->e:Lhc/m2;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "900"

    const-string v6, "D074"

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x38

    const/4 v12, 0x0

    invoke-static/range {v3 .. v12}, Lcom/honeyspace/common/log/SALogging;->insertEventLogDeX$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    iget v0, v2, Lhc/z1;->h:I

    iget-object v2, p0, Lhc/i2;->l:Lcc/f;

    iget-object v3, v2, Lcc/f;->e:Landroid/content/Context;

    const-string v4, "activity"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type android.app.ActivityManager"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/app/ActivityManager;

    if-lez v0, :cond_0

    const/4 v2, 0x2

    invoke-virtual {v3, v0, v2}, Landroid/app/ActivityManager;->moveTaskToFront(II)V

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "moveToFront, taskId is wrong. taskId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    sget-object v0, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    invoke-static {p0, v0}, Lhc/i2;->d(Lhc/i2;Lcom/honeyspace/common/data/PanelState;)V

    invoke-static {p0, v0}, Lhc/i2;->c(Lhc/i2;Lcom/honeyspace/common/data/PanelState;)V

    iget-object v0, p0, Lhc/i2;->k:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isDexAppsPanelOpen()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lhc/a2;

    invoke-direct {v5, p0, p1, v1}, Lhc/a2;-><init>(Lhc/i2;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    return-void

    :goto_1
    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, v2, Lhc/z1;->h:I

    iget-object v0, p0, Lhc/i2;->l:Lcc/f;

    invoke-virtual {v0, p1}, Lcc/f;->g(I)V

    iget-object p1, p0, Lhc/i2;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v0, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_6

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v0

    iget v2, v2, Lhc/z1;->h:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    if-gt v3, v0, :cond_2

    const/4 v4, 0x4

    if-ge v0, v4, :cond_2

    goto :goto_2

    :cond_2
    move v3, v2

    :goto_2
    iget-object v0, p0, Lhc/i2;->e:Lhc/m2;

    if-eqz v3, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lhc/b2;

    invoke-direct {v7, p0, v1}, Lhc/b2;-><init>(Lhc/i2;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_4

    :cond_3
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x3

    if-gt v1, v3, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    :cond_4
    new-instance p1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    invoke-direct {p1, v3}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(I)V

    new-instance v0, Lhc/h2;

    invoke-direct {v0, p0, v2}, Lhc/h2;-><init>(Landroidx/recyclerview/widget/k1;I)V

    iput-object v0, p1, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget-object v0, p0, Lhc/i2;->n:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    :goto_3
    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    goto :goto_4

    :cond_6
    sget-object p1, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    invoke-static {p0, p1}, Lhc/i2;->d(Lhc/i2;Lcom/honeyspace/common/data/PanelState;)V

    invoke-static {p0, p1}, Lhc/i2;->c(Lhc/i2;Lcom/honeyspace/common/data/PanelState;)V

    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
