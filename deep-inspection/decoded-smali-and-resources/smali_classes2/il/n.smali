.class public final Lil/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lj8/i;


# instance fields
.field public final synthetic a:Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;)V
    .locals 0

    iput-object p1, p0, Lil/n;->a:Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/common/utils/BnrUtils$BnrResult;Z)V
    .locals 8

    const-string p2, "result"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p2, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    iget-object p0, p0, Lil/n;->a:Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;

    iget-object v0, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->k:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p2, v0}, Lcom/honeyspace/common/utils/BnrUtils;->resetSmartSwitchStartKey(Landroid/content/Context;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lil/m;

    invoke-direct {v5, p0, p1, v1}, Lil/m;-><init>(Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;Lcom/honeyspace/common/utils/BnrUtils$BnrResult;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
