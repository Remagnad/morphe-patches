.class public final Ls8/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lh5/c;
.implements Lcom/honeyspace/sdk/transition/ShellTransitions;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final synthetic e:Lh5/c;

.field public final h:Ljava/lang/String;

.field public i:Lh5/c;

.field public j:Landroid/os/IBinder;

.field public final k:Ljava/util/LinkedHashMap;


# direct methods
.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    new-instance v0, Lh5/a;

    invoke-direct {v0}, Lh5/a;-><init>()V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ls8/l;->e:Lh5/c;

    const-string v1, "ShellTransitionsImpl"

    iput-object v1, p0, Ls8/l;->h:Ljava/lang/String;

    iput-object v0, p0, Ls8/l;->i:Lh5/c;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Ls8/l;->k:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final N(Landroid/window/RemoteTransition;)V
    .locals 0

    iget-object p0, p0, Ls8/l;->e:Lh5/c;

    invoke-interface {p0, p1}, Lh5/c;->N(Landroid/window/RemoteTransition;)V

    return-void
.end method

.method public final Y()V
    .locals 3

    iget-object v0, p0, Ls8/l;->j:Landroid/os/IBinder;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v1, p0, Ls8/l;->i:Lh5/c;

    instance-of v2, v1, Lh5/a;

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v1}, Lh5/c;->u()Landroid/os/IBinder;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setDefaultApplyToken(Landroid/os/IBinder;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to set Token : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Ls8/l;->e:Lh5/c;

    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ls8/l;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final registerRemoteTransition(Landroid/window/RemoteTransition;Landroid/window/TransitionFilter;)V
    .locals 2

    const-string v0, "registerRemoteTransition, remoteTransition: "

    const-string v1, "remoteTransition"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "filter"

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Ls8/l;->i:Lh5/c;

    invoke-interface {v0, p1, p2}, Lh5/c;->w(Landroid/window/RemoteTransition;Landroid/window/TransitionFilter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p0, p0, Ls8/l;->k:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setProxy(Lh5/c;)V
    .locals 2

    const-string v0, "proxy"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setProxy() called with: binder = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p1, p0, Ls8/l;->i:Lh5/c;

    new-instance p1, Ljava/util/LinkedHashMap;

    iget-object v0, p0, Ls8/l;->k:Ljava/util/LinkedHashMap;

    invoke-direct {p1, v0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/window/RemoteTransition;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/window/TransitionFilter;

    invoke-virtual {p0, v1, v0}, Ls8/l;->registerRemoteTransition(Landroid/window/RemoteTransition;Landroid/window/TransitionFilter;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ls8/l;->Y()V

    return-void
.end method

.method public final shareTransactionQueue()V
    .locals 1

    iget-object v0, p0, Ls8/l;->j:Landroid/os/IBinder;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->getDefaultApplyToken()Landroid/os/IBinder;

    move-result-object v0

    iput-object v0, p0, Ls8/l;->j:Landroid/os/IBinder;

    :cond_0
    invoke-virtual {p0}, Ls8/l;->Y()V

    return-void
.end method

.method public final u()Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Ls8/l;->e:Lh5/c;

    invoke-interface {p0}, Lh5/c;->u()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final unregisterRemoteTransition(Landroid/window/RemoteTransition;)V
    .locals 2

    const-string v0, "unregisterRemoteTransition, remoteTransition: "

    const-string v1, "remoteTransition"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Ls8/l;->i:Lh5/c;

    invoke-interface {v0, p1}, Lh5/c;->N(Landroid/window/RemoteTransition;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p0, p0, Ls8/l;->k:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final unshareTransactionQueue()V
    .locals 1

    iget-object v0, p0, Ls8/l;->j:Landroid/os/IBinder;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {v0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setDefaultApplyToken(Landroid/os/IBinder;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ls8/l;->j:Landroid/os/IBinder;

    return-void
.end method

.method public final w(Landroid/window/RemoteTransition;Landroid/window/TransitionFilter;)V
    .locals 0

    iget-object p0, p0, Ls8/l;->e:Lh5/c;

    invoke-interface {p0, p1, p2}, Lh5/c;->w(Landroid/window/RemoteTransition;Landroid/window/TransitionFilter;)V

    return-void
.end method
