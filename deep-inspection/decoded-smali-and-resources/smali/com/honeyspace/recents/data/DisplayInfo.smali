.class public final Lcom/honeyspace/recents/data/DisplayInfo;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final displayManager$delegate:Lmm/d;

.field private final tag:Ljava/lang/String;

.field private final windowContext$delegate:Lmm/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/recents/data/DisplayInfo;->context:Landroid/content/Context;

    const-string p1, "DisplayInfo"

    iput-object p1, p0, Lcom/honeyspace/recents/data/DisplayInfo;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/recents/data/DisplayInfo$displayManager$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/recents/data/DisplayInfo$displayManager$2;-><init>(Lcom/honeyspace/recents/data/DisplayInfo;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/recents/data/DisplayInfo;->displayManager$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/recents/data/DisplayInfo$windowContext$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/recents/data/DisplayInfo$windowContext$2;-><init>(Lcom/honeyspace/recents/data/DisplayInfo;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/recents/data/DisplayInfo;->windowContext$delegate:Lmm/d;

    return-void
.end method

.method public static final synthetic access$createWindowContext(Lcom/honeyspace/recents/data/DisplayInfo;)Landroid/content/Context;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/recents/data/DisplayInfo;->createWindowContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/recents/data/DisplayInfo;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/data/DisplayInfo;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getWindowContext(Lcom/honeyspace/recents/data/DisplayInfo;)Landroid/content/Context;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/recents/data/DisplayInfo;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private final createWindowContext()Landroid/content/Context;
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/recents/data/DisplayInfo;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/recents/data/DisplayInfo;->context:Landroid/content/Context;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "context.createWindowCont\u2026           null\n        )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getDisplayManager()Landroid/hardware/display/DisplayManager;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/recents/data/DisplayInfo;->displayManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-displayManager>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/hardware/display/DisplayManager;

    return-object p0
.end method

.method private final getWindowContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/data/DisplayInfo;->windowContext$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public final createCallback()Lkotlinx/coroutines/flow/Flow;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/recents/data/DisplayInfo$createCallback$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/honeyspace/recents/data/DisplayInfo$createCallback$1;-><init>(Lcom/honeyspace/recents/data/DisplayInfo;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/data/DisplayInfo;->tag:Ljava/lang/String;

    return-object p0
.end method
