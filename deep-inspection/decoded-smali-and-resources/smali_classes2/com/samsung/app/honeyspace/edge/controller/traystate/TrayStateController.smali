.class public Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$InnerHandler;,
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;
    }
.end annotation


# static fields
.field private static final EDGE_POLICY_VISIBLE_DELAY_MS:I = 0x1f4

.field private static final MSG_EXPAND_WINDOW:I = 0x2

.field private static final MSG_SET_COCKTAILBAR_WINDOW_TYPE:I = 0x8

.field private static final MSG_SET_DEADZONEHOLE:I = 0x7

.field private static final MSG_SET_FOREGROUNDSERVICE_START:I = 0x6

.field private static final MSG_SET_TRAY_STATE:I = 0x5

.field private static final MSG_SYSTEM_UI_VISIBILITY_CHANGED:I = 0xb

.field private static final MSG_UPDATE_COCKTAILBAR_VISIBILITY:I = 0x9

.field private static final MSG_UPDATE_INPUT_RECT:I = 0x4

.field private static final MSG_UPDATE_WINDOW_PARAM:I = 0x1

.field private static final MSG_VISIBLE_BY_EDGE_POLICY:I = 0x3

.field private static final MSG_VISIBLE_BY_IMMERSIVE_MODE:I = 0xa

.field private static final START_ANIMATION_DURATION_MS:I = 0x14a

.field private static final TAG:Ljava/lang/String; = "Edge.TrayStateController"

.field public static final TRAY_STATE_FULL_WINDOW:I = 0x1

.field public static final TRAY_STATE_HIDE:I = 0x2

.field public static final TRAY_STATE_TRIGGER:I


# instance fields
.field private mAdapterListener:Ldl/b;

.field private mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

.field private final mCachedDescriptionView:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mDescriptionAnim:Landroid/animation/ValueAnimator;

.field private mDragContainer:Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

.field private mDynamicInputRegion:Lcom/samsung/lib/edge/frameworkreflector/DynamicInputRegionReflector;

.field private mEdgeArea:I

.field private final mHandler:Landroid/os/Handler;

.field private final mHandlerColorReceiver:Landroid/content/BroadcastReceiver;

.field private mHandlerDragView:Lbl/c;

.field private mIndexView:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

.field private mInjectorReflection:Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

.field private mOutTouchControlView:Landroid/view/View;

.field private mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

.field private mPanelDescriptionContainer:Landroid/widget/FrameLayout;

.field private mPrevTrayState:I

.field private final mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

.field private mSecurityPanelEnabled:Z

.field private mSettingBtnLayout:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

.field private mSettingEdgePanelEnabled:Z

.field private mSettingHandlePosition:F

.field private mSettingHandleSize:F

.field private mSettingHandleTransparency:I

.field private mSettingShowScreen:I

.field private final mSettingsManager:Lhk/d;

.field private mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

.field private mTriggerContainer:Lel/b;

.field private mTriggerLayout:Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

.field private mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

.field private final mVisibilityListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

