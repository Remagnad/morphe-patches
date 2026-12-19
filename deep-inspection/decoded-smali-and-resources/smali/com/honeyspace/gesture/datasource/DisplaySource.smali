.class public final Lcom/honeyspace/gesture/datasource/DisplaySource;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/datasource/DisplaySource$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final CONFIG_NAVBAR_CAN_MOVE:Ljava/lang/String; = "config_navBarCanMove"

.field public static final Companion:Lcom/honeyspace/gesture/datasource/DisplaySource$Companion;


# instance fields
.field private final context:Landroid/content/Context;

.field private final displayManager$delegate:Lmm/d;

.field private final info:Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/gesture/entity/DisplayInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private final windowContext$delegate:Lmm/d;

.field private final windowManager$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/datasource/DisplaySource$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/datasource/DisplaySource$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/datasource/DisplaySource;->Companion:Lcom/honeyspace/gesture/datasource/DisplaySource$Companion;

    return-void
.end method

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

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->context:Landroid/content/Context;

    const-string p1, "DisplaySource"

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/gesture/datasource/DisplaySource$displayManager$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/datasource/DisplaySource$displayManager$2;-><init>(Lcom/honeyspace/gesture/datasource/DisplaySource;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->displayManager$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/gesture/datasource/DisplaySource$windowContext$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/datasource/DisplaySource$windowContext$2;-><init>(Lcom/honeyspace/gesture/datasource/DisplaySource;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->windowContext$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/gesture/datasource/DisplaySource$windowManager$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/datasource/DisplaySource$windowManager$2;-><init>(Lcom/honeyspace/gesture/datasource/DisplaySource;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->windowManager$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/gesture/datasource/DisplaySource$info$1;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/honeyspace/gesture/datasource/DisplaySource$info$1;-><init>(Lcom/honeyspace/gesture/datasource/DisplaySource;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/gesture/datasource/DisplaySource$info$2;

    invoke-direct {v1, p0, v0}, Lcom/honeyspace/gesture/datasource/DisplaySource$info$2;-><init>(Lcom/honeyspace/gesture/datasource/DisplaySource;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v1}, Lkotlinx/coroutines/flow/FlowKt;->onStart(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->info:Lkotlinx/coroutines/flow/Flow;

    return-void
.end method

.method public static final synthetic access$createWindowContext(Lcom/honeyspace/gesture/datasource/DisplaySource;I)Landroid/content/Context;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/datasource/DisplaySource;->createWindowContext(I)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/gesture/datasource/DisplaySource;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getWindowContext(Lcom/honeyspace/gesture/datasource/DisplaySource;)Landroid/content/Context;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private final createWindowContext(I)Landroid/content/Context;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->context:Landroid/content/Context;

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p0

    const-string p1, "context.createWindowCont\u2026           null\n        )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getDisplayManager()Landroid/hardware/display/DisplayManager;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->displayManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-displayManager>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/hardware/display/DisplayManager;

    return-object p0
.end method

.method private final getResId(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "android"

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private final getWindowContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->windowContext$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method

.method private final getWindowManager()Landroid/view/WindowManager;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->windowManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-windowManager>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/WindowManager;

    return-object p0
.end method

.method private final loadDisplayCutout()Landroid/view/DisplayCutout;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    return-object p0
.end method

.method private final loadDisplayId()I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final loadDisplayRotation()I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->getWindowContext()Landroid/content/Context;

    move-result-object p0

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

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method private final loadIsTablet()Z
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p0

    return p0
.end method

.method private final loadNavbarCanMove()Z
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->getWindowContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "config_navBarCanMove"

    const-string v2, "bool"

    invoke-direct {p0, v1, v2}, Lcom/honeyspace/gesture/datasource/DisplaySource;->getResId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final getInfo()Lkotlinx/coroutines/flow/Flow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/gesture/entity/DisplayInfo;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->info:Lkotlinx/coroutines/flow/Flow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/DisplaySource;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final loadInfo()Lcom/honeyspace/gesture/entity/DisplayInfo;
    .locals 8

    new-instance v7, Lcom/honeyspace/gesture/entity/DisplayInfo;

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->loadDisplayRotation()I

    move-result v1

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->loadDisplayId()I

    move-result v2

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->loadDisplaySize()Landroid/graphics/Point;

    move-result-object v3

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->loadDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v4

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->loadNavbarCanMove()Z

    move-result v5

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->loadIsTablet()Z

    move-result v6

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/gesture/entity/DisplayInfo;-><init>(IILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZ)V

    return-object v7
.end method
