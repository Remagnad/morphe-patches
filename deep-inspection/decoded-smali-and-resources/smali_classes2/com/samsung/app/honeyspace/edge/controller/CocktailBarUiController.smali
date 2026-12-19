.class public Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lzj/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;,
        Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$KeyboardShowReceiver;,
        Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;
    }
.end annotation


# static fields
.field private static final EXTRA_BOOLEAN_IS_VISIBLE_WINDOW:Ljava/lang/String; = "AxT9IME.isVisibleWindow"

.field private static final FADE_IN_DURATION_MS:I = 0x168

.field private static final ON_TRIM_THRESHOLD_MS:I = 0x2bf20

.field private static final RESPONSE_AXT9INFO:Ljava/lang/String; = "ResponseAxT9Info"

.field private static final TAG:Ljava/lang/String; = "Edge.CocktailBarUiController"


# instance fields
.field private isNeedToDefaultOnStartUp:Z

.field private mCocktailBarWindowVisibilityStateListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$CocktailBarStateListener;

.field private final mCocktailHostController:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

.field private final mCocktailUpdateHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

.field private final mComponentCallbacks:Landroid/content/ComponentCallbacks;

.field private final mContext:Landroid/content/Context;

.field private final mCoverStateChanged:Lwk/c;

.field private final mDeviceStateManager:Lwk/e;

.field private final mDisplayStateChanged:Lwk/l;

.field private mEnable:Z

.field private mEnabledA11yServicesContentObserver:Landroid/database/ContentObserver;

.field private final mFoldStateListener:Lcom/samsung/android/view/SemWindowManager$FoldStateListener;

.field private final mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

.field private mIsMainWindowCreated:Z

.field private mIsRestoreLastPanel:Z

.field private mKeyboardShowReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$KeyboardShowReceiver;

.field private mLatestAction:I

.field private mOneHandReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;

.field private mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

.field private final mPanelManager:Lwk/i;

.field private final mPositionManager:Lwk/m;

.field private mPreferredBrReceiver:Lcom/samsung/app/honeyspace/edge/controller/PreferredBrReceiver;

.field private mPrevOnTrimTime:J

.field private mRemoveAnimationObserver:Landroid/database/ContentObserver;

.field private mScreenStateBrRegister:Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;

.field private mSystemUiVisibilityListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$SystemUiVisibilityListener;

.field private mTaskbarReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;

.field private final mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

.field public mTriggerContainer:Lel/b;

.field private mTriggerLayout:Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

.field private final mUserSetupListener:Lwk/d;

