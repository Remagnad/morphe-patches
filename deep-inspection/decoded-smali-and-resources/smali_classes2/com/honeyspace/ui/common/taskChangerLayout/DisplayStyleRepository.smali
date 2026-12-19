.class public final Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final applicationContext:Landroid/content/Context;

.field private final displayManager$delegate:Lmm/d;

.field private final info:Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;",
            ">;"
        }
    .end annotation
.end field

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

    const-string v0, "applicationContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->applicationContext:Landroid/content/Context;

    const-string p1, "DisplayStyleRepository"

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$displayManager$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$displayManager$2;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->displayManager$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$windowContext$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$windowContext$2;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->windowContext$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$windowManager$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$windowManager$2;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->windowManager$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$2;

    invoke-direct {v1, p0, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$2;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v1}, Lkotlinx/coroutines/flow/FlowKt;->onStart(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->info:Lkotlinx/coroutines/flow/Flow;

    return-void
.end method

.method public static final synthetic access$createWindowContext(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;I)Landroid/content/Context;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->createWindowContext(I)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getApplicationContext$p(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->applicationContext:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getWindowContext(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;)Landroid/content/Context;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$loadDisplayStyle(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;)Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->loadDisplayStyle()Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;

    move-result-object p0

    return-object p0
.end method

.method private final createWindowContext(I)Landroid/content/Context;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->applicationContext:Landroid/content/Context;

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p0

    const-string p1, "applicationContext.creat\u2026           null\n        )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getDisplayManager()Landroid/hardware/display/DisplayManager;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->displayManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-displayManager>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/hardware/display/DisplayManager;

    return-object p0
.end method

.method private final getWindowContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->windowContext$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method

.method private final getWindowManager()Landroid/view/WindowManager;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->windowManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-windowManager>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/WindowManager;

    return-object p0
.end method

.method private final loadDisplayInsetsIgnoreCutout()Landroid/graphics/Insets;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p0

    const-string v0, "windowManager.maximumWin\u2026displayCutout()\n        )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final loadDisplaySize()Landroid/graphics/Rect;
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getMaximumWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    return-object v0
.end method

.method private final loadDisplayStyle()Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->loadDisplaySize()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->loadDisplayInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;-><init>(Landroid/graphics/Rect;Landroid/graphics/Insets;)V

    return-object v0
.end method


# virtual methods
.method public final getInfo()Lkotlinx/coroutines/flow/Flow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->info:Lkotlinx/coroutines/flow/Flow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->tag:Ljava/lang/String;

    return-object p0
.end method
