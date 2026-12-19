.class public final Lxb/v;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Z

.field public final synthetic h:Lxb/m0;


# direct methods
.method public constructor <init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxb/v;->h:Lxb/m0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lxb/v;

    iget-object p0, p0, Lxb/v;->h:Lxb/m0;

    invoke-direct {v0, p0, p2}, Lxb/v;-><init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    iput-boolean p0, v0, Lxb/v;->e:Z

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lxb/v;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxb/v;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxb/v;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lxb/v;->e:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IsShowDropTargetBar "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lxb/v;->h:Lxb/m0;

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object p1, p0, Lxb/m0;->I:Lrb/a;

    if-eqz p1, :cond_0

    iget-object v1, p1, Lrb/a;->e:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getOnHidden()Lum/a;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    const-string v2, "dropTargetBar.root"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeView(Landroid/view/View;Landroid/view/View;)V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    sget v1, Lrb/a;->i:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v1

    const/4 v2, 0x0

    const v3, 0x7f0d005b

    invoke-static {p1, v3, v0, v2, v1}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lrb/a;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v2

    const-string v3, "root"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2, v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iput-object p1, p0, Lxb/m0;->I:Lrb/a;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lxb/g;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lxb/g;-><init>(Lxb/m0;I)V

    const-wide/16 v1, 0x1

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lxb/m0;->I:Lrb/a;

    if-eqz p1, :cond_5

    new-instance v1, Lxb/u;

    invoke-direct {v1, p1, p0}, Lxb/u;-><init>(Lrb/a;Lxb/m0;)V

    iget-object p0, p1, Lrb/a;->h:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz p1, :cond_4

    new-instance v0, Li1/a;

    const/16 v2, 0x10

    invoke-direct {v0, v2, p0, v1}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-boolean p0, p1, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e:Z

    if-nez p0, :cond_3

    iget-boolean p0, p1, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->k:Z

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Li1/a;->invoke()Ljava/lang/Object;

    goto :goto_1

    :cond_3
    :goto_0
    iput-object v0, p1, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->p:Lum/a;

    goto :goto_1

    :cond_4
    const-string p0, "dropTarget"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
