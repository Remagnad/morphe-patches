.class public final Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/ShellTransitionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "OpeningTransitionInfo"
.end annotation


# instance fields
.field private animationOngoing:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private animationOngoingJob:Lkotlinx/coroutines/Job;

.field private final endCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private openCallbackWaitingJob:Lkotlinx/coroutines/Job;

.field private final openDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

.field private openOngoing:Z

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;

.field private final type:Lcom/honeyspace/sdk/transition/ShellTransition$Type;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/sdk/transition/ShellTransition$Type;Lum/a;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;",
            "Lcom/honeyspace/sdk/transition/ShellTransition$Type;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "openDelegate"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "type"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "endCallback"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->openDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    iput-object p4, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->type:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    iput-object p5, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->endCallback:Lum/a;

    sget-object p3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->animationOngoing:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->openOngoing:Z

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getMainImmediateDispatcher$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1;

    const/4 p3, 0x0

    invoke-direct {v3, p0, p1, p3}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;Lcom/honeyspace/transition/ShellTransitionManager;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v0, p2

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->animationOngoingJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getAnimationOngoingJob$p(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)Lkotlinx/coroutines/Job;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->animationOngoingJob:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public static final synthetic access$getEndCallback$p(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)Lum/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->endCallback:Lum/a;

    return-object p0
.end method

.method public static final synthetic access$getOpenCallbackWaitingJob$p(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)Lkotlinx/coroutines/Job;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->openCallbackWaitingJob:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public static final synthetic access$getScope$p(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public static final synthetic access$setOpenCallbackWaitingJob$p(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;Lkotlinx/coroutines/Job;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->openCallbackWaitingJob:Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final getAnimationOngoing()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->animationOngoing:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final getCornerRadius()F
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->animationOngoing:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->openDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    invoke-interface {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->getCornerRadius()F

    move-result p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getContext$p(Lcom/honeyspace/transition/ShellTransitionManager;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/shared/system/QuickStepContract;->getWindowCornerRadius(Landroid/content/Context;)F

    move-result p0

    :goto_0
    return p0
.end method

.method public final getCurrentRect()Landroid/graphics/RectF;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->animationOngoing:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->openDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    invoke-interface {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->getCurrentRect()Landroid/graphics/RectF;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    :goto_0
    return-object p0
.end method

.method public final getOpenDelegate()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->openDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    return-object p0
.end method

.method public final getOpenOngoing()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->openOngoing:Z

    return p0
.end method

.method public final getProgress()Lmm/f;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmm/f;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->animationOngoing:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->openDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    invoke-interface {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->getProgress()Lmm/f;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance p0, Lmm/f;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-object p0
.end method

.method public final getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->type:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    return-object p0
.end method

.method public final setAnimationOngoing(Lkotlinx/coroutines/flow/MutableStateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->animationOngoing:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-void
.end method

.method public final setOpenOngoing(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->openOngoing:Z

    return-void
.end method
