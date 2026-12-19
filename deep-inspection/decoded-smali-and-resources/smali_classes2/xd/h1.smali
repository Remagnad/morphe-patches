.class public final Lxd/h1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

.field public final synthetic h:F

.field public final synthetic i:Z


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;FZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxd/h1;->e:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    iput p2, p0, Lxd/h1;->h:F

    iput-boolean p3, p0, Lxd/h1;->i:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lxd/h1;

    iget v0, p0, Lxd/h1;->h:F

    iget-boolean v1, p0, Lxd/h1;->i:Z

    iget-object p0, p0, Lxd/h1;->e:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    invoke-direct {p1, p0, v0, v1, p2}, Lxd/h1;-><init>(Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;FZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxd/h1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxd/h1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxd/h1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Landroidx/dynamicanimation/animation/q;

    new-instance v0, Landroidx/dynamicanimation/animation/p;

    invoke-direct {v0}, Landroidx/dynamicanimation/animation/p;-><init>()V

    invoke-direct {p1, v0}, Landroidx/dynamicanimation/animation/q;-><init>(Landroidx/dynamicanimation/animation/p;)V

    iget-object v0, p0, Lxd/h1;->e:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->getLayoutInfo()Lvd/d;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lvd/d;->v()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->getLayoutInfo()Lvd/d;

    move-result-object v3

    if-eqz v3, :cond_1

    iget v2, v3, Lvd/d;->t:I

    :cond_1
    int-to-float v1, v1

    const v3, 0x3fa66666    # 1.3f

    mul-float/2addr v1, v3

    int-to-float v2, v2

    add-float/2addr v1, v2

    new-instance v2, Landroidx/dynamicanimation/animation/r;

    invoke-direct {v2}, Landroidx/dynamicanimation/animation/r;-><init>()V

    const/high16 v3, 0x43480000    # 200.0f

    invoke-virtual {v2, v3}, Landroidx/dynamicanimation/animation/r;->b(F)V

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-virtual {v2, v3}, Landroidx/dynamicanimation/animation/r;->a(F)V

    iput-object v2, p1, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const v2, 0x3b03126f    # 0.002f

    invoke-virtual {p1, v2}, Landroidx/dynamicanimation/animation/k;->e(F)V

    new-instance v2, Lxd/g1;

    invoke-direct {v2, v0, v1}, Lxd/g1;-><init>(Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;F)V

    invoke-virtual {p1, v2}, Landroidx/dynamicanimation/animation/k;->b(Landroidx/dynamicanimation/animation/i;)V

    iget v1, p0, Lxd/h1;->h:F

    invoke-virtual {p1, v1}, Landroidx/dynamicanimation/animation/k;->g(F)V

    iget-boolean p0, p0, Lxd/h1;->i:Z

    if-eqz p0, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_1
    invoke-virtual {p1, v1}, Landroidx/dynamicanimation/animation/q;->k(F)V

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->setShowing(Z)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->getVisibilityChanged()Lum/c;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->i:Z

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p1, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object p1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->t:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz p1, :cond_4

    const/4 v2, 0x1

    invoke-static {p1, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_4
    if-eqz p0, :cond_5

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v6, Lxd/i1;

    invoke-direct {v6, v0, v1}, Lxd/i1;-><init>(Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    :cond_5
    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->t:Lkotlinx/coroutines/Job;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
