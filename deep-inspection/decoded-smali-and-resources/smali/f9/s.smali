.class public final Lf9/s;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/Runnable;

.field public final b:Ljava/lang/String;

.field public final c:Landroid/hardware/devicestate/DeviceStateManager;

.field public final d:Lkotlinx/coroutines/flow/SharedFlow;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceScope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "FoldStateManager"

    iput-object v0, p0, Lf9/s;->b:Ljava/lang/String;

    new-instance v0, Landroid/hardware/devicestate/DeviceStateManager;

    invoke-direct {v0}, Landroid/hardware/devicestate/DeviceStateManager;-><init>()V

    iput-object v0, p0, Lf9/s;->c:Landroid/hardware/devicestate/DeviceStateManager;

    new-instance v0, Lf9/r;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lf9/r;-><init>(Landroid/content/Context;Lf9/s;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    sget-object v0, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    invoke-virtual {v0}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->getEagerly()Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, p2, v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->shareIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;I)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p1

    iput-object p1, p0, Lf9/s;->d:Lkotlinx/coroutines/flow/SharedFlow;

    return-void
.end method

.method public static final synthetic a(Lf9/s;)Landroid/hardware/devicestate/DeviceStateManager;
    .locals 0

    iget-object p0, p0, Lf9/s;->c:Landroid/hardware/devicestate/DeviceStateManager;

    return-object p0
.end method
