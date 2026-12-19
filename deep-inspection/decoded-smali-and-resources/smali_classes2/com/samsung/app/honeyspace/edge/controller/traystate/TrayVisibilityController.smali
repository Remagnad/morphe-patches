.class public Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;
.super Landroid/os/Handler;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;,
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;,
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;,
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;
    }
.end annotation


# static fields
.field private static final DEBUG:Z

.field private static final INVISIBLE:I = 0x1

.field private static final MSG_TRAY_UPDATE_VISIBLE:I = 0x1

.field private static final REASON_KEYGUARD:I = 0x2

.field private static final REASON_NONE:I = 0x0

.field private static final REASON_SCREEN_ON:I = 0x1

.field private static final STATE_HIDE_MASK:I = 0xffff00

.field private static final STATE_HIDE_MASK_ESSENTIAL:I = 0xcfff00

.field private static final STATE_INVISIBLE_BY_EDGE_POLICY:I = 0x10000

.field private static final STATE_INVISIBLE_COVER_CLOSED:I = 0x40000

.field private static final STATE_INVISIBLE_FACTORY_BINARY:I = 0x20000

.field private static final STATE_INVISIBLE_FULL_STATE:I = 0x2000

.field private static final STATE_INVISIBLE_IMMERSIVE_MODE:I = 0x100000

.field private static final STATE_INVISIBLE_KNOX_KEYGUARD:I = 0x400

.field private static final STATE_INVISIBLE_LANDSCAPE:I = 0x100

.field private static final STATE_INVISIBLE_NOTIFICATION_EXPANDED:I = 0x800

.field private static final STATE_INVISIBLE_SERVICE_BOX_FULL_SCREEN:I = 0x80000

.field private static final STATE_INVISIBLE_SHOW_SCREEN:I = 0x400000

.field private static final STATE_INVISIBLE_SIM_LOCK:I = 0x8000

.field private static final STATE_INVISIBLE_SIP:I = 0x200000

.field private static final STATE_INVISIBLE_SPECIFIC_MODE:I = 0x1000

.field private static final STATE_INVISIBLE_STATUS_BAR_EXPANDED:I = 0x200

.field private static final STATE_INVISIBLE_USER_NOT_COMPLETE:I = 0x4000

.field private static final STATE_KEYGUARD_BOUNCER:I = 0x5

.field private static final STATE_KEYGUARD_HIDDEN:I = 0x4

.field private static final STATE_KEYGUARD_HIDE_SCREEN_OFF:I = 0x3

.field private static final STATE_KEYGUARD_MASK:I = 0xff

.field private static final STATE_KEYGUARD_NONE:I = 0x1

.field private static final STATE_KEYGUARD_SHOWING:I = 0x2

.field private static final STATE_KEYGUARD_UNKNOWN:I = 0x0

.field private static final STATE_SHOW_MASK:I = -0x1000000

.field private static final TAG:Ljava/lang/String; = "Edge.TrayVisibilityController"

.field private static final TRAY_INVISIBLE:I = 0x2

.field private static final TRAY_VISIBLE:I = 0x1

.field private static final UPDATABLE:I = 0x2

.field public static final UPDATE_VISIBLE_DELAY:J = 0x12cL

.field private static final UPDATE_VISIBLE_LONG_DELAY:J = 0x3e8L

.field private static final UPDATE_VISIBLE_SHORT_DELAY:J = 0x32L

.field private static final VISIBLE:I


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mCurrentVisible:I

.field private final mHandleVisibleObserver:Landroid/database/ContentObserver;

.field private mHideMask:I

.field private final mKeyguardManager:Landroid/app/KeyguardManager;

.field private mKeyguardState:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;

.field private final mListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

.field private final mSemLockPatternUtils:Ljk/a;

.field private mSpecificModeController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

.field private mState:I

.field private mTrayVisibilityReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;

