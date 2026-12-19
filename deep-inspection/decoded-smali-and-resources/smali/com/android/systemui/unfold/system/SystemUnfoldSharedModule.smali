.class public abstract Lcom/android/systemui/unfold/system/SystemUnfoldSharedModule;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/Module;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract activityTypeProvider(Lcom/android/systemui/unfold/system/ActivityManagerActivityTypeProvider;)Lcom/android/systemui/unfold/util/CurrentActivityTypeProvider;
    .annotation runtime Ldagger/Binds;
    .end annotation
.end method

.method public abstract backgroundExecutor(Ljava/util/concurrent/Executor;)Ljava/util/concurrent/Executor;
    .param p1    # Ljava/util/concurrent/Executor;
        .annotation runtime Lcom/android/systemui/dagger/qualifiers/UiBackground;
        .end annotation
    .end param
    .annotation runtime Lcom/android/systemui/unfold/dagger/UnfoldSingleThreadBg;
    .end annotation

    .annotation runtime Ldagger/Binds;
    .end annotation
.end method

.method public abstract config(Lcom/android/systemui/unfold/config/ResourceUnfoldTransitionConfig;)Lcom/android/systemui/unfold/config/UnfoldTransitionConfig;
    .annotation runtime Ldagger/Binds;
    .end annotation
.end method

.method public abstract foldState(Lcom/android/systemui/unfold/system/DeviceStateManagerFoldProvider;)Lcom/android/systemui/unfold/updates/FoldProvider;
    .annotation runtime Ldagger/Binds;
    .end annotation
.end method

.method public abstract mainExecutor(Ljava/util/concurrent/Executor;)Ljava/util/concurrent/Executor;
    .param p1    # Ljava/util/concurrent/Executor;
        .annotation runtime Lcom/android/systemui/dagger/qualifiers/Main;
        .end annotation
    .end param
    .annotation runtime Lcom/android/systemui/unfold/dagger/UnfoldMain;
    .end annotation

    .annotation runtime Ldagger/Binds;
    .end annotation
.end method

.method public abstract mainHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .param p1    # Landroid/os/Handler;
        .annotation runtime Lcom/android/systemui/dagger/qualifiers/Main;
        .end annotation
    .end param
    .annotation runtime Lcom/android/systemui/unfold/dagger/UnfoldMain;
    .end annotation

    .annotation runtime Ldagger/Binds;
    .end annotation
.end method
