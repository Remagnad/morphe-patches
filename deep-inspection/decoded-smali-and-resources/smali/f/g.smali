.class public final Lf/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p3, p0, Lf/g;->e:I

    iput-object p1, p0, Lf/g;->h:Ljava/lang/Object;

    iput-object p2, p0, Lf/g;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/view/View;I)V
    .locals 0

    .line 2
    iput p3, p0, Lf/g;->e:I

    iput-object p1, p0, Lf/g;->i:Ljava/lang/Object;

    iput-object p2, p0, Lf/g;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 6

    iget p2, p0, Lf/g;->e:I

    const-string p3, "view"

    const/4 p4, 0x1

    iget-object p5, p0, Lf/g;->i:Ljava/lang/Object;

    iget-object p6, p0, Lf/g;->h:Ljava/lang/Object;

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    check-cast p6, Li8/g;

    check-cast p5, Landroid/widget/ImageView;

    iput-object p5, p6, Li8/g;->s:Landroid/widget/ImageView;

    const/16 p0, 0x8

    invoke-virtual {p5, p0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :pswitch_1
    check-cast p6, Landroid/view/View;

    invoke-virtual {p6}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    check-cast p5, Lz6/i;

    sget p0, Lz6/i;->y:I

    invoke-virtual {p5, p6}, Lz6/i;->e(Landroid/view/View;)V

    :cond_0
    return-void

    :pswitch_2
    new-instance p2, Landroidx/activity/e;

    invoke-direct {p2, p4, p0}, Landroidx/activity/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :goto_0
    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    check-cast p6, Lxd/r0;

    new-instance p0, Lyd/b;

    check-cast p5, Lud/a;

    invoke-virtual {p5}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    const-string p2, "root"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p6}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p2

    invoke-virtual {p6}, Lxd/r0;->k()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-result-object p3

    invoke-direct {p0, p1, p5, p2, p3}, Lyd/b;-><init>(Landroid/view/View;Lud/a;Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V

    iput-object p0, p6, Lxd/r0;->L:Lyd/c;

    invoke-virtual {p0}, Lyd/b;->b()V

    new-instance p0, Lxd/n;

    const/4 p1, 0x0

    invoke-direct {p0, p6, p1}, Lxd/n;-><init>(Lxd/r0;I)V

    iget-object p2, p5, Lud/a;->m:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    invoke-virtual {p2, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    new-instance p0, Lxd/n;

    invoke-direct {p0, p6, p4}, Lxd/n;-><init>(Lxd/r0;I)V

    iget-object p2, p5, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    invoke-virtual {p2, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-virtual {p6, p1, p4}, Lxd/r0;->p(IZ)V

    invoke-static {p6}, Lxd/r0;->f(Lxd/r0;)V

    invoke-static {p6}, Lxd/r0;->b(Lxd/r0;)V

    invoke-static {p6}, Lxd/r0;->c(Lxd/r0;)V

    invoke-static {p6}, Lxd/r0;->e(Lxd/r0;)V

    invoke-virtual {p6}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->X:Lkotlinx/coroutines/flow/StateFlow;

    new-instance p1, Lxd/h0;

    const/4 p2, 0x0

    invoke-direct {p1, p6, p2}, Lxd/h0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-object p0, p6, Lxd/r0;->u:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/IconSource;->getIconCacheResetForTaskbar()Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p0

    new-instance p1, Lxd/t;

    invoke-direct {p1, p6, p2}, Lxd/t;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-boolean p0, p6, Lxd/r0;->T:Z

    if-nez p0, :cond_1

    invoke-virtual {p6}, Lxd/r0;->n()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p6}, Lxd/r0;->g(Lxd/r0;)V

    :cond_1
    iget-object p0, p6, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz p0, :cond_3

    new-instance p1, Landroid/support/v4/media/j;

    const/4 p3, 0x7

    invoke-direct {p1, p6, p5, p3}, Landroid/support/v4/media/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p6}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->p:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {p6}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->G:Lkotlinx/coroutines/flow/StateFlow;

    new-instance p1, Lxd/q;

    invoke-direct {p1, p6, p2}, Lxd/q;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_FLOATING_TASKBAR()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {p6}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Z:Lkotlinx/coroutines/flow/StateFlow;

    new-instance p1, Lxd/r;

    invoke-direct {p1, p6, p2}, Lxd/r;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_2
    invoke-static {p6}, Lxd/r0;->d(Lxd/r0;)V

    iget-object v0, p6, Lxd/r0;->v:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateVisibility$default(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;ZJILjava/lang/Object;)V

    return-void

    :cond_3
    const-string p0, "navigationBarButtonsLayout"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
