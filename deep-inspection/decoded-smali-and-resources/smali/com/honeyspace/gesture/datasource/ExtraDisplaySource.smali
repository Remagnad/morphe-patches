.class public final Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final context:Landroid/content/Context;

.field private final deviceStateManager:Landroid/hardware/devicestate/DeviceStateManager;

.field private final displayManager$delegate:Lmm/d;

.field private foldState:I

.field private final info:Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final supportExtraDisplay:Z

.field private final tag:Ljava/lang/String;

.field private final windowContext$delegate:Lmm/d;

.field private final windowManager$delegate:Lmm/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->context:Landroid/content/Context;

    const-string p1, "ExtraDisplaySource"

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->tag:Ljava/lang/String;

    new-instance p1, Landroid/hardware/devicestate/DeviceStateManager;

    invoke-direct {p1}, Landroid/hardware/devicestate/DeviceStateManager;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->deviceStateManager:Landroid/hardware/devicestate/DeviceStateManager;

    new-instance p1, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$displayManager$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$displayManager$2;-><init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->displayManager$delegate:Lmm/d;

    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_EXTRA_DISPLAY()Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->supportExtraDisplay:Z

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->foldState:I

    new-instance p1, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$windowContext$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$windowContext$2;-><init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->windowContext$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$windowManager$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$windowManager$2;-><init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->windowManager$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;-><init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$2;

    invoke-direct {v1, p0, v0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$2;-><init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v1}, Lkotlinx/coroutines/flow/FlowKt;->onStart(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->info:Lkotlinx/coroutines/flow/Flow;

    return-void
.end method

.method public static final synthetic access$createWindowContext(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;I)Landroid/content/Context;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->createWindowContext(I)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getDeviceStateManager$p(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)Landroid/hardware/devicestate/DeviceStateManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->deviceStateManager:Landroid/hardware/devicestate/DeviceStateManager;

    return-object p0
.end method

.method public static final synthetic access$getSupportExtraDisplay$p(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->supportExtraDisplay:Z

    return p0
.end method

.method public static final synthetic access$getWindowContext(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)Landroid/content/Context;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setFoldState$p(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->foldState:I

    return-void
.end method

.method private final createWindowContext(I)Landroid/content/Context;
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->supportExtraDisplay:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->context:Landroid/content/Context;

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private final getDisplayManager()Landroid/hardware/display/DisplayManager;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->displayManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-displayManager>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/hardware/display/DisplayManager;

    return-object p0
.end method

.method private final getWindowContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->windowContext$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method

.method private final getWindowManager()Landroid/view/WindowManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->windowManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    return-object p0
.end method

.method private final loadDisplayCutout()Landroid/view/DisplayCutout;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final loadDisplayId()I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method private final loadDisplayRotation()I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final loadDisplaySize()Landroid/graphics/Point;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    if-eqz p0, :cond_0

    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/graphics/Point;

    const/4 p0, 0x0

    invoke-direct {v0, p0, p0}, Landroid/graphics/Point;-><init>(II)V

    :goto_0
    return-object v0
.end method


# virtual methods
.method public final getInfo()Lkotlinx/coroutines/flow/Flow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->info:Lkotlinx/coroutines/flow/Flow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final loadInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;
    .locals 13

    iget-boolean v0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->supportExtraDisplay:Z

    if-nez v0, :cond_0

    new-instance p0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    const/4 v2, -0x1

    const/4 v3, -0x1

    new-instance v4, Landroid/graphics/Point;

    const/4 v0, 0x0

    invoke-direct {v4, v0, v0}, Landroid/graphics/Point;-><init>(II)V

    const/4 v5, 0x0

    const/4 v6, -0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;-><init>(IILandroid/graphics/Point;Landroid/view/DisplayCutout;I)V

    return-object p0

    :cond_0
    new-instance v0, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->loadDisplayRotation()I

    move-result v8

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->loadDisplayId()I

    move-result v9

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->loadDisplaySize()Landroid/graphics/Point;

    move-result-object v10

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->loadDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v11

    iget v12, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->foldState:I

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;-><init>(IILandroid/graphics/Point;Landroid/view/DisplayCutout;I)V

    return-object v0
.end method
