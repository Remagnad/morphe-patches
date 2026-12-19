.class public Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;
.super Landroid/os/Handler;
.source "SourceFile"


# static fields
.field public static final MSG_COLLAPSE_TRAY:I = 0x5

.field public static final MSG_DREAMING_STARTED:I = 0x3

.field public static final MSG_DREAMING_STOPPED:I = 0x4

.field public static final MSG_EXPAND_TRAY:I = 0x6

.field public static final MSG_INIT_VIEW:I = 0x9

.field public static final MSG_ONNOTE_RESUME_COMPONENT:I = 0xa

.field public static final MSG_PANEL_CONFIG_CHANGED:I = 0x8

.field public static final MSG_REMAKE_PANEL:I = 0x7

.field public static final MSG_RESET_ANIMATION:I = 0xe

.field public static final MSG_SET_COLLAPSE_WINDOW:I = 0xd

.field public static final MSG_UPDATE_SIP_STATUS:I = 0xc

.field public static final MSG_USER_SETUP_COMPLETE:I = 0x1

.field public static final REMAKE_TRIGGER_CONTAINER:I = 0x1

.field private static final SIP_INVISIBLE:I = 0x0

.field private static final SIP_UNDEFINED:I = 0x2

.field private static final SIP_VISIBLE:I = 0x1

.field private static final TAG:Ljava/lang/String; = "Edge.CocktailBarUiHandler"

.field public static final UPDATE_PANEL_CONFIGURATION_DELAY:I = 0x12c

.field private static final UPDATE_SIP_STATUS_DELAY:J = 0x12cL


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDeviceStateManager:Lwk/e;

.field private mIsSipVisible:I

.field private final mPanelManager:Lwk/i;

.field private mPrevScreeAction:Ljava/lang/String;

.field private final mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

.field private final mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Lwk/i;Lwk/e;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mIsSipVisible:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPrevScreeAction:Ljava/lang/String;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mContext:Landroid/content/Context;

    iput-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    iput-object p4, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    iput-object p5, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPanelManager:Lwk/i;

    iput-object p6, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mDeviceStateManager:Lwk/e;

    return-void
.end method

.method private getKeyboardHeight()I
    .locals 2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mContext:Landroid/content/Context;

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    const/4 v1, 0x4

    invoke-static {p0, v0, v1}, Lhi/a;->C(Landroid/content/Context;II)I

    move-result p0

    return p0
.end method

.method private initView(Landroid/os/Message;)V
    .locals 1

    iget p1, p1, Landroid/os/Message;->arg1:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->initTriggerContainer()V

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->initView()V

    return-void
.end method

