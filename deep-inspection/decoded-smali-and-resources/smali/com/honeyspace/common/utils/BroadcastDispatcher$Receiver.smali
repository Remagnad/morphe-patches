.class final Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/utils/BroadcastDispatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "Receiver"
.end annotation


# instance fields
.field private final action:Ljava/lang/String;

.field private stickyIntent:Landroid/content/Intent;

.field final synthetic this$0:Lcom/honeyspace/common/utils/BroadcastDispatcher;

.field private final tokens:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/honeyspace/common/utils/BroadcastToken;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/BroadcastDispatcher;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-string v0, "action"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->this$0:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->action:Ljava/lang/String;

    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->tokens:Ljava/util/Set;

    return-void
.end method

.method private final register()V
    .locals 3

    new-instance v0, Landroid/content/IntentFilter;

    iget-object v1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->action:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->action:Ljava/lang/String;

    const-string v2, "android.intent.action.PACKAGE_"

    invoke-static {v1, v2}, Ldn/n;->F0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->this$0:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-static {v1}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->access$getContext$p(Lcom/honeyspace/common/utils/BroadcastDispatcher;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method private final unregister()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->this$0:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-static {v0}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->access$getContext$p(Lcom/honeyspace/common/utils/BroadcastDispatcher;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->action:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Trying to unregister unregistered receiver for action "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final addToken(Lcom/honeyspace/common/utils/BroadcastToken;)Z
    .locals 2

    const-string v0, "addToken "

    const-string v1, "broadcastToken"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->access$getMAX_SECTION_LEN$cp()I

    move-result v1

    invoke-static {v1, v0}, Ldn/o;->Q0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->tokens:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->tokens:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->register()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return v1

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->stickyIntent:Landroid/content/Intent;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->this$0:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-static {p0}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->access$getBroadcasts$p(Lcom/honeyspace/common/utils/BroadcastDispatcher;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p0

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    const-string v1, "singleton(element)"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lmm/f;

    invoke-direct {v1, v0, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p0, v1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public final getAction()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->action:Ljava/lang/String;

    return-object p0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->action:Ljava/lang/String;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->isInitialStickyBroadcast()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->stickyIntent:Landroid/content/Intent;

    if-eqz p1, :cond_3

    :cond_2
    iput-object p2, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->stickyIntent:Landroid/content/Intent;

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->this$0:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-static {p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->access$getBroadcasts$p(Lcom/honeyspace/common/utils/BroadcastDispatcher;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->tokens:Ljava/util/Set;

    invoke-static {p0}, Lnm/m;->a1(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p0

    new-instance v0, Lmm/f;

    invoke-direct {v0, p2, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    return-void
.end method

.method public final removeToken(Lcom/honeyspace/common/utils/BroadcastToken;)Z
    .locals 2

    const-string v0, "removeToken "

    const-string v1, "broadcastToken"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->access$getMAX_SECTION_LEN$cp()I

    move-result v1

    invoke-static {v1, v0}, Ldn/o;->Q0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->tokens:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->tokens:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->unregister()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-static {}, Landroid/os/Trace;->endSection()V

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->action:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->tokens:Ljava/util/Set;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Receiver("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", tokens="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
