.class public final Ls8/s;
.super Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController$Stub;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public e:Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController;

.field public final synthetic h:Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController;

.field public final i:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    new-instance v0, Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController$Default;

    invoke-direct {v0}, Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController$Default;-><init>()V

    invoke-direct {p0}, Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController$Stub;-><init>()V

    iput-object v0, p0, Ls8/s;->h:Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController;

    const-string v0, "SysuiUnlockAnimationController"

    iput-object v0, p0, Ls8/s;->i:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Ls8/s;->h:Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController;

    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ls8/s;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final onLauncherSmartspaceStateUpdated(Lcom/android/systemui/shared/system/smartspace/SmartspaceState;)V
    .locals 0

    iget-object p0, p0, Ls8/s;->h:Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController;

    invoke-interface {p0, p1}, Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController;->onLauncherSmartspaceStateUpdated(Lcom/android/systemui/shared/system/smartspace/SmartspaceState;)V

    return-void
.end method

.method public final setLauncherUnlockController(Lcom/android/systemui/shared/system/smartspace/ILauncherUnlockAnimationController;)V
    .locals 0

    iget-object p0, p0, Ls8/s;->h:Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController;

    invoke-interface {p0, p1}, Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController;->setLauncherUnlockController(Lcom/android/systemui/shared/system/smartspace/ILauncherUnlockAnimationController;)V

    return-void
.end method
