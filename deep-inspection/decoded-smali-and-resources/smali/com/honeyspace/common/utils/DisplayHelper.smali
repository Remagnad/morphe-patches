.class public final Lcom/honeyspace/common/utils/DisplayHelper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/utils/DisplayHelper$Companion;,
        Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;,
        Lcom/honeyspace/common/utils/DisplayHelper$Event;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/utils/DisplayHelper$Companion;

.field private static final DISPLAY_CATEGORY_DESKTOP:Ljava/lang/String; = "com.samsung.android.hardware.display.category.DESKTOP"

.field private static final INVALID_DISPLAY_ID:I = -0x1


# instance fields
.field private final context:Landroid/content/Context;

.field private final displayEvent:Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final displayManager$delegate:Lmm/d;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/utils/DisplayHelper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/DisplayHelper$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/utils/DisplayHelper;->Companion:Lcom/honeyspace/common/utils/DisplayHelper$Companion;

    return-void
.end method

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

    iput-object p1, p0, Lcom/honeyspace/common/utils/DisplayHelper;->context:Landroid/content/Context;

    const-string p1, "DisplayHelper"

    iput-object p1, p0, Lcom/honeyspace/common/utils/DisplayHelper;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/common/utils/DisplayHelper$displayManager$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/common/utils/DisplayHelper$displayManager$2;-><init>(Lcom/honeyspace/common/utils/DisplayHelper;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/DisplayHelper;->displayManager$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/common/utils/DisplayHelper$displayEvent$1;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/honeyspace/common/utils/DisplayHelper$displayEvent$1;-><init>(Lcom/honeyspace/common/utils/DisplayHelper;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/DisplayHelper;->displayEvent:Lkotlinx/coroutines/flow/Flow;

    return-void
.end method

.method public static final synthetic access$getDisplayManager(Lcom/honeyspace/common/utils/DisplayHelper;)Landroid/hardware/display/DisplayManager;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object p0

    return-object p0
.end method

.method private final getDisplayManager()Landroid/hardware/display/DisplayManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper;->displayManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/display/DisplayManager;

    return-object p0
.end method

.method private final requireClassicDeXDisplay()Landroid/view/Display;
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getClassicDexDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot resolve DeX Display"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final getBuiltInDisplay()Landroid/view/Display;
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p0

    const-string v0, "displayManager.getDisplay(Display.DEFAULT_DISPLAY)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getClassicDexActivityOptions()Landroid/app/ActivityOptions;
    .locals 3

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->getLaunchDisplayId()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getClassicDexDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    :cond_0
    return-object v0
.end method

.method public final getClassicDexDisplay()Landroid/view/Display;
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object p0

    const-string v0, "com.samsung.android.hardware.display.category.DESKTOP"

    invoke-virtual {p0, v0}, Landroid/hardware/display/DisplayManager;->getDisplays(Ljava/lang/String;)[Landroid/view/Display;

    move-result-object p0

    const-string v0, "displayManager.getDispla\u2026DISPLAY_CATEGORY_DESKTOP)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lnm/j;->g1([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/Display;

    return-object p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getDisplayEvent()Lkotlinx/coroutines/flow/Flow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper;->displayEvent:Lkotlinx/coroutines/flow/Flow;

    return-object p0
.end method

.method public final getFocusedDisplay()Landroid/view/Display;
    .locals 1

    invoke-static {}, Lcom/android/systemui/shared/system/WindowManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/WindowManagerWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/shared/system/WindowManagerWrapper;->getFocusedDisplayId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/utils/DisplayHelper;->isClassicDeXDisplayId(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getClassicDexDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Required value was null."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getBuiltInDisplay()Landroid/view/Display;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isClassicDeXDisplayId(I)Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getClassicDexDisplay()Landroid/view/Display;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    if-ne p1, p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public final isDefaultDisplayOff(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getState()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    move v0, p1

    :cond_0
    return v0
.end method

.method public final requireClassicDexDisplayId()I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->requireClassicDeXDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    return p0
.end method
