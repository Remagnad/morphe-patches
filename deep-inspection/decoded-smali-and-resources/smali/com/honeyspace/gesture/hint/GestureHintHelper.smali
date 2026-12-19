.class public final Lcom/honeyspace/gesture/hint/GestureHintHelper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/hint/GestureHintHelper$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final ASSISTANT_TIME_OUT_MS:J = 0x1f4L

.field public static final Companion:Lcom/honeyspace/gesture/hint/GestureHintHelper$Companion;

.field private static final HINT_DISPLACEMENT_MIN:I = 0x2

.field public static final TYPE_BACK:I = 0x2

.field public static final TYPE_HOME:I = 0x1

.field public static final TYPE_NONE:I = -0x1

.field public static final TYPE_RECENT:I


# instance fields
.field private final context:Landroid/content/Context;

.field private final defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final downPos:Landroid/graphics/PointF;

.field private lastDisplacementY:I

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field public systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private final userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/hint/GestureHintHelper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/hint/GestureHintHelper$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->Companion:Lcom/honeyspace/gesture/hint/GestureHintHelper$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/utils/UserUnlockSource;)V
    .locals 1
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

    const-string v0, "defaultDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userUnlockSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p4, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    const-string p1, "GestureHintHelper"

    iput-object p1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->tag:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-virtual {p3, p1}, Lkotlinx/coroutines/CoroutineDispatcher;->limitedParallelism(I)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance p1, Landroid/graphics/PointF;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->downPos:Landroid/graphics/PointF;

    return-void
.end method

.method public static final synthetic access$getTaskbarController(Lcom/honeyspace/gesture/hint/GestureHintHelper;)Lcom/honeyspace/common/ui/taskbar/TaskbarController;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/hint/GestureHintHelper;->getTaskbarController()Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-result-object p0

    return-object p0
.end method

.method private final getDisplacementY(Landroid/view/MotionEvent;)I
    .locals 1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->downPos:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, v0

    float-to-int p1, p1

    iget v0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->lastDisplacementY:I

    add-int/lit8 v0, v0, -0x2

    if-le p1, v0, :cond_0

    move p1, v0

    :cond_0
    iput p1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->lastDisplacementY:I

    return p1
.end method

.method private final getTaskbarController()Lcom/honeyspace/common/ui/taskbar/TaskbarController;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getTaskBarController(I)Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-result-object p0

    return-object p0
.end method

.method private final moveDistance(ILandroid/view/MotionEvent;)V
    .locals 12

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->downPos:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    float-to-int v4, v0

    invoke-direct {p0, p2}, Lcom/honeyspace/gesture/hint/GestureHintHelper;->getDisplacementY(Landroid/view/MotionEvent;)I

    move-result v5

    iget-object p2, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v7, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v8, 0x0

    new-instance v9, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;

    const/4 v6, 0x0

    move-object v1, v9

    move-object v2, p0

    move v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;-><init>(Lcom/honeyspace/gesture/hint/GestureHintHelper;IIILkotlin/coroutines/Continuation;)V

    const/4 v10, 0x2

    const/4 v11, 0x0

    move-object v6, p2

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getDefaultDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public final getSystemUiProxy()Lcom/honeyspace/sdk/systemui/SystemUiProxy;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "systemUiProxy"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final onMotionEvent(ILandroid/view/MotionEvent;)V
    .locals 8

    const-string v0, "event"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 p1, 0x3

    if-eq v0, p1, :cond_2

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/hint/GestureHintHelper;->moveDistance(ILandroid/view/MotionEvent;)V

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/gesture/hint/GestureHintHelper$onMotionEvent$2;

    invoke-direct {v5, p0, v1}, Lcom/honeyspace/gesture/hint/GestureHintHelper$onMotionEvent$2;-><init>(Lcom/honeyspace/gesture/hint/GestureHintHelper;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->downPos:Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {v0, v2, p2}, Landroid/graphics/PointF;->set(FF)V

    const/4 p2, 0x0

    iput p2, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->lastDisplacementY:I

    iget-object v2, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/gesture/hint/GestureHintHelper$onMotionEvent$1;

    invoke-direct {v5, p0, p1, v1}, Lcom/honeyspace/gesture/hint/GestureHintHelper$onMotionEvent$1;-><init>(Lcom/honeyspace/gesture/hint/GestureHintHelper;ILkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    return-void
.end method

.method public final setSystemUiProxy(Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    return-void
.end method
