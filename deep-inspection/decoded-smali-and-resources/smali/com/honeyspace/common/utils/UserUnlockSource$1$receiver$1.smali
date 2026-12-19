.class final Lcom/honeyspace/common/utils/UserUnlockSource$1$receiver$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/f;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/UserUnlockSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/f;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/common/utils/UserUnlockSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/UserUnlockSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1$receiver$1;->this$0:Lcom/honeyspace/common/utils/UserUnlockSource;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/content/Context;

    check-cast p2, Landroid/content/Intent;

    check-cast p3, Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/common/utils/UserUnlockSource$1$receiver$1;->invoke(Landroid/content/Context;Landroid/content/Intent;Landroid/content/BroadcastReceiver;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/content/Context;Landroid/content/Intent;Landroid/content/BroadcastReceiver;)V
    .locals 6

    const-string v0, "<anonymous parameter 0>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "<anonymous parameter 1>"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "receiver"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p1, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1$receiver$1;->this$0:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-static {p1}, Lcom/honeyspace/common/utils/UserUnlockSource;->access$getApplicationScope$p(Lcom/honeyspace/common/utils/UserUnlockSource;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/UserUnlockSource$1$receiver$1$1;

    iget-object p1, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1$receiver$1;->this$0:Lcom/honeyspace/common/utils/UserUnlockSource;

    const/4 p2, 0x0

    invoke-direct {v3, p1, p2}, Lcom/honeyspace/common/utils/UserUnlockSource$1$receiver$1$1;-><init>(Lcom/honeyspace/common/utils/UserUnlockSource;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 3
    iget-object p0, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1$receiver$1;->this$0:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-static {p0}, Lcom/honeyspace/common/utils/UserUnlockSource;->access$getContext$p(Lcom/honeyspace/common/utils/UserUnlockSource;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
