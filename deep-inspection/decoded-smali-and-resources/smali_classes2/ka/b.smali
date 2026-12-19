.class public final synthetic Lka/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p3, p0, Lka/b;->e:I

    iput-object p1, p0, Lka/b;->h:Ljava/lang/Object;

    iput-object p2, p0, Lka/b;->j:Ljava/lang/Object;

    iput-object p4, p0, Lka/b;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 8

    iget v0, p0, Lka/b;->e:I

    const-string v1, "$iconItem"

    const-string v2, "v"

    const/4 v3, 0x2

    const-string v4, "this$0"

    iget-object v5, p0, Lka/b;->i:Ljava/lang/Object;

    iget-object v6, p0, Lka/b;->j:Ljava/lang/Object;

    iget-object p0, p0, Lka/b;->h:Ljava/lang/Object;

    const/4 v7, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    check-cast p0, Lyc/g;

    check-cast v6, Lhc/u1;

    check-cast v5, Landroid/view/View;

    const-string v0, "$item"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$itemView"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 p2, 0x1

    if-eq v0, p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v6, Lhc/u1;->h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->isQuickOptionWindowOpen()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, v6, Lhc/u1;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->q:Lcc/c;

    iput-boolean p2, v1, Lcc/c;->g:Z

    iget-object v1, p0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v1, :cond_3

    iget p0, p0, Lyc/g;->o:I

    invoke-virtual {v0, p0, v5, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->e(ILandroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->isRunning()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-gt p0, p2, :cond_3

    :cond_1
    sget-object p0, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    iget-object p2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->q:Lcc/c;

    invoke-virtual {p2, v5, p0}, Lcc/c;->b(Landroid/view/View;Lcom/honeyspace/common/data/PanelState;)Lkotlinx/coroutines/Job;

    iget-object p0, v6, Lhc/u1;->n:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p0, :cond_3

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lhc/t1;

    const/4 p0, 0x0

    invoke-direct {v3, v6, p1, p0}, Lhc/t1;-><init>(Lhc/u1;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getButtonState()I

    move-result p2

    if-ne p2, v3, :cond_3

    iget-object p2, p0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz p2, :cond_3

    const-string p2, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const-string p2, "v as ViewGroup).getChildAt(0)"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, p1, p0}, Lhc/u1;->a(Landroid/view/View;Lyc/g;)V

    :cond_3
    :goto_0
    return v7

    :pswitch_1
    check-cast p0, Lka/q;

    check-cast v6, Lcom/honeyspace/sdk/source/entity/AppItem;

    check-cast v5, Lha/e;

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$appListItem"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getButtonState()I

    move-result p2

    if-ne p2, v3, :cond_4

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, v5}, Lka/q;->r(Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    :cond_4
    return v7

    :pswitch_2
    check-cast p0, Lka/q;

    check-cast v6, Lcom/honeyspace/sdk/source/entity/FolderItem;

    check-cast v5, Lha/e;

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$appItem"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getButtonState()I

    move-result p2

    if-ne p2, v3, :cond_5

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, v5}, Lka/q;->r(Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    :cond_5
    return v7

    :goto_1
    check-cast p0, Lof/n2;

    check-cast v6, Lcom/honeyspace/sdk/Honey;

    check-cast v5, Llf/g0;

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$this_apply"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$this_addToPage"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getButtonState()I

    move-result p2

    if-ne p2, v3, :cond_6

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v6, v5, p1}, Lof/n2;->u(Lcom/honeyspace/sdk/Honey;Llf/g0;Landroid/view/View;)Z

    :cond_6
    return v7

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
