.class public abstract Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;
.super Landroid/content/ContextWrapper;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "SandboxContext"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SandboxContext"


# instance fields
.field protected final mAllowedObjects:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;",
            ">;"
        }
    .end annotation
.end field

.field private final mDestroyLock:Ljava/lang/Object;

.field private mDestroyed:Z

.field protected final mObjectMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected final mOrderedObjects:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public varargs constructor <init>(Landroid/content/Context;[Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mObjectMap:Ljava/util/Map;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mOrderedObjects:Ljava/util/ArrayList;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mDestroyLock:Ljava/lang/Object;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mDestroyed:Z

    new-instance p1, Ljava/util/HashSet;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mAllowedObjects:Ljava/util/Set;

    return-void
.end method

.method public static synthetic a(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->lambda$getObject$0(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic b(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->getObject(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private getObject(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/android/systemui/plugins/omni/MainThreadInitializedObject<",
            "TT;>;",
            "Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider<",
            "TT;>;)TT;"
        }
    .end annotation

    const-string v0, "Leaking unknown objects "

    iget-object v1, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mDestroyLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-boolean v2, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mDestroyed:Z

    if-eqz v2, :cond_0

    const-string v2, "SandboxContext"

    const-string v3, "Static object access with a destroyed context"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v2, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mObjectMap:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    monitor-exit v1

    return-object v2

    :cond_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-ne v2, v3, :cond_4

    invoke-virtual {p0, p2}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->createObject(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mAllowedObjects:Ljava/util/Set;

    invoke-interface {v3, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    instance-of v3, v2, Landroid/media/permission/SafeCloseable;

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "  "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_0
    iget-object p2, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mObjectMap:Ljava/util/Map;

    invoke-interface {p2, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mOrderedObjects:Ljava/util/ArrayList;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v1

    return-object v2

    :cond_4
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    sget-object v0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->MAIN_EXECUTOR:Lcom/android/systemui/plugins/omni/LooperExecutor;

    new-instance v1, La4/k;

    const/4 v2, 0x2

    invoke-direct {v1, p0, p1, p2, v2}, La4/k;-><init>(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/AbstractExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private synthetic lambda$getObject$0(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->getObject(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createObject(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider<",
            "TT;>;)TT;"
        }
    .end annotation

    invoke-interface {p1, p0}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;->get(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getApplicationContext()Landroid/content/Context;
    .locals 0

    return-object p0
.end method

.method public onDestroy()V
    .locals 5

    iget-object v0, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mDestroyLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mOrderedObjects:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    if-ltz v1, :cond_1

    iget-object v3, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mOrderedObjects:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Landroid/media/permission/SafeCloseable;

    if-eqz v4, :cond_0

    check-cast v3, Landroid/media/permission/SafeCloseable;

    invoke-interface {v3}, Landroid/media/permission/SafeCloseable;->close()V

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    iput-boolean v2, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->mDestroyed:Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