.field private mWindow:Landroid/view/Window;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPrevTrayState:I

    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mCachedDescriptionView:Landroid/util/SparseArray;

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;

    invoke-direct {v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$7;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mVisibilityListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    new-instance v2, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$8;

    invoke-direct {v2, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$8;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandlerColorReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;

    invoke-direct {v2, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$InnerHandler;

    invoke-direct {v2, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$InnerHandler;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->createBgHandler()V

    invoke-static {}, Lhk/d;->a()Lhk/d;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingsManager:Lhk/d;

    new-instance v2, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-direct {v2, p1, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->initSettingValue()V

    sget-boolean v1, Lxj/a;->e:Z

    if-eqz v1, :cond_0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->registerHandlerColorReceiver()V

    :cond_0
    invoke-static {p1}, Lhi/a;->D(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/CocktailBarManager;

    move-result-object p1

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    if-nez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    invoke-virtual {p1, v0}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->updateCocktailBarPosition(I)V

    return-void
.end method

.method public static bridge synthetic A(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/view/Window;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    return-object p0
.end method

.method public static bridge synthetic B(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Lbl/c;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandlerDragView:Lbl/c;

    return-void
.end method

.method public static bridge synthetic C(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSecurityPanelEnabled:Z

    return-void
.end method

.method public static bridge synthetic D(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;F)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandlePosition:F

    return-void
.end method

.method public static bridge synthetic E(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;F)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandleSize:F

    return-void
.end method

.method public static bridge synthetic F(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandleTransparency:I

    return-void
.end method

.method public static bridge synthetic G(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingShowScreen:I

    return-void
.end method

.method public static bridge synthetic H(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->_setVisibleByEdgePolicy(Z)V

    return-void
.end method

.method public static bridge synthetic I(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->applySecurityPanelDescriptionView()V

    return-void
.end method

.method public static bridge synthetic J(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->handleUpdateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public static bridge synthetic K(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->processSystemUiVisibilityChanged(I)V

    return-void
.end method

.method public static bridge synthetic L(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/graphics/Rect;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->putInputRect(Landroid/graphics/Rect;)V

    return-void
.end method

.method public static bridge synthetic M(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setCocktailBarWindowType(I)V

    return-void
.end method

.method public static bridge synthetic N(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setDeadzoneHole(Landroid/os/Bundle;)V

    return-void
.end method

.method public static bridge synthetic O(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setForegroundServiceStart(Z)V

    return-void
.end method

.method public static bridge synthetic P(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleByShowScreen(Z)V

    return-void
.end method

.method public static bridge synthetic Q(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateCocktailBarVisibility(I)V

    return-void
.end method

.method public static bridge synthetic R(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Lcl/d;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateDescriptionLayout(Lcl/d;)V

    return-void
.end method

.method public static bridge synthetic S(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;ILcl/d;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateIndexView(ILcl/d;)V

    return-void
.end method

.method private _setVisibleByEdgePolicy(Z)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setVisibleByEdgePolicy(Z)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    :cond_0
    return-void
.end method

.method public static synthetic a(Landroid/view/View;Landroid/view/View;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->lambda$setDescriptionAnim$2(Landroid/view/View;Landroid/view/View;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private applySecurityPanelDescriptionView()V
    .locals 5

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lel/d;

    iget-boolean v4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSecurityPanelEnabled:Z

    if-eqz v4, :cond_0

    iget-object v4, v3, Lel/d;->q:Lcl/d;

    iget-boolean v4, v4, Lcl/d;->n:Z

    if-eqz v4, :cond_0

    iget-object v3, v3, Lel/d;->l:Landroid/view/ViewGroup;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_0
    iget-object v3, v3, Lel/d;->l:Landroid/view/ViewGroup;

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static synthetic b(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->lambda$initOutTouchControlView$1(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->lambda$initSettingBtn$0(Landroid/view/View;)V

    return-void
.end method

.method private clearCachedDescriptionView()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mCachedDescriptionView:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method private createBgHandler()V
    .locals 3

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "TrayStateController_BG"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    if-nez v1, :cond_0

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;-><init>(Landroid/os/Looper;Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    :cond_0
    return-void
.end method

.method public static bridge synthetic d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    return-object p0
.end method

.method public static bridge synthetic e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private expandWindow()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->removeUpdateMessage()V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public static bridge synthetic f(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDragContainer:Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    return-object p0
.end method

.method private forceExpandTray()V
    .locals 5

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->onExitState()V

    const/4 v0, 0x1

    sput-boolean v0, Lhk/j;->c:Z

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->putInputRect(Landroid/graphics/Rect;I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerContainer()Lel/b;

    move-result-object v1

    const v4, 0x7f0a0626

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setMarginSettingView()Z

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-le v1, v0, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getOutTouchView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getDragContainer()Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->setVisibility(I)V

    sget-object v1, Luh/a;->i:Lbk/a;

    if-nez v1, :cond_1

    new-instance v1, Lbk/a;

    const/16 v2, 0xd

    invoke-direct {v1, v2}, Lbk/a;-><init>(I)V

    sput-object v1, Luh/a;->i:Lbk/a;

    :cond_1
    sget-object v1, Luh/a;->i:Lbk/a;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Lhi/a;->E(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/SemCocktailBarManager;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    const-string v4, "getSystemBarAppearance"

    invoke-virtual {v1, v2, v4}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3

    :goto_0
    move v1, v3

    goto :goto_1

    :cond_3
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_1
    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_4

    move v3, v0

    :cond_4
    sput-boolean v3, Lhi/a;->d:Z

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-static {v1, v2, v3}, Lhi/a;->A(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;Landroid/view/Window;)V

    invoke-virtual {p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "Edge.TrayStateController"

    const-string v3, "Remove messages about changed edge visible"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v1, :cond_5

    invoke-virtual {v1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setVisibleByEdgePolicy(Z)V

    :cond_5
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->expandWindow()V

    return-void
.end method

.method public static bridge synthetic g(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    return p0
.end method

.method private getCachedDescriptionView(Lcom/samsung/android/cocktailbar/Cocktail;)Landroid/view/View;
    .locals 5

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v0

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->isPackageUpdated()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, ")."

    const-string v4, "Edge.TrayStateController"

    if-eqz v1, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "getCachedDescriptionView : packaged was updated("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mCachedDescriptionView:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ref/WeakReference;

    if-nez p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "getCachedDescriptionView : descriptionViewRef is null("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_1
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    if-nez p0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "getCachedDescriptionView : descriptionView is null("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_2
    return-object p0
.end method

.method private getMatchedDescriptionView(Lcl/d;)Lel/d;
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lel/d;

    iget-object v3, v2, Lel/d;->q:Lcl/d;

    if-eqz v3, :cond_0

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v0

    :goto_1
    if-eqz v3, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private getNextDescriptionView(Lcl/d;)Landroid/view/View;
    .locals 3

    invoke-virtual {p1}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCachedDescriptionView(Lcom/samsung/android/cocktailbar/Cocktail;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p0, v0

    check-cast p0, Lel/d;

    invoke-virtual {p0, p1}, Lel/d;->i(Lcl/d;)V

    goto :goto_0

    :cond_0
    new-instance v0, Lel/d;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    invoke-direct {v0, v1, p1, v2}, Lel/d;-><init>(Landroid/content/Context;Lcl/d;I)V

    invoke-virtual {v0}, Lel/d;->e()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result p1

    invoke-direct {p0, p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->putCachedDescriptionView(ILandroid/view/View;)V

    :cond_1
    :goto_0
    return-object v0
.end method

.method public static bridge synthetic h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private handleUpdateWindowParam(Landroid/view/WindowManager$LayoutParams;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    const-string v1, "Edge.TrayStateController"

    if-nez v0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "handleUpdateWindowParam: WindowManager is null "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_1
    const-string v0, "handleUpdateWindowParam: decorview is not attached yet"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    iget p0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 p1, -0x1

    if-ne p0, p1, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    sput-boolean p0, Lhk/j;->d:Z

    return-void
.end method

.method public static bridge synthetic i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lbl/c;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandlerDragView:Lbl/c;

    return-object p0
.end method

.method private initDescriptionContainer()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    iget-object v0, v0, Lwk/i;->d:Ldl/c;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mAdapterListener:Ldl/b;

    iget-object v0, v0, Ldl/c;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mAdapterListener:Ldl/b;

    if-eqz p0, :cond_0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private initDragView()V
    .locals 4

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    const v3, 0x7f0a01c2

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDragContainer:Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    return-void
.end method

.method private initIndexView()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    const v1, 0x7f0a01da

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mIndexView:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    return-void
.end method

.method private initOutTouchControlView(Lel/b;)V
    .locals 1

    const v0, 0x7f0a03a3

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mOutTouchControlView:Landroid/view/View;

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/d;

    invoke-direct {v0, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/d;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private initSettingBtn()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    const v1, 0x7f0a0230

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingBtnLayout:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lhi/a;->X0(ILandroid/view/View;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingBtnLayout:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/c;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initSettingValue()V
    .locals 23

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lk9/c;->F(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lk9/c;->M(Landroid/content/Context;)F

    move-result v1

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandleSize:F

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lk9/c;->L(Landroid/content/Context;)F

    move-result v1

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandlePosition:F

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lk9/c;->O(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandleTransparency:I

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lk9/c;->G(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingShowScreen:I

    new-instance v8, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$2;

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-direct {v8, v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$2;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/os/Handler;)V

    new-instance v15, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$3;

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-direct {v15, v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$3;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/os/Handler;)V

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$4;

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, v0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$4;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/os/Handler;)V

    new-instance v14, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$5;

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-direct {v14, v0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$5;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/os/Handler;)V

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingsManager:Lhk/d;

    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x2

    const-string v5, "edge_handler_position_percent"

    const-class v6, Ljava/lang/Float;

    iget-object v7, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v7}, Lk9/c;->J(Landroid/content/Context;)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-virtual/range {v2 .. v8}, Lhk/d;->d(Landroid/content/ContentResolver;ILjava/lang/String;Ljava/lang/Class;Ljava/lang/Number;Lhk/c;)V

    iget-object v9, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingsManager:Lhk/d;

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    const/4 v11, 0x3

    const-string v12, "edge_handle_size_percent"

    const-class v13, Ljava/lang/Float;

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lk9/c;->I(Landroid/content/Context;)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    move-object v3, v14

    move-object v14, v2

    invoke-virtual/range {v9 .. v15}, Lhk/d;->d(Landroid/content/ContentResolver;ILjava/lang/String;Ljava/lang/Class;Ljava/lang/Number;Lhk/c;)V

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingsManager:Lhk/d;

    iget-object v4, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v17

    const/16 v18, 0x3

    const-string v19, "edge_handle_transparency"

    const-class v20, Ljava/lang/Integer;

    const/16 v4, 0x46

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    move-object/from16 v16, v2

    move-object/from16 v22, v1

    invoke-virtual/range {v16 .. v22}, Lhk/d;->d(Landroid/content/ContentResolver;ILjava/lang/String;Ljava/lang/Class;Ljava/lang/Number;Lhk/c;)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingsManager:Lhk/d;

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v17

    const/16 v18, 0x2

    const-string v19, "edge_show_screen"

    const-class v20, Ljava/lang/Integer;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    move-object/from16 v16, v1

    move-object/from16 v22, v3

    invoke-virtual/range {v16 .. v22}, Lhk/d;->d(Landroid/content/ContentResolver;ILjava/lang/String;Ljava/lang/Class;Ljava/lang/Number;Lhk/c;)V

    iget v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    sput v1, Lhk/j;->a:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initSettingValue : area : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " , size: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandleSize:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " , pos: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandlePosition:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " trans: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandleTransparency:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " showScreen: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingShowScreen:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Edge.TrayStateController"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhi/a;->i1(Landroid/content/Context;)V

    return-void
.end method

.method public static bridge synthetic j(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mIndexView:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    return-object p0
.end method

.method public static bridge synthetic k(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mInjectorReflection:Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    return-object p0
.end method

.method public static bridge synthetic l(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mOutTouchControlView:Landroid/view/View;

    return-object p0
.end method

.method private synthetic lambda$initOutTouchControlView$1(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p2, 0x5

    if-eq p1, p2, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->actOutTouch()V

    const/4 p0, 0x1

    return p0
.end method

.method private lambda$initSettingBtn$0(Landroid/view/View;)V
    .locals 2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    new-instance p1, Landroid/content/Intent;

    const-string v0, "com.samsung.app.honeyspace.edge.settings.SETTINGSMAIN"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-class v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;

    invoke-virtual {p1, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const v0, 0x8000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v0, "FromPanel"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/4 v0, 0x0

    const/high16 v1, 0xc000000

    invoke-static {p0, v0, p1, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-static {p1, p0}, Lhi/a;->u0(Landroid/app/PendingIntent;Landroid/content/Context;)V

    return-void
.end method

.method private static synthetic lambda$setDescriptionAnim$2(Landroid/view/View;Landroid/view/View;Landroid/animation/ValueAnimator;)V
    .locals 1

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    if-eqz p0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public static bridge synthetic m(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    return-object p0
.end method

.method public static bridge synthetic n(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method public static bridge synthetic o(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPrevTrayState:I

    return p0
.end method

.method public static bridge synthetic p(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    return-object p0
.end method

.method private processSystemUiVisibilityChanged(I)V
    .locals 2

    const-string v0, "systemUiVisibilityChanged : "

    const-string v1, " "

    invoke-static {v0, p1, v1}, Landroidx/appcompat/widget/b3;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.TrayStateController"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_5

    and-int/lit8 p1, p1, 0x4

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    sput-boolean v0, Lhi/a;->c:Z

    invoke-direct {p0, v1, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleByImmersiveMode(ZI)V

    goto :goto_0

    :cond_0
    sput-boolean v1, Lhi/a;->c:Z

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isKeyguardShowing()Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    sget-boolean p1, Lhk/j;->c:Z

    if-eqz p1, :cond_2

    return-void

    :cond_2
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    instance-of p1, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    if-eqz p1, :cond_4

    sget-boolean p1, Lhk/j;->b:Z

    if-eqz p1, :cond_3

    const/16 p1, 0x12c

    invoke-direct {p0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleByImmersiveMode(ZI)V

    :cond_3
    return-void

    :cond_4
    invoke-direct {p0, v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleByImmersiveMode(ZI)V

    goto :goto_0

    :cond_5
    sput-boolean v1, Lhi/a;->c:Z

    invoke-direct {p0, v1, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleByImmersiveMode(ZI)V

    :goto_0
    return-void
.end method

.method private putCachedDescriptionView(ILandroid/view/View;)V
    .locals 1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mCachedDescriptionView:Landroid/util/SparseArray;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private putInputRect(Landroid/graphics/Rect;)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDynamicInputRegion:Lcom/samsung/lib/edge/frameworkreflector/DynamicInputRegionReflector;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/lib/edge/frameworkreflector/DynamicInputRegionReflector;

    invoke-direct {v0}, Lcom/samsung/lib/edge/frameworkreflector/DynamicInputRegionReflector;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDynamicInputRegion:Lcom/samsung/lib/edge/frameworkreflector/DynamicInputRegionReflector;

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDynamicInputRegion:Lcom/samsung/lib/edge/frameworkreflector/DynamicInputRegionReflector;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {v0, v1, p1}, Lcom/samsung/lib/edge/frameworkreflector/DynamicInputRegionReflector;->putRect(Landroid/view/Window;Landroid/graphics/Rect;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "putInputRect mDynamicInputRegion="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDynamicInputRegion:Lcom/samsung/lib/edge/frameworkreflector/DynamicInputRegionReflector;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.TrayStateController"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static bridge synthetic q(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSecurityPanelEnabled:Z

    return p0
.end method

.method public static bridge synthetic r(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingBtnLayout:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    return-object p0
.end method

.method private registerHandlerColorReceiver()V
    .locals 3

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "edge_handler_color"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandlerColorReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method public static bridge synthetic s(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)F
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandlePosition:F

    return p0
.end method

.method private setCocktailBarWindowType(I)V
    .locals 0

    :try_start_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lhi/a;->D(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/CocktailBarManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->updateCocktailBarWindowType(I)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private setDeadzoneHole(Landroid/os/Bundle;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p1, p0}, Ltm/a;->p0(Landroid/os/Bundle;Landroid/content/Context;)V

    return-void
.end method

.method private setDescriptionAnim(Landroid/view/View;Landroid/view/View;)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDescriptionAnim:Landroid/animation/ValueAnimator;

    new-instance v1, Ly0/g1;

    invoke-direct {v1, p1, p2}, Ly0/g1;-><init>(Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDescriptionAnim:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$6;

    invoke-direct {v0, p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$6;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/view/View;)V

    invoke-virtual {p2, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDescriptionAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x14a

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDescriptionAnim:Landroid/animation/ValueAnimator;

    sget-object p2, Lhk/u;->b:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDescriptionAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private setForegroundServiceStart(Z)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    const-class v2, Lcom/samsung/app/honeyspace/edge/CocktailBarForegroundService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    :goto_0
    return-void
.end method

.method private setVisibleByImmersiveMode(ZI)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    int-to-long v0, p2

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private setVisibleByShowScreen(Z)V
    .locals 1

    sget-boolean v0, Lxj/a;->o:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lxj/a;->k:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setVisibleByShowScreen(Z)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    :cond_1
    :goto_0
    return-void
.end method

.method public static bridge synthetic t(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)F
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandleSize:F

    return p0
.end method

.method public static bridge synthetic u(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingHandleTransparency:I

    return p0
.end method

.method private unRegisterHandlerColorReceiver()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandlerColorReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method private updateActiveEdgeArea()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x35

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    goto :goto_0

    :cond_1
    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    :goto_0
    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method private updateCocktailBarVisibility(I)V
    .locals 1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lhi/a;->D(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/CocktailBarManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->updateCocktailBarVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lhi/a;->D(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/CocktailBarManager;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->updateCocktailBarVisibility(I)V

    :goto_0
    return-void
.end method

.method private updateCocktailbarVisibility(I)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private updateDescriptionLayout()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 2
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    .line 3
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lel/d;

    .line 4
    iget v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    .line 5
    invoke-virtual {v2}, Landroid/view/ViewGroup;->removeAllViews()V

    const/4 v4, -0x1

    .line 6
    iput v4, v2, Lel/d;->u:I

    const/4 v4, 0x0

    .line 7
    iput-object v4, v2, Lel/d;->o:Landroid/view/View;

    .line 8
    iput v3, v2, Lel/d;->s:I

    .line 9
    invoke-virtual {v2, v3}, Lel/d;->d(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private updateDescriptionLayout(Lcl/d;)V
    .locals 3

    const-string v0, "Edge.TrayStateController"

    if-nez p1, :cond_0

    const-string p1, "updateDescriptionLayout invalid panelview"

    .line 10
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 11
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    return-void

    .line 12
    :cond_0
    invoke-virtual {p1}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v1

    if-nez v1, :cond_1

    const-string p1, "updateDescriptionLayout invalid cocktail"

    .line 13
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    return-void

    .line 15
    :cond_1
    invoke-virtual {v1}, Lcom/samsung/android/cocktailbar/Cocktail;->getProviderInfo()Lcom/samsung/android/cocktailbar/CocktailProviderInfo;

    move-result-object v1

    iget-boolean v1, v1, Lcom/samsung/android/cocktailbar/CocktailProviderInfo;->labelHide:Z

    if-eqz v1, :cond_2

    const-string p1, "updateDescriptionLayout labelHide"

    .line 16
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 18
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    return-void

    .line 19
    :cond_2
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDescriptionAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 20
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDescriptionAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDescriptionAnim:Landroid/animation/ValueAnimator;

    .line 22
    :cond_3
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 23
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getMatchedDescriptionView(Lcl/d;)Lel/d;

    move-result-object v0

    .line 24
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->removeAllViews()V

    if-eqz v0, :cond_4

    .line 25
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 26
    invoke-virtual {v0, p1}, Lel/d;->i(Lcl/d;)V

    goto :goto_0

    .line 27
    :cond_4
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 28
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getNextDescriptionView(Lcl/d;)Landroid/view/View;

    move-result-object p1

    .line 29
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 30
    invoke-direct {p0, v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setDescriptionAnim(Landroid/view/View;Landroid/view/View;)V

    .line 31
    :goto_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->applySecurityPanelDescriptionView()V

    return-void
.end method

.method private updateIndexView(ILcl/d;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mIndexView:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->e:Lf/l;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->e:Lf/l;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mIndexView:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {p2}, Lcl/d;->getLabel()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result p0

    invoke-virtual {v0, p1, p0, p2}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->c(IILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static bridge synthetic v(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingShowScreen:I

    return p0
.end method

.method private viewDataChangedForDescriptionView(Lcl/d;I)V
    .locals 2

    invoke-virtual {p1}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mCachedDescriptionView:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getMatchedDescriptionView(Lcl/d;)Lel/d;

    move-result-object v1

    :cond_1
    if-nez v1, :cond_2

    return-void

    :cond_2
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object p0

    invoke-virtual {p0}, Lwk/j;->b()I

    move-result p0

    if-ne p0, v0, :cond_3

    check-cast v1, Lel/d;

    invoke-virtual {v1, p2}, Lel/d;->k(I)V

    goto :goto_1

    :cond_3
    check-cast v1, Lel/d;

    invoke-virtual {v1, p2}, Lel/d;->setDirtyDataChanged(I)V

    :goto_1
    return-void
.end method

.method public static bridge synthetic w(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    return-object p0
.end method

.method public static bridge synthetic x(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lel/b;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    return-object p0
.end method

.method public static bridge synthetic y(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerLayout:Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    return-object p0
.end method

.method public static bridge synthetic z(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    return-object p0
.end method


# virtual methods
.method public applySecurityPanelView()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSecurityPanelEnabled:Z

    invoke-virtual {v0, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->applySecurityPanelView(Z)V

    :cond_0
    return-void
.end method

.method public collapseTray()Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->onCloseTray()Z

    move-result p0

    return p0
.end method

.method public dispatchTouch(Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;-><init>(Landroid/content/Context;Landroid/os/IBinder;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mInjectorReflection:Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->dispatchTouch(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    const-string v2, "dump_shared_pref"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "tray_state"

    const-string v5, ""

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "handler_move"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "handler_size"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "handler_transparency"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "default_panel_load"

    invoke-interface {p0, v1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    return-void
.end method

.method public expandTray()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isTrayVisible()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expandTray: non expandable policy "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->getState()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Edge.TrayStateController"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    instance-of v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->forceExpandTray()V

    :cond_1
    return-void
.end method

.method public getCurrentUiState()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getUiState()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x2

    return p0
.end method

.method public getEdgeArea()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    return p0
.end method

.method public isKeyguardShowingState()Z
    .locals 1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-nez p0, :cond_0

    const-string p0, "Edge.TrayStateController"

    const-string v0, "isKeyguardShowingState() mTrayVisibilityController is null.."

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isKeyguardShowingState()Z

    move-result p0

    return p0
.end method

.method public isSecurityPanelEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSecurityPanelEnabled:Z

    return p0
.end method

.method public isTrayVisibleState()Z
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isTrayVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isTrayVisibleState: non expandable policy "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->getState()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-string p0, "null"

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Edge.TrayStateController"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 6

    :try_start_0
    const-string v0, "TrayState onConfigurationChanged"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v0

    iget v0, v0, Lhk/e;->a:I

    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v1

    iget v1, v1, Lhk/e;->b:I

    iget v4, p1, Landroid/content/res/Configuration;->densityDpi:I

    if-eq v1, v4, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v4

    iget v4, v4, Lhk/e;->c:I

    iget v5, p1, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    if-eq v4, v5, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v4, :cond_6

    if-nez v1, :cond_5

    if-eqz v2, :cond_3

    goto :goto_4

    :cond_3
    if-eqz v0, :cond_6

    invoke-virtual {v4, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->onOrientationChanged(Landroid/content/res/Configuration;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateRotationTrayVisible()V

    sget-object v1, Lk9/a;->m:Lzj/a;

    if-nez v1, :cond_4

    const-string v1, "getCompassCalibratingState"

    invoke-static {v1}, Lk9/a;->u0(Ljava/lang/String;)V

    move v1, v3

    goto :goto_3

    :cond_4
    sget-boolean v1, Lk9/a;->n:Z

    :goto_3
    if-nez v1, :cond_6

    invoke-virtual {p0, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    goto :goto_5

    :cond_5
    :goto_4
    invoke-virtual {v4, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->onConfigurationChanged()V

    :cond_6
    :goto_5
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v1

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v2

    iget-object v2, v2, Lhk/e;->i:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    const v4, 0x7f1300e4

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ly0/y0;->k(Landroid/view/View;Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerLayout:Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f1300df

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lel/b;->d()V

    :cond_7
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->clearCachedDescriptionView()V

    :cond_8
    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    instance-of v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    if-eqz v1, :cond_9

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->onEnterState()V

    :cond_9
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateDescriptionLayout()V

    sget-boolean v0, Lxj/a;->i:Z

    if-eqz v0, :cond_a

    invoke-static {p1}, Lhk/y;->k(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_b

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    goto :goto_6

    :cond_b
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->unhideTray()V

    goto :goto_6

    :cond_c
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    if-eqz v0, :cond_e

    sget-boolean v1, Lxj/a;->j:Z

    if-eqz v1, :cond_e

    sget-object v1, Lhk/p;->a:Landroid/graphics/Rect;

    iget-object v2, v0, Lel/b;->x:Landroid/graphics/Rect;

    invoke-virtual {v2, v1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual {v2, v1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    invoke-virtual {v0}, Lel/b;->i()V

    :cond_d
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, p1, v3}, Lel/b;->f(IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_e
    :goto_6
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public onCreate()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mVisibilityListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    invoke-direct {v0, v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mAdapterListener:Ldl/b;

    if-nez v0, :cond_1

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$1;

    invoke-direct {v0, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$1;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mAdapterListener:Ldl/b;

    :cond_1
    return-void
.end method

.method public onDestroy()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->onDestroy()V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mAdapterListener:Ldl/b;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    iget-object v0, v0, Lwk/i;->d:Ldl/c;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mAdapterListener:Ldl/b;

    iget-object v0, v0, Ldl/c;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_1
    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mAdapterListener:Ldl/b;

    :cond_2
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingsManager:Lhk/d;

    iget-object v2, v0, Lhk/d;->a:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    iget-object v2, v0, Lhk/d;->b:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    iget-object v0, v0, Lhk/d;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    sget-boolean v0, Lxj/a;->e:Z

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->unRegisterHandlerColorReceiver()V

    :cond_3
    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mInjectorReflection:Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->onDestroy()V

    return-void
.end method

.method public onFoldStateChanged(Z)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lk9/c;->G(Landroid/content/Context;)I

    move-result p1

    if-eq p1, v1, :cond_0

    move v0, v1

    :cond_0
    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleByShowScreen(Z)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lk9/c;->G(Landroid/content/Context;)I

    move-result p1

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    move v0, v1

    :cond_2
    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleByShowScreen(Z)V

    :goto_0
    return-void
.end method

.method public onNoteComponent(Landroid/content/ComponentName;)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lhi/a;->h0(Landroid/content/Context;Landroid/content/ComponentName;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->onNoteComponent()V

    :cond_0
    return-void
.end method

.method public removeAllPanelDescriptionView()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Lel/d;

    if-eqz v3, :cond_0

    check-cast v2, Lel/d;

    const/4 v3, 0x0

    iput-object v3, v2, Lel/d;->w:Lcom/android/systemui/plugins/omni/b;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    return-void
.end method

.method public removeCachedDescriptionView(I)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mCachedDescriptionView:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public requestTrayVisibility()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    :cond_0
    return-void
.end method

.method public requestUpdateDescriptionLayout(Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v0

    invoke-virtual {v0}, Lwk/j;->b()I

    move-result v1

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result p1

    if-ne v1, p1, :cond_0

    invoke-virtual {v0}, Lwk/j;->c()Lcl/d;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateDescriptionLayout(Lcl/d;)V

    :cond_0
    return-void
.end method

.method public requestUpdateVisible()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->onUpdateVisible()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    invoke-virtual {v0, v1}, Lel/b;->c(I)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateDescriptionLayout()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mDragContainer:Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->updateVisibleArea(I)V

    return-void
.end method

.method public resetAnimation()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->resetAnim()V

    return-void
.end method

.method public screenTurnedOn(Z)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->screenTurnedOn(Z)V

    :cond_0
    return-void
.end method

.method public setAlphaSettingView(F)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingBtnLayout:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public setCollapseWindow()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getUiState()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    :cond_0
    return-void
.end method

.method public setContainer(Lel/b;Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;Landroid/widget/FrameLayout;)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    if-eqz v0, :cond_0

    if-eq v0, p1, :cond_1

    :cond_0
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->initSettingBtn()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->initIndexView()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->initDragView()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->clearCachedDescriptionView()V

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->initOutTouchControlView(Lel/b;)V

    :cond_1
    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelContainerController:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    iput-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerLayout:Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    iput-object p4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPanelDescriptionContainer:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->initDescriptionContainer()V

    sget-boolean p1, Lxj/a;->e:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerLayout:Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p2}, Lhk/t;->a(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;->setHandlerColor(I)V

    :cond_2
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    const/4 p2, 0x0

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isTrayVisible()Z

    move-result p1

    if-eqz p1, :cond_3

    move p1, p2

    goto :goto_0

    :cond_3
    const/4 p1, 0x2

    :goto_0
    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->onUpdateVisible()V

    :cond_5
    :goto_1
    sget-boolean p1, Lhk/j;->j:Z

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    const/4 p3, 0x1

    invoke-static {p1, p3}, Lhi/a;->K(Landroid/content/Context;I)Landroid/content/ComponentName;

    move-result-object p1

    if-eqz p1, :cond_6

    const-string p3, "com.samsung.android.retail.screensaver"

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "Edge.TrayStateController"

    const-string p3, "isRetailScreenSaver"

    invoke-static {p1, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleByEdgePolicy(Z)V

    :cond_6
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p1

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    const p3, 0x7f0a00d2

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    const p4, 0x7f0a0102

    invoke-virtual {p3, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setFullBlurDimView(Landroid/view/View;Landroid/view/View;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->removeFullBlurBg()V

    return-void
.end method

.method public setCoverState(Z)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setVisibleByCoverState(Z)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    :goto_0
    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    :cond_1
    return-void
.end method

.method public setEdgeArea(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    sput p1, Lhk/j;->a:I

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateActiveEdgeArea()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->clearCachedDescriptionView()V

    return-void
.end method

.method public setImmersiveMode(Z)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz p0, :cond_0

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setVisibleByImmersiveMode(Z)V

    :cond_0
    return-void
.end method

.method public setMarginSettingView(I)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingBtnLayout:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mEdgeArea:I

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v1, p1

    invoke-virtual {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->b(II)V

    return-void
.end method

.method public setTriggerClickListener()V
    .locals 1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    instance-of v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->setTriggerClickListener()V

    :cond_0
    return-void
.end method

.method public setUiState(I)V
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    sput-boolean v0, Lhk/j;->i:Z

    :cond_0
    const-string v1, "setUiState "

    const-string v2, " : "

    invoke-static {v1, p1, v2}, Landroidx/appcompat/widget/b3;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->resetAnim()V

    :cond_1
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    move v2, v3

    goto :goto_0

    :cond_2
    move v2, v0

    :goto_0
    sget-boolean v5, Lxj/a;->i:Z

    if-eqz v5, :cond_3

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_4

    :cond_3
    if-eqz v2, :cond_4

    const-string p1, "-isHideByOrientationPolicy : "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " isFolded : "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move p1, v4

    :cond_4
    sget-boolean v2, Lxj/a;->k:Z

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string p1, "-Winner Folded "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move p1, v4

    :cond_5
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lhi/a;->f0(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string p1, "-Connected SmartView "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move p1, v4

    :cond_6
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result v2

    iput v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPrevTrayState:I

    const-string v2, " already 2"

    const-string v5, "Edge.TrayStateController"

    if-eqz p1, :cond_a

    if-eq p1, v3, :cond_8

    if-eq p1, v4, :cond_7

    goto/16 :goto_7

    :cond_7
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    instance-of v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateHide;

    if-eqz v0, :cond_13

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_8
    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingEdgePanelEnabled:Z

    if-nez v0, :cond_9

    goto/16 :goto_6

    :cond_9
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    instance-of v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    if-eqz v0, :cond_13

    const-string p0, " already 1"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_a
    iget-object v6, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v6, :cond_c

    invoke-virtual {v6}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isTrayVisible()Z

    move-result v6

    if-nez v6, :cond_b

    goto :goto_1

    :cond_b
    move v6, v0

    goto :goto_2

    :cond_c
    :goto_1
    move v6, v3

    :goto_2
    iget-boolean v7, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingEdgePanelEnabled:Z

    if-eqz v7, :cond_f

    if-eqz v6, :cond_d

    goto :goto_4

    :cond_d
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    instance-of v2, v2, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    if-eqz v2, :cond_13

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    sget v2, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_WINDOW_SIZE_TRIGGER:I

    if-eq p1, v2, :cond_e

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->cancelAnim()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->onEnterState()V

    const-string p0, " re-enter "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_e
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->requestShowTriggerView()V

    const-string p0, " already "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_f
    :goto_4
    const-string p1, ""

    if-nez v7, :cond_10

    const-string v0, "-isDisabled "

    goto :goto_5

    :cond_10
    move-object v0, p1

    :goto_5
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_11

    const-string p1, "-isHideByTrayVisibilityState "

    :cond_11
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    instance-of p1, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateHide;

    if-eqz p1, :cond_12

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_12
    :goto_6
    move p1, v4

    :cond_13
    :goto_7
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->onExitState()V

    :cond_14
    if-eq p1, v3, :cond_16

    if-eq p1, v4, :cond_15

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-direct {v0, v2, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    goto :goto_8

    :cond_15
    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateHide;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-direct {v0, v2, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateHide;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    goto :goto_8

    :cond_16
    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-direct {v0, v2, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->loggingBackgroundProcess(Landroid/content/Context;)V

    :goto_8
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->onEnterState()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    invoke-virtual {v0, p1}, Lel/b;->setUiState(I)V

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateCocktailbarVisibility(I)V

    iget p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mPrevTrayState:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " --> "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setUserComplete(Z)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setUserComplete(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isTrayVisible()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    :goto_0
    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    :cond_1
    return-void
.end method

.method public setVisibilitySettingView(I)V
    .locals 0

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingBtnLayout:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->d()V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingBtnLayout:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->a()V

    :goto_0
    return-void
.end method

.method public setVisibleByEdgePolicy(Z)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getUiState()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    const-wide/16 v0, 0x1f4

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :goto_0
    return-void
.end method

.method public setVisibleBySip(Z)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setVisibleBySip(Z)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    :cond_0
    return-void
.end method

.method public setWindow(Landroid/view/Window;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mWindow:Landroid/view/Window;

    invoke-virtual {p1, p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setWindow(Landroid/view/Window;)V

    return-void
.end method

.method public setWindowType(I)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz p1, :cond_0

    invoke-virtual {p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setFullScreenType(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result p1

    if-eq p1, v1, :cond_2

    invoke-virtual {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->setFullScreenType(Z)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    :cond_2
    :goto_0
    return-void
.end method

.method public systemUiVisibilityChanged(I)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mBgHandler:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    instance-of p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    if-eqz p0, :cond_1

    const-wide/16 v1, 0x0

    goto :goto_0

    :cond_1
    const-wide/16 v1, 0x64

    :goto_0
    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public unhideTray()V
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTrayVisibilityController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->isTrayVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mUiState:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->onUpdateVisible()V

    :cond_1
    :goto_0
    return-void
.end method

.method public updateDisplayCutout()V
    .locals 3

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mTriggerContainer:Lel/b;

    if-eqz p0, :cond_0

    sget-boolean v0, Lxj/a;->j:Z

    if-eqz v0, :cond_0

    sget-object v0, Lhk/p;->a:Landroid/graphics/Rect;

    iget-object v1, p0, Lel/b;->x:Landroid/graphics/Rect;

    invoke-virtual {v1, v0}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    invoke-virtual {p0}, Lel/b;->i()V

    :cond_0
    return-void
.end method

.method public updateEdgeSetting()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lzn/a;->I(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingEdgePanelEnabled:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateEdgeSetting: edge enable setting= panel : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingEdgePanelEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.TrayStateController"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mSettingEdgePanelEnabled:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->requestTrayVisibility()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setCocktailBarWindowType(I)V

    :goto_0
    return-void
.end method

.method public updateWindowParam(Landroid/view/WindowManager$LayoutParams;)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public viewDataChanged(Lcl/h;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->viewDataChangedForDescriptionView(Lcl/d;I)V

    return-void
.end method
