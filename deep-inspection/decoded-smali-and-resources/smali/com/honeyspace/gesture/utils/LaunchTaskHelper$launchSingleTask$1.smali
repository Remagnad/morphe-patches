.class final Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->launchSingleTask(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lum/a;)V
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
    c = "com.honeyspace.gesture.utils.LaunchTaskHelper$launchSingleTask$1"
    f = "LaunchTaskHelper.kt"
    i = {}
    l = {
        0x74
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $finishCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field final synthetic $options:Landroid/app/ActivityOptions;

.field final synthetic $task:Lcom/android/systemui/shared/recents/model/Task;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/android/systemui/shared/recents/model/Task;Landroid/app/ActivityOptions;Lum/a;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/utils/LaunchTaskHelper;",
            "Lcom/android/systemui/shared/recents/model/Task;",
            "Landroid/app/ActivityOptions;",
            "Lum/a;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->this$0:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    iput-object p2, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->$task:Lcom/android/systemui/shared/recents/model/Task;

    iput-object p3, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->$options:Landroid/app/ActivityOptions;

    iput-object p4, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->$finishCallback:Lum/a;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance p1, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;

    iget-object v1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->this$0:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    iget-object v2, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->$task:Lcom/android/systemui/shared/recents/model/Task;

    iget-object v3, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->$options:Landroid/app/ActivityOptions;

    iget-object v4, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->$finishCallback:Lum/a;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;-><init>(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/android/systemui/shared/recents/model/Task;Landroid/app/ActivityOptions;Lum/a;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->label:I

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

    iget-object p1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->this$0:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    invoke-static {p1}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->access$getHoneySystemController(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p1

    iget-object v1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->$task:Lcom/android/systemui/shared/recents/model/Task;

    iget-object v1, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    const-string v3, "task.key"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->$options:Landroid/app/ActivityOptions;

    invoke-interface {p1, v1, v3}, Lcom/honeyspace/sdk/HoneySystemController;->startActivityFromRecents(Lcom/android/systemui/shared/recents/model/Task$TaskKey;Landroid/app/ActivityOptions;)Z

    iget-object p1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->this$0:Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    invoke-static {p1}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->access$getMainDispatcher$p(Lcom/honeyspace/gesture/utils/LaunchTaskHelper;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1$1;

    iget-object v3, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->$finishCallback:Lum/a;

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1$1;-><init>(Lum/a;Lkotlin/coroutines/Continuation;)V

    iput v2, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$launchSingleTask$1;->label:I

    invoke-static {p1, v1, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
