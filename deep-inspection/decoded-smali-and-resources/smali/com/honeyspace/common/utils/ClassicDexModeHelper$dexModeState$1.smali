.class final Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/ClassicDexModeHelper;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/DisplayHelper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.common.utils.ClassicDexModeHelper$dexModeState$1"
    f = "ClassicDexModeHelper.kt"
    i = {}
    l = {
        0x49
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/common/utils/ClassicDexModeHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/utils/ClassicDexModeHelper;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->this$0:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public static synthetic a(Lkotlinx/coroutines/channels/ProducerScope;Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lcom/samsung/android/desktopmode/SemDesktopModeState;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->invokeSuspend$lambda$0(Lkotlinx/coroutines/channels/ProducerScope;Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lcom/samsung/android/desktopmode/SemDesktopModeState;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lkotlinx/coroutines/channels/ProducerScope;Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lcom/samsung/android/desktopmode/SemDesktopModeState;)V
    .locals 2

    iget v0, p2, Lcom/samsung/android/desktopmode/SemDesktopModeState;->enabled:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/samsung/android/desktopmode/SemDesktopModeState;->getDisplayType()I

    move-result p2

    invoke-static {p1, p2}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->access$toDeXMode(Lcom/honeyspace/common/utils/ClassicDexModeHelper;I)Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$ENTERING;

    invoke-virtual {p2}, Lcom/samsung/android/desktopmode/SemDesktopModeState;->getDisplayType()I

    move-result p2

    invoke-static {p1, p2}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->access$toDeXMode(Lcom/honeyspace/common/utils/ClassicDexModeHelper;I)Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$ENTERING;-><init>(Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;)V

    invoke-interface {p0, v0}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;->INSTANCE:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    new-instance v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;

    invoke-virtual {p2}, Lcom/samsung/android/desktopmode/SemDesktopModeState;->getDisplayType()I

    move-result p2

    invoke-static {p1, p2}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->access$toDeXMode(Lcom/honeyspace/common/utils/ClassicDexModeHelper;I)Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;-><init>(Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;)V

    invoke-interface {p0, v0}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;

    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->this$0:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;-><init>(Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/channels/ProducerScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->invoke(Lkotlinx/coroutines/channels/ProducerScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/channels/ProducerScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/channels/ProducerScope<",
            "-",
            "Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/channels/ProducerScope;

    iget-object v1, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->this$0:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    new-instance v3, Lcom/honeyspace/common/utils/a;

    invoke-direct {v3, p1, v1}, Lcom/honeyspace/common/utils/a;-><init>(Lkotlinx/coroutines/channels/ProducerScope;Lcom/honeyspace/common/utils/ClassicDexModeHelper;)V

    invoke-static {v1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->access$getDesktopModeManager(Lcom/honeyspace/common/utils/ClassicDexModeHelper;)Lcom/samsung/android/desktopmode/SemDesktopModeManager;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1, v3}, Lcom/samsung/android/desktopmode/SemDesktopModeManager;->registerListener(Lcom/samsung/android/desktopmode/SemDesktopModeManager$DesktopModeListener;)V

    :cond_2
    new-instance v1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1$1;

    iget-object v4, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->this$0:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    invoke-direct {v1, v4, v3}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1$1;-><init>(Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lcom/samsung/android/desktopmode/SemDesktopModeManager$DesktopModeListener;)V

    iput v2, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->label:I

    invoke-static {p1, v1, p0}, Lkotlinx/coroutines/channels/ProduceKt;->awaitClose(Lkotlinx/coroutines/channels/ProducerScope;Lum/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