.method private isNeedToHideTrayBySip()Z
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lk9/c;->L(Landroid/content/Context;)F

    move-result v1

    invoke-static {v0, v1}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lhk/y;->a(Landroid/content/Context;)I

    move-result v2

    invoke-static {v1}, Lhk/y;->f(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v1, v2

    add-int/2addr v1, v0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lk9/c;->M(Landroid/content/Context;)F

    move-result v2

    invoke-static {v0, v2}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lhi/a;->J(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->getKeyboardHeight()I

    move-result p0

    sub-int/2addr v2, p0

    int-to-float p0, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr p0, v1

    if-le p0, v2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isScreenOffAction(Ljava/lang/String;)Z
    .locals 0

    const-string p0, "android.intent.action.DREAMING_STARTED"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private isScreenOnAction(Ljava/lang/String;)Z
    .locals 0

    const-string p0, "android.intent.action.DREAMING_STOPPED"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "android.intent.action.SCREEN_ON"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private onNoteResumeComponent(Landroid/os/Message;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/content/ComponentName;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->onNoteComponent(Landroid/content/ComponentName;)V

    return-void
.end method

.method private onUserSetupChanged(Landroid/os/Message;)V
    .locals 3

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPanelManager:Lwk/i;

    iget-object v1, v0, Lwk/i;->f:Lwk/e;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lwk/e;->c:Z

    invoke-virtual {v0}, Lwk/i;->z()V

    iget-object v0, v0, Lwk/i;->e:Lwk/h;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lwk/h;->onDataSetChanged()V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mDeviceStateManager:Lwk/e;

    iget-object v1, v0, Lwk/e;->f:Ld1/a;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lwk/e;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, v0, Lwk/e;->f:Ld1/a;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v1, 0x0

    iput-object v1, v0, Lwk/e;->f:Ld1/a;

    :cond_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUserComplete(Z)V

    return-void
.end method

.method private panelConfigChanged(Landroid/os/Message;)V
    .locals 4

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPanelManager:Lwk/i;

    if-eqz p0, :cond_2

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/content/res/Configuration;

    iget-object v0, p0, Lwk/i;->c:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lwk/i;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcl/d;

    invoke-virtual {v2}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lwk/i;->h:Lwk/o;

    invoke-virtual {v3, v2, p1}, Lwk/o;->a(Lcl/d;Landroid/content/res/Configuration;)V

    goto :goto_0

    :cond_1
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_2
    :goto_1
    return-void
.end method

.method private remakePanel()V
    .locals 6

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPanelManager:Lwk/i;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->isSecurityPanelEnabled()Z

    move-result v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPanelManager:Lwk/i;

    iget-object v1, p0, Lwk/i;->d:Ldl/c;

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget v1, v1, Ldl/c;->i:I

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lwk/i;->c:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcl/d;

    const/4 v5, 0x1

    iput-boolean v5, v4, Lcl/d;->m:Z

    invoke-virtual {v4}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lwk/i;->i:Lwk/q;

    invoke-virtual {p0, v1, v0, v2}, Lwk/q;->a(IZLjava/util/ArrayList;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private setImFullScreenParam()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-static {v1, v2, p0}, Lhi/a;->A(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;Landroid/view/Window;)V

    iget p0, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    const v1, -0x20001

    and-int/2addr p0, v1

    iput p0, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method private updateSipStatus(I)V
    .locals 1

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mIsSipVisible:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mIsSipVisible:I

    const/4 v0, 0x1

    if-nez p1, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleBySip(Z)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result p1

    if-ne p1, v0, :cond_2

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->setImFullScreenParam()V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->isNeedToHideTrayBySip()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleBySip(Z)V

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public dispatchMessage(Landroid/os/Message;)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isMainUiInit()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    invoke-super {p0, p1}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    goto :goto_0

    :pswitch_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->resetAnimation()V

    goto :goto_0

    :pswitch_2
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setCollapseWindow()V

    goto :goto_0

    :pswitch_3
    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->updateSipStatus(I)V

    goto :goto_0

    :pswitch_4
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->onNoteResumeComponent(Landroid/os/Message;)V

    goto :goto_0

    :pswitch_5
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->initView(Landroid/os/Message;)V

    goto :goto_0

    :pswitch_6
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->panelConfigChanged(Landroid/os/Message;)V

    goto :goto_0

    :pswitch_7
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->remakePanel()V

    goto :goto_0

    :pswitch_8
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->expandTray()V

    goto :goto_0

    :pswitch_9
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->collapseTray()Z

    goto :goto_0

    :pswitch_a
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->setScreenState(Z)V

    goto :goto_0

    :pswitch_b
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->setScreenState(Z)V

    goto :goto_0

    :pswitch_c
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->onUserSetupChanged(Landroid/os/Message;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_c
        :pswitch_0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public initSipValues()V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mIsSipVisible:I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleBySip(Z)V

    return-void
.end method

.method public sendCollapseTray(I)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x5

    if-ne v0, v1, :cond_0

    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    int-to-long v0, p1

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "Edge.CocktailBarUiHandler"

    const-string v0, "collapseTray.But now State Trigger. Retry after 200 ms "

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    const-wide/16 v0, 0xc8

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    const/16 p1, 0xe

    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public sendInitView()V
    .locals 2

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    sget-boolean v1, Lxj/a;->i:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x1

    iput v1, v0, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    return-void
.end method

.method public sendOnNoteResumeComponent(Landroid/content/ComponentName;)V
    .locals 2

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public sendPanelConfigChanged(Landroid/content/res/Configuration;I)V
    .locals 2

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    int-to-long v0, p2

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public sendRemakePanel()V
    .locals 2

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public sendScreenStateChanged(Ljava/lang/String;)V
    .locals 2

    const-string v0, "sendScreenStateChanged "

    const-string v1, "Edge.CocktailBarUiHandler"

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->isScreenOffAction(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPrevScreeAction:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->isScreenOffAction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPrevScreeAction:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPrevScreeAction:Ljava/lang/String;

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->isScreenOnAction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPrevScreeAction:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->isScreenOnAction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPrevScreeAction:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->mPrevScreeAction:Ljava/lang/String;

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_3
    :goto_0
    return-void
.end method

.method public sendSetCollapseWindow(I)V
    .locals 3

    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    int-to-long v1, p1

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public sendSipStatusChanged(Ljava/lang/String;Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onReceive: action = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " sipVisibility = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Edge.CocktailBarUiHandler"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0xc

    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    iput p2, p1, Landroid/os/Message;->arg1:I

    const-wide/16 v0, 0x12c

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public sendUserSetupChanged(Z)V
    .locals 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