.field private mUserPresentReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->DEBUG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;)V
    .locals 3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mState:I

    const/4 v1, 0x2

    iput v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mCurrentVisible:I

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$1;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    invoke-direct {v1, p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$1;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mHandleVisibleObserver:Landroid/database/ContentObserver;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    const-string p2, "keyguard"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/KeyguardManager;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardManager:Landroid/app/KeyguardManager;

    invoke-static {p1}, Lhk/a0;->a(Landroid/content/Context;)Lhk/a0;

    move-result-object p2

    invoke-virtual {p2}, Lhk/a0;->b()V

    new-instance p2, Ljk/a;

    invoke-direct {p2, p1}, Ljk/a;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mSemLockPatternUtils:Ljk/a;

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mSpecificModeController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    const/4 v1, 0x1

    if-nez p2, :cond_1

    new-instance p2, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-direct {p2, p1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;)V

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mSpecificModeController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->getMode()I

    move-result p2

    if-eqz p2, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    const/16 v2, 0x1000

    invoke-direct {p0, v2, v2, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    :cond_1
    invoke-static {p1}, Lhi/a;->k0(Landroid/content/Context;)Z

    move-result p2

    const/16 v2, 0x800

    invoke-direct {p0, v2, v2, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    sget-object p2, Lxj/b;->a:Ljava/lang/String;

    const-string p2, "ro.factory.factory_binary"

    const-string v2, "Unknown"

    invoke-static {p2, v2}, Lhi/a;->o(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v2, "factory"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    const/high16 v2, 0x20000

    invoke-direct {p0, v2, v2, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "edge_handle_visible_when_should_invisible"

    invoke-static {p1, p2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v1, :cond_2

    move v0, v1

    :cond_2
    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateHideMask(Z)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->registerUserPresentBroadcastReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->registerTrayVisibilityBroadcastReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->registerHandleHideOnlyEssentialObserver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->ensureKeyguardState()V

    return-void
.end method

.method public static bridge synthetic a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static bridge synthetic b(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mCurrentVisible:I

    return p0
.end method

.method public static bridge synthetic c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Landroid/app/KeyguardManager;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardManager:Landroid/app/KeyguardManager;

    return-object p0
.end method

.method public static bridge synthetic d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    return-object p0
.end method

.method public static bridge synthetic e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Z
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->equalsKeyguardStateFlag(I)Z

    move-result p0

    return p0
.end method

.method private ensureKeyguardState()V
    .locals 5

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mState:I

    const/16 v1, 0xff

    and-int/2addr v0, v1

    const/4 v2, 0x5

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    if-eq v0, v3, :cond_0

    const/4 v4, 0x4

    if-eq v0, v4, :cond_0

    if-ne v0, v2, :cond_4

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    const-string v4, "power"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    const/4 v4, 0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardState:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;

    if-eqz v0, :cond_1

    iget-boolean v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->bouncerShowing:Z

    if-eqz v0, :cond_1

    invoke-direct {p0, v2, v1, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardManager:Landroid/app/KeyguardManager;

    invoke-static {v0}, Lhi/a;->N0(Landroid/app/KeyguardManager;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setVisibleByImmersiveMode(Z)V

    invoke-direct {p0, v3, v1, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    goto :goto_0

    :cond_2
    invoke-direct {p0, v4, v1, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x3

    invoke-direct {p0, v0, v1, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    :cond_4
    :goto_0
    return-void
.end method

.method private equalsKeyguardStateFlag(I)Z
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mState:I

    and-int/lit16 p0, p0, 0xff

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static bridge synthetic f(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;Landroid/content/Context;Z)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isNeedToUpdateSecurityPanel(Landroid/content/Context;Z)Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic g(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;I)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isStateFlag(I)Z

    move-result p0

    return p0
.end method

.method private getComputedTrayVisible(I)I
    .locals 4

    invoke-static {}, Lhk/a0;->e()Z

    move-result v0

    const/4 v1, 0x2

    const-string v2, "Edge.TrayVisibilityController"

    if-eqz v0, :cond_0

    invoke-static {}, Lhk/a0;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "PermDisabled"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    invoke-static {}, Lhi/a;->m0()Z

    move-result v0

    if-nez v0, :cond_1

    const-string p0, "user is not runnable"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/a0;->a(Landroid/content/Context;)Lhk/a0;

    move-result-object v0

    invoke-virtual {v0}, Lhk/a0;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "sim locked"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_2
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mSemLockPatternUtils:Ljk/a;

    invoke-static {}, Lhi/a;->J0()I

    move-result v3

    invoke-virtual {v0, v3}, Ljk/a;->a(I)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "FmmLock is enabled"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_3
    sget-boolean v0, Lxj/b;->b:Z

    if-eqz v0, :cond_4

    const-string v0, "ril.domesticOtaStart"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "true"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "do not show tray in OTA mode"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_4
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->getTrayStateVisible(I)I

    move-result p0

    return p0
.end method

.method private getTrayStateVisible(I)I
    .locals 3

    and-int/lit16 v0, p1, 0xff

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const v0, -0x10001

    and-int/2addr p1, v0

    :cond_0
    const/high16 v0, -0x1000000

    and-int/2addr v0, p1

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    :cond_1
    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mHideMask:I

    and-int/2addr p0, p1

    if-eqz p0, :cond_2

    return v1

    :cond_2
    const/high16 p0, 0x40000

    and-int/2addr p0, p1

    const-string v0, "Edge.TrayVisibilityController"

    if-eqz p0, :cond_3

    const-string p0, "Cover closed"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_3
    and-int/lit16 p0, p1, 0xff

    const-string p1, "getComputedTrayVisible : keyguardState = "

    invoke-static {p1, p0, v0}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    const/4 p1, 0x3

    if-eq p0, p1, :cond_4

    const/4 p1, 0x4

    if-eq p0, p1, :cond_4

    const/4 p1, 0x5

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v1
.end method

.method public static bridge synthetic h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;IIZ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    return-void
.end method

.method public static bridge synthetic i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateHideMask(Z)V

    return-void
.end method

.method private isNeedToUpdateSecurityPanel(Landroid/content/Context;Z)Z
    .locals 1

    const-string v0, "keyguard"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/KeyguardManager;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result p1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mSemLockPatternUtils:Ljk/a;

    invoke-static {}, Lhi/a;->J0()I

    move-result p1

    invoke-virtual {p0, p1}, Ljk/a;->a(I)Z

    move-result p0

    if-nez p0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private isStateFlag(I)Z
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mState:I

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static bridge synthetic j(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateKeyguardState(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;)V

    return-void
.end method

.method public static bridge synthetic k(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;J)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisibleDelayed(JI)V

    return-void
.end method

.method public static bridge synthetic l()Z
    .locals 1

    sget-boolean v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->DEBUG:Z

    return v0
.end method

.method private notifyUpdateTray(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mCurrentVisible:I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;->onNotifyUpdateTray()V

    return-void
.end method

.method private registerHandleHideOnlyEssentialObserver()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "edge_handle_visible_when_should_invisible"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mHandleVisibleObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private registerTrayVisibilityBroadcastReceiver()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mTrayVisibilityReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;I)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mTrayVisibilityReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method private registerUserPresentBroadcastReceiver()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mUserPresentReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;I)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mUserPresentReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    invoke-static {}, Lhi/a;->p()Landroid/os/UserHandle;

    move-result-object v2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mUserPresentReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object p0

    invoke-static {v1, v0, v2, p0}, Lhi/a;->S0(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;)V

    :cond_0
    return-void
.end method

.method private setState(IIZ)V
    .locals 0

    if-eqz p3, :cond_0

    iget p3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mState:I

    not-int p2, p2

    and-int/2addr p2, p3

    or-int/2addr p1, p2

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mState:I

    goto :goto_0

    :cond_0
    iget p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mState:I

    not-int p1, p1

    and-int/2addr p1, p2

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mState:I

    :goto_0
    return-void
.end method

.method private unRegisterHandleHideOnlyEssentialObserver()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mHandleVisibleObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method private unregisterTrayVisibilityBroadcastReceiver()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mTrayVisibilityReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mTrayVisibilityReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;

    :cond_0
    return-void
.end method

.method private unregisterUserPresentBroadcastReceiver()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mUserPresentReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mUserPresentReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$UserPresentBroadcastReceiver;

    :cond_0
    return-void
.end method

.method private updateHideMask(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const p1, 0xcfff00

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mHideMask:I

    goto :goto_0

    :cond_0
    const p1, 0xffff00

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mHideMask:I

    :goto_0
    return-void
.end method

.method private updateKeyguardState(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;)V
    .locals 6

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardState:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;

    const/4 v1, 0x0

    const-wide/16 v2, 0x32

    if-nez v0, :cond_1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardState:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;

    iget-boolean v0, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->bouncerShowing:Z

    if-nez v0, :cond_0

    iget-boolean p1, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->occluded:Z

    if-nez p1, :cond_4

    :cond_0
    invoke-direct {p0, v2, v3, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisibleDelayed(JI)V

    goto :goto_0

    :cond_1
    iget-boolean v4, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->bouncerShowing:Z

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->updateState(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;)V

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->equalsKeyguardStateFlag(I)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardState:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;

    iget-boolean p1, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->showing:Z

    const/4 v0, 0x2

    const/16 v5, 0xff

    invoke-direct {p0, v0, v5, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    :cond_2
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardState:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;

    iget-boolean v0, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->bouncerShowing:Z

    if-ne v0, v4, :cond_3

    iget-boolean p1, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->occluded:Z

    if-nez p1, :cond_4

    :cond_3
    invoke-direct {p0, v2, v3, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisibleDelayed(JI)V

    :cond_4
    :goto_0
    return-void
.end method

.method private updateTrayVisibleDelayed(JI)V
    .locals 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1, p3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p3

    invoke-virtual {p0, p3, p1, p2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method


# virtual methods
.method public applySecurityPanelView(Z)V
    .locals 2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object p0

    invoke-virtual {p0}, Lwk/i;->j()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcl/d;

    if-eqz p1, :cond_0

    iget-boolean v1, v0, Lcl/d;->n:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcl/d;->a()V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcl/d;->r()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getState()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mState:I

    return p0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-eqz v0, :cond_3

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mCurrentVisible:I

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;->onTrayVisible()V

    :cond_2
    iget p1, p1, Landroid/os/Message;->arg2:I

    if-ne p1, v1, :cond_4

    const-wide/16 v0, 0x3e8

    const/4 p1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisibleDelayed(JI)V

    goto :goto_1

    :cond_3
    :goto_0
    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->notifyUpdateTray(I)V

    :cond_4
    :goto_1
    return-void
.end method

.method public isKeyguardShowing()Z
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isStateFlag(I)Z

    move-result p0

    return p0
.end method

.method public isKeyguardShowingState()Z
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardState:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;

    const-string v1, "Edge.TrayVisibilityController"

    if-eqz v0, :cond_0

    const-string v0, "isKeyguardShowingState showing"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardState:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->showing:Z

    return p0

    :cond_0
    const-string v0, "isKeyguardShowingState() mKeyguardState is null.."

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardManager:Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->semIsKeyguardShowingAndNotOccluded()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardManager:Landroid/app/KeyguardManager;

    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public isTrayVisible()Z
    .locals 1

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mCurrentVisible:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    const/16 v0, 0x2b00

    const/4 v1, 0x0

    invoke-direct {p0, v0, v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->onOrientationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mSpecificModeController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->onDestroy()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mSpecificModeController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    :cond_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->unregisterUserPresentBroadcastReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->unregisterTrayVisibilityBroadcastReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->unRegisterHandleHideOnlyEssentialObserver()V

    return-void
.end method

.method public onModeChanged(I)V
    .locals 2

    const-string v0, "onModeChanged : mode = "

    const-string v1, "Edge.TrayVisibilityController"

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/16 v0, 0x1000

    invoke-direct {p0, v0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    return-void
.end method

.method public onNoteComponent()V
    .locals 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->equalsKeyguardStateFlag(I)Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 v0, 0x3e8

    const/4 v2, 0x2

    invoke-direct {p0, v0, v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisibleDelayed(JI)V

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x12c

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisibleDelayed(JI)V

    :goto_0
    return-void
.end method

.method public onOrientationChanged(Landroid/content/res/Configuration;)V
    .locals 5

    sget-boolean v0, Lxj/a;->i:Z

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/16 v4, 0x100

    if-nez v0, :cond_1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne p1, v2, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-direct {p0, v4, v4, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    goto :goto_2

    :cond_1
    invoke-static {p1}, Lhk/y;->k(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne p1, v2, :cond_2

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    invoke-direct {p0, v4, v4, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    goto :goto_2

    :cond_3
    invoke-direct {p0, v4, v4, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    :goto_2
    return-void
.end method

.method public removeUpdateMessage()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public screenTurnedOn(Z)V
    .locals 5

    const-wide/16 v0, 0x0

    const/16 v2, 0xff

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mKeyguardState:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;

    if-eqz p1, :cond_0

    iget-boolean p1, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->showing:Z

    if-nez p1, :cond_1

    :cond_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    invoke-interface {p1, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;->applySecurityPanel(Z)V

    :cond_1
    invoke-direct {p0, v3, v2, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    invoke-direct {p0, v0, v1, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisibleDelayed(JI)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lhk/a0;->a(Landroid/content/Context;)Lhk/a0;

    move-result-object p1

    invoke-virtual {p1}, Lhk/a0;->b()V

    const/4 p1, 0x3

    invoke-direct {p0, p1, v2, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    const/16 p1, 0x2f00

    invoke-direct {p0, p1, p1, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    invoke-direct {p0, v0, v1, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisibleDelayed(JI)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mSpecificModeController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    if-eqz p1, :cond_3

    invoke-virtual {p1, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->screenTurnedOn(Z)V

    :cond_3
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    invoke-direct {p0, p1, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isNeedToUpdateSecurityPanel(Landroid/content/Context;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    invoke-interface {p0, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;->applySecurityPanel(Z)V

    :cond_4
    :goto_0
    return-void
.end method

.method public setFullScreenType(Z)V
    .locals 1

    const/16 v0, 0x2000

    invoke-direct {p0, v0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    return-void
.end method

.method public setUserComplete(Z)V
    .locals 1

    xor-int/lit8 p1, p1, 0x1

    const/16 v0, 0x4000

    invoke-direct {p0, v0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    return-void
.end method

.method public setVisibleByCoverState(Z)V
    .locals 1

    xor-int/lit8 p1, p1, 0x1

    const/high16 v0, 0x40000

    invoke-direct {p0, v0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    return-void
.end method

.method public setVisibleByEdgePolicy(Z)V
    .locals 1

    xor-int/lit8 p1, p1, 0x1

    const/high16 v0, 0x10000

    invoke-direct {p0, v0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    return-void
.end method

.method public setVisibleByImmersiveMode(Z)V
    .locals 2

    const/high16 v0, 0x100000

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isStateFlag(I)Z

    move-result v1

    if-eq p1, v1, :cond_0

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, v0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    goto :goto_0

    :cond_0
    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, v0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    :goto_0
    return-void
.end method

.method public setVisibleByShowScreen(Z)V
    .locals 1

    xor-int/lit8 p1, p1, 0x1

    const/high16 v0, 0x400000

    invoke-direct {p0, v0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    return-void
.end method

.method public setVisibleBySip(Z)V
    .locals 1

    xor-int/lit8 p1, p1, 0x1

    const/high16 v0, 0x200000

    invoke-direct {p0, v0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setState(IIZ)V

    return-void
.end method

.method public updateRotationTrayVisible()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible(Z)V

    return-void
.end method

.method public updateTrayVisible()V
    .locals 1

    const/4 v0, 0x1

    .line 1
    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible(Z)V

    return-void
.end method

.method public updateTrayVisible(Z)V
    .locals 5

    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    if-eqz p1, :cond_0

    .line 3
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->ensureKeyguardState()V

    .line 4
    :cond_0
    iget p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mState:I

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->getComputedTrayVisible(I)I

    move-result p1

    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateTrayVisible: State="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    iget v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mState:I

    const-string v2, " visible="

    const-string v3, " mCurrentVisible="

    .line 7
    invoke-static {v0, v1, v2, p1, v3}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    .line 8
    iget v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mCurrentVisible:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 9
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mSpecificModeController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    if-eqz v1, :cond_1

    .line 10
    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->getMode()I

    move-result v1

    const-string v2, " specificMode="

    .line 11
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string v1, "Edge.TrayVisibilityController"

    .line 12
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 13
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 14
    invoke-static {v1}, Lhi/a;->Q(Landroid/content/Context;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 15
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\n\nTray state - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    new-instance v3, Landroid/icu/text/SimpleDateFormat;

    const-string v4, "MM-dd HH:mm:ss.SSS"

    invoke-direct {v3, v4}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 17
    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Landroid/icu/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    .line 18
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "tray_state"

    .line 20
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 21
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 22
    :cond_2
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->notifyUpdateTray(I)V

    return-void
.end method
