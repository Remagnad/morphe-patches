.class public abstract Lgl/c0;
.super Landroid/app/Application;
.source "SourceFile"

# interfaces
.implements Ldagger/hilt/internal/GeneratedComponentManagerHolder;


# instance fields
.field public e:Z

.field public final h:Ldagger/hilt/android/internal/managers/ApplicationComponentManager;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lgl/c0;->e:Z

    new-instance v0, Ldagger/hilt/android/internal/managers/ApplicationComponentManager;

    new-instance v1, Lr6/c;

    const/16 v2, 0xb

    invoke-direct {v1, v2, p0}, Lr6/c;-><init>(ILjava/lang/Object;)V

    invoke-direct {v0, v1}, Ldagger/hilt/android/internal/managers/ApplicationComponentManager;-><init>(Ldagger/hilt/android/internal/managers/ComponentSupplier;)V

    iput-object v0, p0, Lgl/c0;->h:Ldagger/hilt/android/internal/managers/ApplicationComponentManager;

    return-void
.end method


# virtual methods
.method public final componentManager()Ldagger/hilt/internal/GeneratedComponentManager;
    .locals 0

    iget-object p0, p0, Lgl/c0;->h:Ldagger/hilt/android/internal/managers/ApplicationComponentManager;

    return-object p0
.end method

.method public final generatedComponent()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lgl/c0;->h:Ldagger/hilt/android/internal/managers/ApplicationComponentManager;

    invoke-virtual {p0}, Ldagger/hilt/android/internal/managers/ApplicationComponentManager;->generatedComponent()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public onCreate()V
    .locals 3

    iget-boolean v0, p0, Lgl/c0;->e:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lgl/c0;->e:Z

    invoke-virtual {p0}, Lgl/c0;->generatedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgl/i0;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/android/app/launcher/LauncherApplication;

    check-cast v0, Lgl/t;

    iget-object v2, v0, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v2, v1, Lcom/sec/android/app/launcher/LauncherApplication;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v2, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iput-object v2, v1, Lcom/sec/android/app/launcher/LauncherApplication;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual {v0}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v0

    iput-object v0, v1, Lcom/sec/android/app/launcher/LauncherApplication;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    :cond_0
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    return-void
.end method
