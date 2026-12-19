.class public Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;
.super Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;
    }
.end annotation


# static fields
.field private static final OVER_DRAG_THRESHOLD_DEGREE:I = 0x32

.field private static final OVER_DRAG_THRESHOLD_X:I = 0x32

.field private static final SYSTEM_DIALOG_CLOSE_REASON_KEY:Ljava/lang/String; = "reason"

.field private static final TAG:Ljava/lang/String; = "Edge.TrayStateFullWindow"

.field private static mSystemDialogReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;


# instance fields
.field private mAllAlertDialog:Landroid/app/AlertDialog;

.field private final mCheckForUpdateManager:Ltk/c;

.field private final mExecutor:Ljava/util/concurrent/ExecutorService;

.field private mFullStateStartTime:J

.field private mIsOverDragStarted:Z

.field private mStartPosition:Landroid/graphics/PointF;

.field private mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Ltk/c;

    invoke-direct {p2, p1}, Ltk/c;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    return-void
.end method

.method private checkAppUpdate()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/f;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/f;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private checkNotMadePanel(Lwk/i;)V
    .locals 4

    invoke-virtual {p1}, Lwk/i;->g()Ldl/c;

    move-result-object p1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->d(Landroid/content/Context;)Lwk/g;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lwk/g;->c(I)Ljava/util/ArrayList;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->printEnabledPanelInfo(Ldl/c;Ljava/util/ArrayList;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1}, Ldl/c;->getCount()I

    move-result v2

    if-ne v1, v2, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "There are not made panels id "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ldl/c;->c()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lyj/b;

    invoke-direct {p0, v2, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->isMadePanel(Lyj/b;Ljava/util/ArrayList;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Lyj/b;->b()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lhi/a;->D(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/CocktailBarManager;

    move-result-object v3

    invoke-virtual {v2}, Lyj/b;->b()I

    move-result v2

    invoke-virtual {v3, v2}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->requestToUpdateCocktail(I)Z

    goto :goto_0

    :cond_2
    const-string p0, "Edge.TrayStateFullWindow"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private checkUpdateAvailable()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$2;

    invoke-direct {v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$2;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V

    invoke-virtual {v0, v1}, Ltk/c;->l(Ltk/b;)V

    return-void
.end method

.method private clearOrientation()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindowParam()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenOrientation:I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestUpdateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method private dismissAllDialog()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mAllAlertDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mAllAlertDialog:Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method private hideUpdateBadge()V
    .locals 3

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/f;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/f;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private isMadePanel(Lyj/b;Ljava/util/ArrayList;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lyj/b;",
            "Ljava/util/ArrayList<",
            "Lcl/d;",
            ">;)Z"
        }
    .end annotation

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcl/d;

    invoke-virtual {p2}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object p2

    invoke-virtual {p2}, Lcom/samsung/android/cocktailbar/Cocktail;->getProvider()Landroid/content/ComponentName;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lyj/b;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic j(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->lambda$checkAppUpdate$0()V

    return-void
.end method

.method public static synthetic k(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->lambda$hideUpdateBadge$2()V

    return-void
.end method

.method public static synthetic l(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->lambda$showUpdateBadge$1()V

    return-void
.end method

.method private synthetic lambda$checkAppUpdate$0()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->f()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ltk/c;->d(Landroid/content/Context;)I

    move-result v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ltm/a;->O(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->showUpdateBadge()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->h()Z

    move-result v0

    const-string v1, "checkAppUpdate : needToCheckAppUpdate = "

    const-string v2, "Edge.TrayStateFullWindow"

    invoke-static {v1, v0, v2}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->checkUpdateAvailable()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->g()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->showUpdateBadge()V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->hideUpdateBadge()V

    :goto_0
    return-void
.end method

.method private lambda$hideUpdateBadge$2()V
    .locals 1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object p0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->h:Landroid/view/ViewGroup;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private lambda$showUpdateBadge$1()V
    .locals 1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object p0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->h:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public static bridge synthetic m(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)Ltk/c;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    return-object p0
.end method

.method public static bridge synthetic n(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->checkAppUpdate()V

    return-void
.end method

.method private printEnabledPanelInfo(Ldl/c;Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldl/c;",
            "Ljava/util/ArrayList<",
            "Lyj/b;",
            ">;)V"
        }
    .end annotation

    new-instance p0, Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Enable Panel count : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ldl/c;->getCount()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " enable Set : "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lyj/b;

    iget p2, p2, Lyj/b;->e:I

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string p1, "Edge.TrayStateFullWindow"

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private processOverDrag(Landroid/view/MotionEvent;)Z
    .locals 8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    const/4 p1, 0x6

    if-eq v0, p1, :cond_2

    goto/16 :goto_1

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mStartPosition:Landroid/graphics/PointF;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mIsOverDragStarted:Z

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mStartPosition:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mStartPosition:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    float-to-double v4, v0

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    const-wide/high16 v5, 0x4049000000000000L    # 50.0

    cmpl-double v3, v3, v5

    if-lez v3, :cond_1

    const/high16 v3, 0x42480000    # 50.0f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1

    iput-boolean v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mIsOverDragStarted:Z

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    new-instance v3, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setStartPosition(Landroid/graphics/PointF;)V

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    if-eqz v0, :cond_6

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mIsOverDragStarted:Z

    if-eqz p0, :cond_6

    invoke-virtual {v0, p1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->onMove(Landroid/view/MotionEvent;Z)Z

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mStartPosition:Landroid/graphics/PointF;

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mIsOverDragStarted:Z

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animExtendWindow()V

    return v2

    :cond_4
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result v0

    if-nez v0, :cond_5

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LeftTouchFilter;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-direct {v0, v3, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/LeftTouchFilter;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    goto :goto_0

    :cond_5
    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/RightTouchFilter;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-direct {v0, v3, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/RightTouchFilter;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    :goto_0
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    invoke-direct {v0, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mPrevBlurBasePosition:Landroid/graphics/PointF;

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-direct {v0, v3, p1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mStartPosition:Landroid/graphics/PointF;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mPrevBlurBasePosition:Landroid/graphics/PointF;

    invoke-virtual {p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setPrevBlurBasePosition(Landroid/graphics/PointF;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    invoke-virtual {p1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setValidEvent(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    invoke-virtual {p1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setIsOverStartThreshold(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mTouchFilter:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    invoke-virtual {p1, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setUseTranslationX(Z)V

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mIsOverDragStarted:Z

    :cond_6
    :goto_1
    return v1
.end method

.method private registerCloseSystemDialogReceiver()V
    .locals 3

    sget-object v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mSystemDialogReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;

    if-nez v0, :cond_0

    const-string v0, "Edge.TrayStateFullWindow"

    const-string v1, "registerCloseSystemDialogReceiver"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;I)V

    sput-object v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mSystemDialogReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mSystemDialogReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method private requestCheckUpdateDepensOnRegion()V
    .locals 2

    const-string v0, "requestCheckUpdateDepensOnModel()"

    const-string v1, "Edge.TrayStateFullWindow"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v0, Lxj/a;->b:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->b()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->showDataTransConfirmDialog()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->b()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "Already got agreement for data cost"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->checkAppUpdate()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/j;->h(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->checkAppUpdate()V

    :cond_2
    :goto_0
    return-void
.end method

.method private setGestureExclusion()V
    .locals 6

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v0

    iget v0, v0, Lhk/x;->a:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v1

    iget v1, v1, Lhk/x;->b:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v2

    iget v2, v2, Lhk/x;->d:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v3

    iget v3, v3, Lhk/x;->c:I

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0704e4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v5}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result v5

    if-nez v5, :cond_0

    add-int/2addr v0, v2

    add-int/2addr v3, v1

    invoke-virtual {p0, v4, v1, v0, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setExclusionRect(IIII)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lhi/a;->J(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v2, v4

    add-int/2addr v3, v1

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setExclusionRect(IIII)V

    :goto_0
    return-void
.end method

.method private showDataTransConfirmDialog()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mAllAlertDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    invoke-virtual {v0}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$1;

    invoke-direct {v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$1;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V

    invoke-static {v0, v1}, Lk9/c;->z(Landroid/content/Context;Lhk/o;)Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mAllAlertDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mAllAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {}, Lzn/a;->D()Lfk/a;

    move-result-object v1

    iget v1, v1, Lfk/a;->e:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mAllAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mAllAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method

.method private showUpdateBadge()V
    .locals 3

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/f;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/f;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private unregisterCloseSystemDialogReceiver()V
    .locals 2

    sget-object v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mSystemDialogReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "Edge.TrayStateFullWindow"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 p0, 0x0

    sput-object p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mSystemDialogReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$CloseSystemDialogReceiver;

    :cond_0
    return-void
.end method

.method private updateExitViewVisibility()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelDescriptionContainer()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->a()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getOutTouchView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getDragContainer()Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/j;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lhk/j;->p(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method private updateViewVisibility()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getOutTouchView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->d()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelDescriptionContainer()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setMarginSettingView()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->d()V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerContainer()Lel/b;

    move-result-object v0

    const v3, 0x7f0a0626

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->updateDescription()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getDragContainer()Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public animCollapseWindow(I)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindowParam()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x8

    const v2, -0x20001

    and-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestUpdateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    invoke-super {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animCollapseWindow(I)V

    return-void
.end method

.method public dispatchTouch(Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->isOnTransit()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "Edge.TrayStateFullWindow"

    if-eqz v0, :cond_0

    const-string p0, "touch not works while transit"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    iget-object v0, v0, Lwk/i;->d:Ldl/c;

    invoke-virtual {v0}, Ldl/c;->getCount()I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->processOverDrag(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->detectGesture(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p0

    and-int/lit16 p0, p0, 0xff

    if-eq p0, v3, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x6

    if-eq p0, v0, :cond_3

    goto :goto_0

    :cond_2
    return v3

    :cond_3
    const/4 p0, 0x3

    invoke-virtual {p1, p0}, Landroid/view/MotionEvent;->setAction(I)V

    const-string p0, "Gesture Detect & Set ACTION_CANCEL"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_4
    :goto_0
    return v1
.end method

.method public getUiState()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public onCloseTray()Z
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lhk/j;->b:Z

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->clearOrientation()V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animCollapseWindow()V

    return v0
.end method

.method public onEnterState()V
    .locals 3

    const/4 v0, 0x0

    sput-boolean v0, Lhk/j;->b:Z

    sput-boolean v0, Lhk/j;->c:Z

    invoke-static {}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->initUserActionFlag()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mFullStateStartTime:J

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->onUpdateVisible()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setCocktailBarWindowType(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-static {v0}, Lhi/a;->E0(Landroid/view/inputmethod/InputMethodManager;)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->registerCloseSystemDialogReceiver()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->notifyPanelVisibilityChanged(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lhk/j;->h(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lwk/n;->c:Lwk/n;

    if-nez v1, :cond_0

    new-instance v1, Lwk/n;

    invoke-direct {v1}, Lwk/n;-><init>()V

    sput-object v1, Lwk/n;->c:Lwk/n;

    :cond_0
    sget-object v1, Lwk/n;->c:Lwk/n;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lwk/n;->d(Landroid/content/Context;)V

    :cond_1
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->requestCheckUpdateDepensOnRegion()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lhk/j;->h(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v2, Lk9/a;->m:Lzj/a;

    if-nez v2, :cond_2

    const-string v2, "requestStartListeningIfNeeds"

    invoke-static {v2}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-interface {v2}, Lzj/a;->requestStartListeningIfNeeds()V

    goto :goto_0

    :cond_3
    invoke-direct {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->checkNotMadePanel(Lwk/i;)V

    :goto_0
    invoke-virtual {v1}, Lwk/i;->a()V

    invoke-virtual {v1}, Lwk/i;->b()V

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v2, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setForegroundServiceStart(Z)V

    iget-object v1, v1, Lwk/i;->d:Ldl/c;

    invoke-virtual {v1}, Ldl/c;->getCount()I

    move-result v1

    if-le v1, v0, :cond_4

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->setGestureExclusion()V

    :cond_4
    return-void
.end method

.method public onExitState()V
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mFullStateStartTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    const-string v1, "EG_0004"

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->sendEventLogWithoutSI(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->isRevolved()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->isPanelClicked()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->sendEventLogWithoutSI(Landroid/content/Context;Ljava/lang/String;)V

    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->updateExitViewVisibility()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->unregisterCloseSystemDialogReceiver()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object v0

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->e:Lf/l;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object v0

    const/4 v1, -0x1

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->i:I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v0

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->i:Lf/l;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->cancelGestureDetecting()V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->notifyPanelVisibilityChanged(I)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->dismissAllDialog()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v0

    invoke-virtual {v0, v1}, Lwk/j;->g(Z)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    iget-object v0, v0, Lwk/i;->d:Ldl/c;

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    iget v2, v0, Ldl/c;->i:I

    invoke-virtual {v0, v2}, Ldl/c;->m(I)V

    :goto_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    invoke-virtual {v0, v1}, Lwk/i;->u(Z)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->a()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->mCheckForUpdateManager:Ltk/c;

    invoke-virtual {p0}, Ltk/c;->m()V

    return-void
.end method

.method public onUpdateVisible()V
    .locals 5

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->putInputRect(Landroid/graphics/Rect;I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindowParam()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lhi/a;->A(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;Landroid/view/Window;)V

    invoke-interface {v0, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestUpdateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->updateViewVisibility()V

    invoke-virtual {p0, v2, v2, v2, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setExclusionRect(IIII)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->updateBlurAlpha(F)V

    return-void
.end method
