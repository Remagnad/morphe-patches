.class public final Lr8/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Z

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Leb/i1;ZLeb/w2;Lcom/honeyspace/common/utils/AccessibilityUtils;Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lr8/k;->e:I

    .line 1
    iput-object p1, p0, Lr8/k;->i:Ljava/lang/Object;

    iput-boolean p2, p0, Lr8/k;->h:Z

    iput-object p3, p0, Lr8/k;->j:Ljava/lang/Object;

    iput-object p4, p0, Lr8/k;->k:Ljava/lang/Object;

    iput-object p5, p0, Lr8/k;->l:Ljava/lang/Object;

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lkotlin/jvm/internal/v;Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;ZLr8/n;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lr8/k;->e:I

    .line 3
    iput-object p1, p0, Lr8/k;->i:Ljava/lang/Object;

    iput-object p2, p0, Lr8/k;->j:Ljava/lang/Object;

    iput-object p3, p0, Lr8/k;->k:Ljava/lang/Object;

    iput-boolean p4, p0, Lr8/k;->h:Z

    iput-object p5, p0, Lr8/k;->l:Ljava/lang/Object;

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    iget p0, p0, Lr8/k;->e:I

    const-string v0, "animator"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 7

    iget v0, p0, Lr8/k;->e:I

    iget-boolean v1, p0, Lr8/k;->h:Z

    const/4 v2, 0x1

    iget-object v3, p0, Lr8/k;->k:Ljava/lang/Object;

    iget-object v4, p0, Lr8/k;->j:Ljava/lang/Object;

    iget-object v5, p0, Lr8/k;->l:Ljava/lang/Object;

    iget-object p0, p0, Lr8/k;->i:Ljava/lang/Object;

    const-string v6, "animator"

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lkotlin/jvm/internal/v;

    iget-boolean p1, p0, Lkotlin/jvm/internal/v;->e:Z

    if-nez p1, :cond_2

    check-cast v4, Lcom/honeyspace/sdk/HoneyScreen;

    check-cast v3, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    const/4 p1, 0x0

    invoke-interface {v4, v3, p1, v2, v1}, Lcom/honeyspace/sdk/HoneyScreen;->playContentAnimator(Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZ)V

    move-object p1, v5

    check-cast p1, Lr8/n;

    iget-object p1, p1, Lr8/n;->h:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    const-string v0, "screenMap.values"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/sdk/AppTransitionListener;

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/AppTransitionListener;

    invoke-interface {v0}, Lcom/honeyspace/sdk/AppTransitionListener;->onTransitionAnimEnd()V

    goto :goto_1

    :cond_2
    check-cast v5, Lr8/n;

    iget-boolean p0, p0, Lkotlin/jvm/internal/v;->e:Z

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "transitionAnimator is ended, onCancel: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :goto_2
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Leb/i1;

    invoke-interface {p0}, Leb/i1;->b()V

    if-nez v1, :cond_3

    check-cast v4, Leb/w2;

    check-cast v3, Lcom/honeyspace/common/utils/AccessibilityUtils;

    check-cast v5, Landroid/content/Context;

    const/4 p0, 0x0

    invoke-virtual {v4, v5, v3, p0}, Leb/w2;->b(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)V

    iget-object p0, v4, Leb/w2;->n:Leb/w0;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Leb/w0;->dismiss()V

    goto :goto_4

    :cond_3
    check-cast v4, Leb/w2;

    check-cast v3, Lcom/honeyspace/common/utils/AccessibilityUtils;

    check-cast v5, Landroid/content/Context;

    invoke-virtual {v4, v5, v3, v2}, Leb/w2;->b(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)V

    iget-object p0, v4, Leb/w2;->h:Leb/u1;

    const/4 p1, 0x0

    if-eqz p0, :cond_4

    invoke-interface {p0}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    goto :goto_3

    :cond_4
    move-object p0, p1

    :goto_3
    if-eqz p0, :cond_6

    iget-object v0, v4, Leb/w2;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    if-eqz v0, :cond_5

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    const-string v2, "com.samsung.app.honeyspace.edge.EDGE_OPENED"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v1, Leb/t2;

    invoke-direct {v1, v4, v5, v3, p1}, Leb/t2;-><init>(Leb/w2;Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    goto :goto_4

    :cond_5
    const-string p0, "broadcastDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_6
    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    iget p0, p0, Lr8/k;->e:I

    const-string v0, "animator"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    iget p0, p0, Lr8/k;->e:I

    const-string v0, "animator"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
