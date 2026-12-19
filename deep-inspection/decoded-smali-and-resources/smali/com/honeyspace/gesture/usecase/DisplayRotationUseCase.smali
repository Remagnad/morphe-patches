.class public final Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private _displayRotation:I

.field private final context:Landroid/content/Context;

.field private final displayRepository:Lcom/honeyspace/gesture/repository/display/DisplayRepository;

.field private final tag:Ljava/lang/String;

.field private final userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/gesture/repository/display/DisplayRepository;)V
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userUnlockSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayRepository"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    iput-object p4, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->displayRepository:Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    const-string p1, "DisplayRotationUseCase"

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->tag:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase$1;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase$1;-><init>(Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p2

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getDisplayRepository$p(Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;)Lcom/honeyspace/gesture/repository/display/DisplayRepository;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->displayRepository:Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    return-object p0
.end method

.method public static final synthetic access$set_displayRotation$p(Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->_displayRotation:I

    return-void
.end method

.method private final getSystemController()Lcom/honeyspace/sdk/HoneySystemController;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySystemController$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getDisplayRotation()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->_displayRotation:I

    return p0
.end method

.method public final getHomeRotation()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemController;->getCurrentRootTarget()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result v1

    :cond_1
    return v1
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final rotationSame()Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->getHomeRotation()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->getDisplayRotation()I

    move-result p0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
