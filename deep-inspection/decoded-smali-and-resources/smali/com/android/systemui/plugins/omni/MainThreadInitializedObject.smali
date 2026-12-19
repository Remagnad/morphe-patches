.class public Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;,
        Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final MAIN_EXECUTOR:Lcom/android/systemui/plugins/omni/LooperExecutor;


# instance fields
.field private final mProvider:Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/android/systemui/plugins/omni/LooperExecutor;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/systemui/plugins/omni/LooperExecutor;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->MAIN_EXECUTOR:Lcom/android/systemui/plugins/omni/LooperExecutor;

    return-void
.end method

.method public constructor <init>(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->mProvider:Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;

    return-void
.end method

.method public static synthetic a(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;Landroid/content/Context;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->lambda$get$0(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$get$0(Landroid/content/Context;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->get(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public get(Landroid/content/Context;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")TT;"
        }
    .end annotation

    instance-of v0, p1, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;

    iget-object v0, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->mProvider:Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;

    invoke-static {p1, p0, v0}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->b(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->mValue:Ljava/lang/Object;

    if-nez v0, :cond_2

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->mProvider:Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;->get(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->mValue:Ljava/lang/Object;

    goto :goto_0

    :cond_1
    :try_start_0
    sget-object v0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->MAIN_EXECUTOR:Lcom/android/systemui/plugins/omni/LooperExecutor;

    new-instance v1, La4/f;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p0, p1}, La4/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/AbstractExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;->mValue:Ljava/lang/Object;

    return-object p0
.end method