.field private mWindow:Landroid/view/Window;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 18

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mEnable:Z

    iput-boolean v0, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isNeedToDefaultOnStartUp:Z

    iput-boolean v0, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mIsRestoreLastPanel:Z

    const/4 v9, 0x0

    iput-object v9, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    iput v0, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mLatestAction:I

    iput-object v9, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailBarWindowVisibilityStateListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$CocktailBarStateListener;

    iput-object v9, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mSystemUiVisibilityListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$SystemUiVisibilityListener;

    iput-object v9, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mOneHandReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;

    iput-object v9, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mKeyboardShowReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$KeyboardShowReceiver;

    iput-object v9, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTaskbarReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;

    iput-object v9, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mEnabledA11yServicesContentObserver:Landroid/database/ContentObserver;

    iput-object v9, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mRemoveAnimationObserver:Landroid/database/ContentObserver;

    iput-object v9, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPreferredBrReceiver:Lcom/samsung/app/honeyspace/edge/controller/PreferredBrReceiver;

    const-wide/16 v0, 0x0

    iput-wide v0, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPrevOnTrimTime:J

    new-instance v10, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$1;

    invoke-direct {v10, v7}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$1;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    iput-object v10, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCoverStateChanged:Lwk/c;

    new-instance v11, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$2;

    invoke-direct {v11, v7}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$2;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    iput-object v11, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mDisplayStateChanged:Lwk/l;

    new-instance v12, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$3;

    invoke-direct {v12, v7}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$3;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    iput-object v12, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mUserSetupListener:Lwk/d;

    new-instance v13, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;

    invoke-direct {v13, v7}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    iput-object v13, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mComponentCallbacks:Landroid/content/ComponentCallbacks;

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$10;

    invoke-direct {v0, v7}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$10;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    iput-object v0, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mFoldStateListener:Lcom/samsung/android/view/SemWindowManager$FoldStateListener;

    iput-object v8, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static/range {p1 .. p1}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v14

    iput-object v14, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    iput-object v8, v14, Lwk/i;->b:Landroid/content/Context;

    new-instance v0, Lwk/o;

    iget-object v1, v14, Lwk/i;->b:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lwk/o;-><init>(Landroid/os/Looper;)V

    iput-object v0, v14, Lwk/i;->h:Lwk/o;

    new-instance v0, Lwk/q;

    iget-object v1, v14, Lwk/i;->b:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1, v14}, Lwk/q;-><init>(Landroid/os/Looper;Lwk/i;)V

    iput-object v0, v14, Lwk/i;->i:Lwk/q;

    new-instance v0, Ldl/c;

    iget-object v1, v14, Lwk/i;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Ldl/c;-><init>(Landroid/content/Context;)V

    iput-object v0, v14, Lwk/i;->d:Ldl/c;

    const-string v0, "Edge.CocktailBarPanelManager"

    const-string v1, "updateInitPolicyState"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, v14, Lwk/i;->g:Lwk/g;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lwk/g;->c(I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v14, v0}, Lwk/i;->r(Ljava/util/ArrayList;)V

    invoke-virtual {v14}, Lwk/i;->z()V

    iget-object v0, v14, Lwk/i;->e:Lwk/h;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lwk/h;->onDataSetChanged()V

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, v14, Lwk/i;->g:Lwk/g;

    invoke-virtual {v1, v2}, Lwk/g;->c(I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v14, v0}, Lwk/i;->r(Ljava/util/ArrayList;)V

    invoke-static/range {p1 .. p1}, Lwk/a;->b(Landroid/content/Context;)Lwk/e;

    move-result-object v15

    iput-object v15, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mDeviceStateManager:Lwk/e;

    invoke-virtual {v15}, Lwk/e;->c()V

    invoke-static/range {p1 .. p1}, Lwk/a;->c(Landroid/content/Context;)Lwk/a;

    move-result-object v0

    iget-object v6, v0, Lwk/a;->f:Lwk/m;

    iput-object v6, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPositionManager:Lwk/m;

    new-instance v5, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-direct {v5, v8}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;-><init>(Landroid/content/Context;)V

    iput-object v5, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    new-instance v4, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v4, v0, v7, v14}, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;-><init>(Landroid/os/Looper;Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Lwk/i;)V

    iput-object v4, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailUpdateHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    new-instance v3, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    move-object v0, v3

    move-object/from16 v2, p1

    move-object v9, v3

    move-object/from16 v3, p0

    move-object/from16 v16, v4

    move-object v4, v5

    move-object/from16 v17, v5

    move-object v5, v14

    move-object v8, v6

    move-object v6, v15

    invoke-direct/range {v0 .. v6}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Lwk/i;Lwk/e;)V

    iput-object v9, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    new-instance v6, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    move-object v0, v6

    move-object/from16 v1, p1

    move-object/from16 v2, p0

    move-object v3, v9

    move-object v4, v14

    move-object/from16 v5, v17

    move-object v9, v6

    move-object/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;Lwk/i;Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;)V

    iput-object v9, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailHostController:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    iget-object v0, v15, Lwk/e;->b:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v15, Lwk/e;->b:Ljava/util/ArrayList;

    :cond_1
    iget-object v0, v15, Lwk/e;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v12, v15, Lwk/e;->g:Lwk/d;

    sget-boolean v0, Lxj/a;->j:Z

    if-eqz v0, :cond_4

    sget-boolean v0, Lxj/a;->i:Z

    if-eqz v0, :cond_4

    iget-object v0, v8, Lwk/m;->e:Lwk/k;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Lwk/k;

    invoke-direct {v0, v8}, Lwk/k;-><init>(Lwk/m;)V

    iput-object v0, v8, Lwk/m;->e:Lwk/k;

    iget-object v1, v8, Lwk/m;->d:Landroid/hardware/display/DisplayManager;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    :goto_0
    iget-object v0, v8, Lwk/m;->b:Ljava/util/ArrayList;

    if-nez v0, :cond_3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v8, Lwk/m;->b:Ljava/util/ArrayList;

    :cond_3
    iget-object v0, v8, Lwk/m;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;

    invoke-direct {v0}, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;-><init>()V

    iput-object v0, v7, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mScreenStateBrRegister:Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;

    return-void
.end method

