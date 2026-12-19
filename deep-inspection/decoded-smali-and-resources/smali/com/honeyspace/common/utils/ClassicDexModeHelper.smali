.class public final Lcom/honeyspace/common/utils/ClassicDexModeHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/utils/ClassicDexModeHelper$Companion;,
        Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.sec.android.app.dexonpc.contentprovider.multipreference.DOPProvider"

.field private static final COLUMN_VALUE:Ljava/lang/String; = "value"

.field public static final Companion:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Companion;

.field private static final OS_TYPE_CONTENT_URI:Landroid/net/Uri;

.field private static final SETTING_SOURCE_CONNECT_DEXONPC:I = 0x3

.field public static final SINK_MAC_OS_TYPE:Ljava/lang/String; = "MAC"

.field private static volumeButtonPosition:I


# instance fields
.field private final context:Landroid/content/Context;

.field private final desktopModeManager$delegate:Lmm/d;

.field private final dexModeState:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;",
            ">;"
        }
    .end annotation
.end field

.field private final displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->Companion:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Companion;

    const-string v0, "content://com.sec.android.app.dexonpc.contentprovider.multipreference.DOPProvider/string//DEXLIVE_PREFERENCE/SINK_OS_TYPE"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "parse(\"content://$AUTHOR\u2026PREFERENCE/SINK_OS_TYPE\")"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->OS_TYPE_CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/DisplayHelper;)V
    .locals 7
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

    const-string v0, "displayHelper"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    new-instance p1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$desktopModeManager$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$desktopModeManager$2;-><init>(Lcom/honeyspace/common/utils/ClassicDexModeHelper;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->desktopModeManager$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;

    const/4 p3, 0x0

    invoke-direct {p1, p0, p3}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;-><init>(Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    sget-object v0, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->WhileSubscribed$default(Lkotlinx/coroutines/flow/SharingStarted$Companion;JJILjava/lang/Object;)Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object p3

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->getCurrentMode()Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    move-result-object v0

    invoke-static {p1, p2, p3, v0}, Lkotlinx/coroutines/flow/FlowKt;->stateIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->dexModeState:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/common/utils/ClassicDexModeHelper;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getDesktopModeManager(Lcom/honeyspace/common/utils/ClassicDexModeHelper;)Lcom/samsung/android/desktopmode/SemDesktopModeManager;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->getDesktopModeManager()Lcom/samsung/android/desktopmode/SemDesktopModeManager;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$toDeXMode(Lcom/honeyspace/common/utils/ClassicDexModeHelper;I)Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->toDeXMode(I)Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    move-result-object p0

    return-object p0
.end method

.method private final getDesktopModeManager()Lcom/samsung/android/desktopmode/SemDesktopModeManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->desktopModeManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/desktopmode/SemDesktopModeManager;

    return-object p0
.end method

.method private final toDeXMode(I)Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;
    .locals 0

    const/16 p0, 0x65

    if-eq p1, p0, :cond_1

    const/16 p0, 0x66

    if-eq p1, p0, :cond_0

    sget-object p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;->INSTANCE:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$DUAL;->INSTANCE:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$DUAL;

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$STANDALONE;->INSTANCE:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$STANDALONE;

    :goto_0
    return-object p0
.end method


# virtual methods
.method public final getCurrentMode()Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->getDesktopModeManager()Lcom/samsung/android/desktopmode/SemDesktopModeManager;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/samsung/android/desktopmode/SemDesktopModeManager;->getDesktopModeState()Lcom/samsung/android/desktopmode/SemDesktopModeState;

    move-result-object v0

    if-eqz v0, :cond_3

    iget v1, v0, Lcom/samsung/android/desktopmode/SemDesktopModeState;->enabled:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lcom/samsung/android/desktopmode/SemDesktopModeState;->getDisplayType()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->toDeXMode(I)Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    move-result-object p0

    goto :goto_2

    :cond_2
    sget-object p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;->INSTANCE:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;

    :goto_2
    if-nez p0, :cond_5

    goto :goto_3

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "State is null"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_3
    sget-object p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;->INSTANCE:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;

    :cond_5
    return-object p0
.end method

.method public final getDexModeState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->dexModeState:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final isDualMode()Z
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->getCurrentMode()Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$DUAL;

    return p0
.end method

.method public final isExternalDexDisplayFocused()Z
    .locals 2

    :try_start_0
    const-string v0, "TaskSwitcherEventHandler isClassicDeXDisplayId"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->dexModeState:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$DUAL;->INSTANCE:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$DUAL;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-static {}, Lcom/android/systemui/shared/system/WindowManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/WindowManagerWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/shared/system/WindowManagerWrapper;->getFocusedDisplayId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/utils/DisplayHelper;->isClassicDeXDisplayId(I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return p0

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public final isStandAloneMode()Z
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->getCurrentMode()Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$STANDALONE;

    return p0
.end method