.method public static synthetic a(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->lambda$setWindow$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method private animateFadeIn(Landroid/view/View;)V
    .locals 2

    new-instance p0, Landroid/view/animation/AlphaAnimation;

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v0, v1}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v0, 0x168

    invoke-virtual {p0, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1, p0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static synthetic b(Landroid/content/Context;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->lambda$onTrimMemory$1(Landroid/content/Context;I)V

    return-void
.end method

.method public static bridge synthetic c(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailUpdateHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    return-object p0
.end method

.method private checkScreenState()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->setScreenState(Z)V

    return-void
.end method

.method public static bridge synthetic d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static bridge synthetic e(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    return-object p0
.end method

.method public static bridge synthetic f(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    return-object p0
.end method

.method public static bridge synthetic g(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lwk/i;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    return-object p0
.end method

.method private getTaskbarHeightDp()I
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/y;->g(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p0, p0

    const/high16 v1, 0x43200000    # 160.0f

    div-float/2addr p0, v1

    div-float/2addr v0, p0

    float-to-int p0, v0

    return p0
.end method

.method private goDefaultOnStartUp(Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v1

    invoke-virtual {v0, v1}, Lwk/i;->d(I)Lcl/d;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcl/d;->getPanelOrder()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailUpdateHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->sendShowCocktail(IZI)V

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isNeedToDefaultOnStartUp:Z

    :cond_0
    return-void
.end method

.method public static bridge synthetic h(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    return-object p0
.end method

.method public static bridge synthetic i(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;I)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isTaskbarHideWithTouchHold(I)Z

    move-result p0

    return p0
.end method

.method private init()V
    .locals 8

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mDeviceStateManager:Lwk/e;

    iget-object v1, v0, Lwk/e;->g:Lwk/d;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, v0, Lwk/e;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "user_setup_complete"

    invoke-static {v4, v5, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    if-eqz v4, :cond_1

    move v4, v2

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    if-eqz v4, :cond_2

    iget-object v0, v0, Lwk/e;->g:Lwk/d;

    invoke-interface {v0, v2}, Lwk/d;->onUserSetupChanged(Z)V

    goto :goto_1

    :cond_2
    new-instance v4, Ld1/a;

    const/4 v6, 0x0

    const/4 v7, 0x6

    invoke-direct {v4, v0, v6, v7}, Ld1/a;-><init>(Ljava/lang/Object;Landroid/os/Handler;I)V

    iput-object v4, v0, Lwk/e;->f:Ld1/a;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v5}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    iget-object v5, v0, Lwk/e;->f:Ld1/a;

    invoke-virtual {v1, v4, v3, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    iget-object v0, v0, Lwk/e;->g:Lwk/d;

    invoke-interface {v0, v3}, Lwk/d;->onUserSetupChanged(Z)V

    :goto_1
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->checkScreenState()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    sget-object v1, Lhk/i;->b:Lhk/i;

    if-nez v1, :cond_3

    new-instance v1, Lhk/i;

    invoke-direct {v1, v0}, Lhk/i;-><init>(Landroid/content/Context;)V

    sput-object v1, Lhk/i;->b:Lhk/i;

    :cond_3
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerCocktailBarWindowStateListener()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerSystemUiVisibilityListener()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lwk/j;->f(I)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->initView()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->requestTrayVisibility()V

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v4, v1, Landroid/content/res/Configuration;->orientation:I

    iput v4, v0, Lhk/e;->a:I

    iget v4, v1, Landroid/content/res/Configuration;->densityDpi:I

    iput v4, v0, Lhk/e;->b:I

    iget v4, v1, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    iput v4, v0, Lhk/e;->c:I

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "navigation_bar_gesture_while_hidden"

    invoke-static {v4, v5, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v2, :cond_4

    goto :goto_2

    :cond_4
    move v2, v3

    :goto_2
    iput-boolean v2, v0, Lhk/e;->g:Z

    invoke-static {p0}, Lhk/y;->l(Landroid/content/Context;)Z

    move-result p0

    iput-boolean p0, v0, Lhk/e;->h:Z

    iget p0, v1, Landroid/content/res/Configuration;->fontWeightAdjustment:I

    iput p0, v0, Lhk/e;->f:I

    invoke-virtual {v1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    iput-object p0, v0, Lhk/e;->i:Ljava/util/Locale;

    sget-object p0, Ltm/a;->o:Lbk/a;

    if-nez p0, :cond_5

    new-instance p0, Lbk/a;

    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lbk/a;-><init>(I)V

    sput-object p0, Ltm/a;->o:Lbk/a;

    :cond_5
    sget-object p0, Ltm/a;->o:Lbk/a;

    invoke-virtual {p0, v1}, Lbk/a;->a(Ljava/lang/Object;)I

    move-result p0

    iput p0, v0, Lhk/e;->j:I

    return-void
.end method

.method private initializeSettingBadgeCnt()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ltk/c;->d(Landroid/content/Context;)I

    move-result v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ltm/a;->O(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Ltk/c;->i(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

.method private initializeUpdateCheckTime()V
    .locals 4

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    sget-boolean v0, Ltk/c;->j:Z

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "time"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v1, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v2, "updateTime"

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    return-void
.end method

.method private isStartOnTrimMemory()Z
    .locals 6

    sget-boolean v0, Lhk/j;->c:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    iget-object v0, v0, Lwk/i;->d:Ldl/c;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ldl/c;->getCount()I

    move-result v0

    if-le v0, v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPrevOnTrimTime:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x2bf20

    cmp-long p0, v2, v4

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private isTaskbarHideWithTouchHold(I)Z
    .locals 5

    sget-boolean v0, Lxj/a;->o:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "task_bar"

    const/4 v3, -0x1

    invoke-static {v0, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "taskbar_show_hide_on_hold_enabled"

    invoke-static {v0, v4, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getTaskbarHeightDp()I

    move-result p0

    if-lt p0, p1, :cond_2

    move v1, v2

    :cond_2
    return v1
.end method

.method public static bridge synthetic j(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->remakePanelViews()V

    return-void
.end method

.method public static bridge synthetic k(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->setActivate(Z)V

    return-void
.end method

.method public static bridge synthetic l(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/content/res/Configuration;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->setLocale(Landroid/content/res/Configuration;)V

    return-void
.end method

.method private static lambda$onTrimMemory$1(Landroid/content/Context;I)V
    .locals 3

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onTrimMemory: level="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lvk/d;

    invoke-direct {v0}, Lvk/d;-><init>()V

    const-string v1, "Edge.CocktailBarUiController"

    invoke-static {p0, v1, p1, v0}, Loc/a;->E(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lg/b;)V

    return-void
.end method

.method private static synthetic lambda$setWindow$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 3

    new-instance p0, Landroid/view/WindowInsets$Builder;

    invoke-direct {p0, p1}, Landroid/view/WindowInsets$Builder;-><init>(Landroid/view/WindowInsets;)V

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getStableInsetLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getStableInsetRight()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getStableInsetBottom()I

    move-result p1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, p1}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/WindowInsets$Builder;->setStableInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowInsets$Builder;->build()Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/content/res/Configuration;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->setNewConfigration(Landroid/content/res/Configuration;)V

    return-void
.end method

.method private postUpdatePanel(Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 2

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mIsRestoreLastPanel:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v1

    invoke-virtual {v0, v1}, Lwk/i;->m(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailUpdateHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->sendShowCocktail(IZI)V

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isNeedToDefaultOnStartUp:Z

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mIsRestoreLastPanel:Z

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isNeedToDefaultOnStartUp:Z

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->goDefaultOnStartUp(Lcom/samsung/android/cocktailbar/Cocktail;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private registerAccessibilityStateObserver()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mEnabledA11yServicesContentObserver:Landroid/database/ContentObserver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$6;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$6;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mEnabledA11yServicesContentObserver:Landroid/database/ContentObserver;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enabled_accessibility_services"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mEnabledA11yServicesContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :cond_0
    return-void
.end method

.method private registerActiveAreaSetting()V
    .locals 7

    new-instance v6, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$9;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    invoke-direct {v6, p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$9;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/os/Handler;)V

    invoke-static {}, Lhk/d;->a()Lhk/d;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x2

    const-string v3, "active_edge_area"

    const-class v4, Ljava/lang/Integer;

    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual/range {v0 .. v6}, Lhk/d;->d(Landroid/content/ContentResolver;ILjava/lang/String;Ljava/lang/Class;Ljava/lang/Number;Lhk/c;)V

    return-void
.end method

.method private registerCocktailBarWindowStateListener()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailBarWindowVisibilityStateListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$CocktailBarStateListener;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$4;

    invoke-direct {v0, p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$4;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailBarWindowVisibilityStateListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$CocktailBarStateListener;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhi/a;->D(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/CocktailBarManager;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailBarWindowVisibilityStateListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$CocktailBarStateListener;

    invoke-virtual {v0, p0}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->registerListener(Lcom/samsung/android/cocktailbar/CocktailBarManager$CocktailBarStateListener;)V

    :cond_0
    return-void
.end method

.method private registerFoldStateListener()V
    .locals 2

    invoke-static {}, Lcom/samsung/android/view/SemWindowManager;->getInstance()Lcom/samsung/android/view/SemWindowManager;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mFoldStateListener:Lcom/samsung/android/view/SemWindowManager$FoldStateListener;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/samsung/android/view/SemWindowManager;->registerFoldStateListener(Lcom/samsung/android/view/SemWindowManager$FoldStateListener;Landroid/os/Handler;)V

    return-void
.end method

.method private registerKeyboardShowReceiver()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mKeyboardShowReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$KeyboardShowReceiver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$KeyboardShowReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$KeyboardShowReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;I)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mKeyboardShowReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$KeyboardShowReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "ResponseAxT9Info"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mKeyboardShowReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$KeyboardShowReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method private registerOneHandReceiver()V
    .locals 8

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mOneHandReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;I)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mOneHandReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;

    new-instance v4, Landroid/content/IntentFilter;

    const-string v0, "com.samsung.android.app.cocktailbarservice.OPEN_EDGE_PANEL"

    invoke-direct {v4, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mOneHandReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;

    const-string v5, "com.samsung.android.app.cocktailbarservice.permission.EDGE_HANDLER_STATE"

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method private registerPreferredReceiver()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPreferredBrReceiver:Lcom/samsung/app/honeyspace/edge/controller/PreferredBrReceiver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/PreferredBrReceiver;

    invoke-direct {v0}, Lcom/samsung/app/honeyspace/edge/controller/PreferredBrReceiver;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPreferredBrReceiver:Lcom/samsung/app/honeyspace/edge/controller/PreferredBrReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.ACTION_PREFERRED_ACTIVITY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPreferredBrReceiver:Lcom/samsung/app/honeyspace/edge/controller/PreferredBrReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method private registerRemoveAnimationObserver()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mRemoveAnimationObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$7;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$7;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mRemoveAnimationObserver:Landroid/database/ContentObserver;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "remove_animations"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mRemoveAnimationObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private registerSystemUiVisibilityListener()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mSystemUiVisibilityListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$SystemUiVisibilityListener;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$5;

    invoke-direct {v0, p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$5;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mSystemUiVisibilityListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$SystemUiVisibilityListener;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhi/a;->D(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/CocktailBarManager;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mSystemUiVisibilityListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$SystemUiVisibilityListener;

    invoke-virtual {v0, p0}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->registerSystemUiVisibilityListener(Lcom/samsung/android/cocktailbar/CocktailBarManager$SystemUiVisibilityListener;)V

    :cond_0
    return-void
.end method

.method private registerTaskbarReceiver()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTaskbarReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;I)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTaskbarReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.samsung.android.launcher.TASKBAR_PERFORMED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTaskbarReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method private remakePanelViews()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    iget-object v0, v0, Lwk/i;->d:Ldl/c;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ldl/c;->b()Lcl/d;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcl/d;->o(I)Z

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->initView()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->sendRemakePanel()V

    return-void
.end method

.method private setActivate(Z)V
    .locals 2

    const-string v0, "setActivate:"

    const-string v1, "Edge.CocktailBarUiController"

    invoke-static {v0, p1, v1}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mEnable:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mEnable:Z

    return-void
.end method

.method private setLocale(Landroid/content/res/Configuration;)V
    .locals 1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object p1

    iget-object p1, p1, Lhk/e;->i:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object p1

    iput-object p0, p1, Lhk/e;->i:Ljava/util/Locale;

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object p1

    iget-object v0, p1, Lhk/f;->b:Landroid/content/Context;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    iget-object p0, p1, Lhk/f;->b:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p0

    iput-object p0, p1, Lhk/f;->b:Landroid/content/Context;

    :cond_1
    :goto_0
    return-void
.end method

.method private setNewConfigration(Landroid/content/res/Configuration;)V
    .locals 3

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v0

    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    iput v1, v0, Lhk/e;->a:I

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v0

    iget v1, p1, Landroid/content/res/Configuration;->densityDpi:I

    iput v1, v0, Lhk/e;->b:I

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v0

    iget v1, p1, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    iput v1, v0, Lhk/e;->c:I

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v0

    iget v1, p1, Landroid/content/res/Configuration;->screenHeightDp:I

    iput v1, v0, Lhk/e;->d:I

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v0

    iget v1, p1, Landroid/content/res/Configuration;->screenWidthDp:I

    iput v1, v0, Lhk/e;->e:I

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lhk/y;->l(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, v0, Lhk/e;->h:Z

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "navigation_bar_gesture_while_hidden"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v2, v1

    :cond_0
    iput-boolean v2, v0, Lhk/e;->g:Z

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object p0

    sget-object v0, Ltm/a;->o:Lbk/a;

    if-nez v0, :cond_1

    new-instance v0, Lbk/a;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lbk/a;-><init>(I)V

    sput-object v0, Ltm/a;->o:Lbk/a;

    :cond_1
    sget-object v0, Ltm/a;->o:Lbk/a;

    invoke-virtual {v0, p1}, Lbk/a;->a(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lhk/e;->j:I

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object p0

    iget v0, p1, Landroid/content/res/Configuration;->fontWeightAdjustment:I

    iput v0, p0, Lhk/e;->f:I

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object p0

    invoke-static {p1}, Lhk/y;->k(Landroid/content/res/Configuration;)Z

    move-result p1

    iput-boolean p1, p0, Lhk/e;->k:Z

    return-void
.end method

.method private startListeningIfHelpFinished()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailHostController:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->createCocktailHost()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailHostController:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lhk/j;->h(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result p0

    if-ne p0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->startListening(Z)V

    return-void
.end method

.method private unRegisterKeyboardShowReceiver()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mKeyboardShowReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$KeyboardShowReceiver;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mKeyboardShowReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$KeyboardShowReceiver;

    :cond_0
    return-void
.end method

.method private unRegisterOneHandReceiver()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mOneHandReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mOneHandReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$OneHandReceiver;

    :cond_0
    return-void
.end method

.method private unRegisterPreferredReceiver()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPreferredBrReceiver:Lcom/samsung/app/honeyspace/edge/controller/PreferredBrReceiver;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPreferredBrReceiver:Lcom/samsung/app/honeyspace/edge/controller/PreferredBrReceiver;

    :cond_0
    return-void
.end method

.method private unRegisterTaskbarReceiver()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTaskbarReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTaskbarReceiver:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$TaskbarReceiver;

    :cond_0
    return-void
.end method

.method private unregisterAccessibilityStateObserver()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mEnabledA11yServicesContentObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mEnabledA11yServicesContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mEnabledA11yServicesContentObserver:Landroid/database/ContentObserver;

    :cond_0
    return-void
.end method

.method private unregisterCocktailBarWindowStateListener()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailBarWindowVisibilityStateListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$CocktailBarStateListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhi/a;->D(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/CocktailBarManager;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailBarWindowVisibilityStateListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$CocktailBarStateListener;

    invoke-virtual {v0, v1}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->unregisterListener(Lcom/samsung/android/cocktailbar/CocktailBarManager$CocktailBarStateListener;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailBarWindowVisibilityStateListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$CocktailBarStateListener;

    :cond_0
    return-void
.end method

.method private unregisterFoldStateListener()V
    .locals 1

    invoke-static {}, Lcom/samsung/android/view/SemWindowManager;->getInstance()Lcom/samsung/android/view/SemWindowManager;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mFoldStateListener:Lcom/samsung/android/view/SemWindowManager$FoldStateListener;

    invoke-virtual {v0, p0}, Lcom/samsung/android/view/SemWindowManager;->unregisterFoldStateListener(Lcom/samsung/android/view/SemWindowManager$FoldStateListener;)V

    return-void
.end method

.method private unregisterRemoveAnimationObserver()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mRemoveAnimationObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mRemoveAnimationObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mRemoveAnimationObserver:Landroid/database/ContentObserver;

    :cond_0
    return-void
.end method

.method private unregisterSystemUiVisibilityListener()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mSystemUiVisibilityListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$SystemUiVisibilityListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhi/a;->D(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/CocktailBarManager;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mSystemUiVisibilityListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$SystemUiVisibilityListener;

    invoke-virtual {v0, v1}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->unregisterSystemUiVisibilityListener(Lcom/samsung/android/cocktailbar/CocktailBarManager$SystemUiVisibilityListener;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mSystemUiVisibilityListener:Lcom/samsung/android/cocktailbar/CocktailBarManager$SystemUiVisibilityListener;

    :cond_0
    return-void
.end method


# virtual methods
.method public callOnConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method

.method public callOnCreate()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->onCreate()V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->initView()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mScreenStateBrRegister:Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;->registerScreenStateBr(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerActiveAreaSetting()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerOneHandReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerKeyboardShowReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerTaskbarReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerPreferredReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerAccessibilityStateObserver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerRemoveAnimationObserver()V

    sget-boolean v0, Lxj/a;->o:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lxj/a;->p:Z

    if-eqz v0, :cond_1

    :cond_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerFoldStateListener()V

    :cond_1
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->initializeUpdateCheckTime()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->initializeSettingBadgeCnt()V

    return-void
.end method

.method public callOnDestroy()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mComponentCallbacks:Landroid/content/ComponentCallbacks;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->onDestroy()V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mDeviceStateManager:Lwk/e;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCoverStateChanged:Lwk/c;

    iget-object v0, v0, Lwk/e;->b:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mDeviceStateManager:Lwk/e;

    const/4 v1, 0x0

    iput-object v1, v0, Lwk/e;->g:Lwk/d;

    sget-boolean v0, Lxj/a;->j:Z

    if-eqz v0, :cond_3

    sget-boolean v0, Lxj/a;->i:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPositionManager:Lwk/m;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mDisplayStateChanged:Lwk/l;

    iget-object v0, v0, Lwk/m;->b:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_2
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPositionManager:Lwk/m;

    iget-object v2, v0, Lwk/m;->e:Lwk/k;

    if-eqz v2, :cond_3

    const-string v2, "Edge.CocktailBarPositionManager"

    const-string v3, "unregisterDisplayListener"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v0, Lwk/m;->d:Landroid/hardware/display/DisplayManager;

    iget-object v3, v0, Lwk/m;->e:Lwk/k;

    invoke-virtual {v2, v3}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    iput-object v1, v0, Lwk/m;->e:Lwk/k;

    :cond_3
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailHostController:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->stopListening()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailUpdateHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->removeAllPanelView()V

    :cond_4
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->removeAllPanelDescriptionView()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    invoke-virtual {v0}, Lwk/i;->s()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v0

    iput-object v1, v0, Lwk/j;->b:Lcl/d;

    const/4 v2, 0x0

    iput v2, v0, Lwk/j;->c:I

    iget-object v3, v0, Lwk/j;->f:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->clear()V

    iget-object v0, v0, Lwk/j;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->onDestroy()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mScreenStateBrRegister:Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v3}, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;->unregisterScreenStateBr(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->unRegisterOneHandReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->unregisterCocktailBarWindowStateListener()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->unregisterSystemUiVisibilityListener()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->unRegisterKeyboardShowReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->unRegisterTaskbarReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->unRegisterPreferredReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->unregisterAccessibilityStateObserver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->unregisterRemoveAnimationObserver()V

    sget-boolean v0, Lxj/a;->o:Z

    if-nez v0, :cond_5

    sget-boolean v0, Lxj/a;->p:Z

    if-eqz v0, :cond_6

    :cond_5
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->unregisterFoldStateListener()V

    :cond_6
    iput-boolean v2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mIsMainWindowCreated:Z

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-class v2, Lhk/a;

    monitor-enter v2

    :try_start_0
    sput-object v1, Lhk/a;->e:Lhk/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    monitor-exit v2

    iput-object v1, v0, Lhk/a;->a:Landroid/view/accessibility/AccessibilityManager;

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-class v2, Lhk/f;

    monitor-enter v2

    :try_start_1
    sput-object v1, Lhk/f;->d:Lhk/f;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v2

    iput-object v1, v0, Lhk/f;->a:Landroid/content/Context;

    iput-object v1, v0, Lhk/f;->b:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lhk/b;->a(Landroid/content/Context;)Lhk/b;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-class p0, Lhk/b;

    monitor-enter p0

    :try_start_2
    sput-object v1, Lhk/b;->d:Lhk/b;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :catchall_1
    move-exception p0

    monitor-exit v2

    throw p0

    :catchall_2
    move-exception p0

    monitor-exit v2

    throw p0
.end method

.method public callOnStartCommand()I
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isMainWindowCreated()Z

    move-result v0

    const-string v1, "Edge.CocktailBarUiController"

    if-nez v0, :cond_0

    const-string v0, "onStartCommand : Creating window..."

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->init()V

    goto :goto_0

    :cond_0
    const-string v0, "onStartCommand : window create flag already checked, confirm after 10 sec"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->startListeningIfHelpFinished()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateEdgeSetting()V

    const/4 p0, 0x1

    return p0
.end method

.method public collapseTray(I)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lhk/j;->b:Z

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->sendCollapseTray(I)V

    return-void
.end method

.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    return v0

    :cond_0
    iget v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mLatestAction:I

    const/16 v3, 0xc

    const/16 v4, 0x9

    if-ne v1, v3, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-ne v1, v4, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mLatestAction:I

    return v0

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    iput v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mLatestAction:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/16 v3, 0xa

    const/4 v5, 0x7

    const/4 v6, 0x2

    if-eq v1, v5, :cond_3

    if-eq v1, v4, :cond_4

    if-eq v1, v3, :cond_2

    return v0

    :cond_2
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->setAction(I)V

    goto :goto_0

    :cond_3
    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->setAction(I)V

    :cond_4
    :goto_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->detectGesture(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p0

    and-int/lit16 p0, p0, 0xff

    if-eq p0, v2, :cond_6

    if-eq p0, v6, :cond_5

    const/4 v1, 0x6

    if-eq p0, v1, :cond_6

    goto :goto_1

    :cond_5
    return v2

    :cond_6
    const/4 p0, 0x3

    invoke-virtual {p1, p0}, Landroid/view/MotionEvent;->setAction(I)V

    const-string p0, "Edge.CocktailBarUiController"

    const-string v1, "Gesture Detect & Set ACTION_CANCEL"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p0

    if-eqz p0, :cond_a

    if-eq p0, v2, :cond_9

    if-eq p0, v6, :cond_8

    return v0

    :cond_8
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->setAction(I)V

    goto :goto_2

    :cond_9
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->setAction(I)V

    goto :goto_2

    :cond_a
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->setAction(I)V

    :goto_2
    return v0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x4

    if-eq v0, v1, :cond_0

    if-eq v0, v3, :cond_0

    const/16 v1, 0xbb

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v2, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->collapseTray()Z

    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    if-ne p0, v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    return v2
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->dispatchTouch(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public dispatchTouchToChildContainer(Landroid/view/MotionEvent;)Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->dump(Ljava/io/PrintWriter;)V

    :cond_0
    return-void
.end method

.method public expandTray()V
    .locals 3

    sget-boolean v0, Lxj/a;->i:Z

    const-string v1, "Edge.CocktailBarUiController"

    const/4 v2, 0x2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    if-ne v0, v2, :cond_1

    const-string v0, "requestOpenTray: invalid on landscape"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhi/a;->f0(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "requestOpenTray: invalid on winner or smart view"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    return-void

    :cond_2
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->expandTray()V

    return-void
.end method

.method public getEdgeArea()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getEdgeArea()I

    move-result p0

    return p0
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    return-object p0
.end method

.method public getUiState()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result p0

    return p0
.end method

.method public getWindow()Landroid/view/Window;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mWindow:Landroid/view/Window;

    return-object p0
.end method

.method public handleUpdateCocktail(Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 4

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailInfo()Lcom/samsung/android/cocktailbar/CocktailInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/CocktailInfo;->getContentView()Landroid/widget/RemoteViews;

    move-result-object v1

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/CocktailInfo;->getContentInfo()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/CocktailInfo;->getClassInfo()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v1, :cond_0

    if-nez v2, :cond_0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    if-eqz v3, :cond_1

    invoke-virtual {v3, p1}, Lwk/i;->B(Lcom/samsung/android/cocktailbar/Cocktail;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->requestUpdateDescriptionLayout(Lcom/samsung/android/cocktailbar/Cocktail;)V

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->postUpdatePanel(Lcom/samsung/android/cocktailbar/Cocktail;)V

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "CocktailUpdateHandler - invalid cocktailInfo: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.CocktailBarUiController"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public hidePanelView(Ljava/lang/String;)V
    .locals 2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getEdgeArea()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v1

    iget v1, v1, Lhk/f;->c:F

    mul-float/2addr p1, v1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    float-to-int p1, p1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    const/4 v1, 0x0

    int-to-float p1, p1

    invoke-static {v0, v1, p1}, Loc/a;->z(Lel/b;FF)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibilitySettingView(I)V

    return-void
.end method

.method public initTriggerContainer()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    return-void
.end method

.method public initView()V
    .locals 5

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    if-nez v0, :cond_1

    new-instance v0, Lel/b;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getEdgeArea()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lel/b;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    const v1, 0x7f0a0625

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerLayout:Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->onDestroy()V

    :cond_0
    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    invoke-virtual {v1}, Lel/b;->getPanelContainerView()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->initContainers(Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getEdgeArea()I

    move-result v1

    invoke-virtual {v0, v1}, Lel/b;->setContainerGravityState(I)V

    :goto_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    const v1, 0x7f0a03b9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerLayout:Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setContainer(Lel/b;Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;Landroid/widget/FrameLayout;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->initAdapter()V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setContentView(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/view/View;->setFitsSystemWindows(Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    const v2, 0x7f1300e4

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ly0/y0;->k(Landroid/view/View;Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getWindow()Landroid/view/Window;

    move-result-object p0

    const v0, 0x106000d

    invoke-virtual {p0, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    return-void
.end method

.method public isExpandableTray()Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->isTrayVisibleState()Z

    move-result p0

    return p0
.end method

.method public isKeyguardShowingState()Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->isKeyguardShowingState()Z

    move-result p0

    return p0
.end method

.method public isMainUiInit()Z
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailHostController:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->getCocktailHost()Lcom/samsung/android/cocktailbar/CocktailHost;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isMainWindowCreated()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mIsMainWindowCreated:Z

    return p0
.end method

.method public onRotationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->initView()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onTrimMemory(Landroid/content/Context;I)V
    .locals 3

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isStartOnTrimMemory()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lhk/q;->a:Lhk/v;

    new-instance v1, Lq0/n;

    const/4 v2, 0x7

    invoke-direct {v1, p2, v2, p1}, Lq0/n;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lhk/v;->execute(Ljava/lang/Runnable;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPrevOnTrimTime:J

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x1

    sput-boolean p1, Lhk/j;->e:Z

    iget-object p1, p0, Lwk/i;->d:Ldl/c;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lwk/i;->c()I

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0, p1}, Lwk/i;->t(I)V

    goto :goto_0

    :cond_1
    const-string p0, "Edge.CocktailBarUiController"

    const-string p1, "onTrimMemory is ignored"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method public prepareRemovePanel(I)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    invoke-virtual {v0, p1}, Lwk/i;->d(I)Lcl/d;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->removeCachedDescriptionView(I)V

    :cond_1
    return-void
.end method

.method public requestShowPanel(I)V
    .locals 2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailUpdateHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->sendShowCocktail(IZI)V

    return-void
.end method

.method public requestStartListeningIfNeeds()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/j;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailHostController:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->createCocktailHost()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailHostController:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->startListening(Z)V

    :cond_0
    return-void
.end method

.method public requestStopListeningIfNeeds()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/j;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->removeAllPanelView()V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->removeAllPanelDescriptionView()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailUpdateHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    invoke-virtual {v0}, Lwk/i;->s()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v0

    iput-object v1, v0, Lwk/j;->b:Lcl/d;

    const/4 v1, 0x0

    iput v1, v0, Lwk/j;->c:I

    iget-object v1, v0, Lwk/j;->f:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    iget-object v0, v0, Lwk/j;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mCocktailHostController:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->stopListening()V

    :cond_1
    return-void
.end method

.method public setAlphaSettingView(F)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setAlphaSettingView(F)V

    return-void
.end method

.method public setCollapseWindow(I)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lhk/j;->b:Z

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setCollapseWindow()V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->sendSetCollapseWindow(I)V

    :goto_0
    return-void
.end method

.method public setFullScreenNavigationBar(Z)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mWindow:Landroid/view/Window;

    invoke-static {v0, p0, p1}, Lhi/a;->h1(Landroid/content/Context;Landroid/view/Window;Z)V

    return-void
.end method

.method public setMainWindowCreated(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mIsMainWindowCreated:Z

    return-void
.end method

.method public setMarginSettingView(I)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setMarginSettingView(I)V

    return-void
.end method

.method public setPanelViewVisible(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method public setScreenState(Ljava/lang/String;)V
    .locals 0

    .line 6
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->sendScreenStateChanged(Ljava/lang/String;)V

    return-void
.end method

.method public setScreenState(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    .line 2
    invoke-static {v0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v0

    .line 3
    iget-object v1, v0, Lwk/j;->b:Lcl/d;

    .line 4
    invoke-virtual {v0, v1}, Lwk/j;->h(Lcl/d;)V

    .line 5
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->screenTurnedOn(Z)V

    return-void
.end method

.method public setVisibilitySettingView(I)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibilitySettingView(I)V

    return-void
.end method

.method public setWindow(Landroid/view/Window;)V
    .locals 2

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mWindow:Landroid/view/Window;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    invoke-virtual {p1}, Lwk/i;->k()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->setFullScreenNavigationBar(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mWindow:Landroid/view/Window;

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lci/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lci/a;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mWindow:Landroid/view/Window;

    invoke-virtual {p1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setWindow(Landroid/view/Window;)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "The window is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public showPanelView(Ljava/lang/String;)V
    .locals 2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getEdgeArea()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v1

    iget v1, v1, Lhk/f;->c:F

    mul-float/2addr p1, v1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    float-to-int p1, p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mTriggerContainer:Lel/b;

    int-to-float p1, p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Loc/a;->z(Lel/b;FF)V

    return-void
.end method

.method public startResizePanelViewDown(Ljava/lang/String;)V
    .locals 2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    invoke-virtual {p0, p1}, Lwk/i;->e(Ljava/lang/String;)Lcl/d;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f0a03c9

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f0a00d3

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "startResizePanelViewDown ("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.CocktailBarUiController"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public stopResizePanelViewDown(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mPanelManager:Lwk/i;

    invoke-virtual {v0, p1}, Lwk/i;->e(Ljava/lang/String;)Lcl/d;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcl/d;->h()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->onConfigurationChanged()V

    const v1, 0x7f0a00d3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->animateFadeIn(Landroid/view/View;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "stopResizePanelViewDown ("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.CocktailBarUiController"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
