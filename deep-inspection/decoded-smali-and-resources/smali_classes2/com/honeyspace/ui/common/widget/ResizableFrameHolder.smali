.class public final Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/widget/ResizableFrameHolder$Companion;
    }
.end annotation


# static fields
.field private static final ACTION_EDGE_HANDLE_STATE:Ljava/lang/String; = "com.sec.android.launcher.action.EDGE_HANDLE_STATE"

.field private static final COCKTAIL_BAR_SERVICE_SETTING:Ljava/lang/String; = "com.samsung.app.cocktailbarservice.settings.SETTINGSMAIN"

.field public static final Companion:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder$Companion;

.field private static final EDGE_HANDLER_EXIST:I = 0x1

.field private static final EDGE_HANDLER_NOT_CHECKED:I = -0x1

.field private static final EDGE_HANDLER_NOT_EXIST:I = 0x0

.field private static final MULTI_WINDOW_TRAY:Ljava/lang/String; = "multi_window_tray"

.field private static final PERMISSION_APPDOCK_HANDLE_STATE:Ljava/lang/String; = "com.samsung.systemui.permission.EDGE_HANDLER_STATE"

.field private static final PERMISSION_EDGE_HANDLE_STATE:Ljava/lang/String; = "com.samsung.android.app.cocktailbarservice.permission.EDGE_HANDLER_STATE"


# instance fields
.field private appDockHandler:I

.field private cellLayout:Lcom/honeyspace/ui/common/CellLayout;

.field private commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field private final context:Landroid/content/Context;

.field private edgeHandler:I

.field public quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private widgetResizableFrame:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;

.field public widgetSizeUtil:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->Companion:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Lcom/honeyspace/common/di/qualifier/HomeAppContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    const-string p1, "ResizableFrameHolder"

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->tag:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->edgeHandler:I

    iput p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->appDockHandler:I

    return-void
.end method

.method public static final synthetic access$showEdgeHandleState(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->showEdgeHandleState()V

    return-void
.end method

.method public static synthetic clearResizeFrameIfExists$default(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const-string p1, "4"

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->clearResizeFrameIfExists(Ljava/lang/String;)V

    return-void
.end method

.method private final isExistAppDock()Z
    .locals 4

    iget v0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->appDockHandler:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "multi_window_tray"

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->appDockHandler:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "appDockHandler exist : "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    iget p0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->appDockHandler:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    move v2, v0

    :cond_1
    return v2
.end method

.method private final isExistEdgeHandler()Z
    .locals 5

    iget v0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->edgeHandler:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Landroid/content/Intent;

    const-string v4, "com.samsung.app.cocktailbarservice.settings.SETTINGSMAIN"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v4, 0x10000

    invoke-virtual {v0, v1, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput v0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->edgeHandler:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "edgeHandler exist : "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const-string v0, "PackageManager is null in checkEdgeDevice()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    :goto_1
    iget p0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->edgeHandler:I

    if-ne p0, v3, :cond_3

    move v2, v3

    :cond_3
    return v2
.end method

.method private final isKnoxMode()Z
    .locals 0

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/knox/SemPersonaManager;->isKnoxId(I)Z

    move-result p0

    return p0
.end method

.method private final sendBroadcastEdgeHandler(Ljava/lang/String;Z)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.sec.android.launcher.action.EDGE_HANDLE_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "isShow"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->context:Landroid/content/Context;

    invoke-virtual {v1, v0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "sendBroadcastEdgeHandler isShow : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final showEdgeHandleState()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->updateEdgeHandleState(Z)V

    return-void
.end method

.method private final updateEdgeHandleState(Z)V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->isKnoxMode()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->isExistEdgeHandler()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string v0, "com.samsung.android.app.cocktailbarservice.permission.EDGE_HANDLER_STATE"

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->sendBroadcastEdgeHandler(Ljava/lang/String;Z)V

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->isKnoxMode()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->isExistAppDock()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const-string v0, "com.samsung.systemui.permission.EDGE_HANDLER_STATE"

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->sendBroadcastEdgeHandler(Ljava/lang/String;Z)V

    :cond_3
    return-void
.end method


# virtual methods
.method public final clearResizeFrameIfExists(Ljava/lang/String;)V
    .locals 2

    const-string v0, "reason"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->widgetResizableFrame:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;

    if-eqz v0, :cond_0

    const-string v1, "clearResizeFrameIfExists"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dismiss$uicommon_release(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->cellLayout:Lcom/honeyspace/ui/common/CellLayout;

    if-eqz p1, :cond_0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/CellLayout;->removeView(Landroid/view/View;)V

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->widgetResizableFrame:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->cellLayout:Lcom/honeyspace/ui/common/CellLayout;

    return-void
.end method

.method public final getQuickOptionUtil()Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "quickOptionUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getWidgetResizeFrameTouchController()Lcom/honeyspace/ui/common/touch/TouchController;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->widgetResizableFrame:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;

    return-object p0
.end method

.method public final getWidgetSizeUtil()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->widgetSizeUtil:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "widgetSizeUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final isResizable()Z
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->isWidgetResizeShowing()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->widgetResizableFrame:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isResizable$uicommon_release()Z

    move-result p0

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public final isWidgetResizeShowing()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->widgetResizableFrame:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->widgetResizableFrame:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isResizeFrameExist$uicommon_release()Z

    move-result p0

    goto :goto_1

    :cond_1
    move p0, v2

    :goto_1
    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    return v1
.end method

.method public final setQuickOptionUtil(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    return-void
.end method

.method public final setWidgetSizeUtil(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->widgetSizeUtil:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    return-void
.end method

.method public final showResizeFrame(Lcom/honeyspace/ui/common/widget/SpannableView;Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;)V
    .locals 8

    const-string v0, "spannableView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellLayout"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetResizableFrameListener"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->clearResizeFrameIfExists$default(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Ljava/lang/String;ILjava/lang/Object;)V

    invoke-interface {p1}, Lcom/honeyspace/ui/common/widget/SpannableView;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    if-ltz v0, :cond_1

    instance-of v0, p1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "showResizeFrame"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->cellLayout:Lcom/honeyspace/ui/common/CellLayout;

    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v1, "cellLayout.context"

    invoke-static {v2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v4

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v5

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v6

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v7

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;-><init>(Landroid/content/Context;IIIIZ)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->getWidgetSizeUtil()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setWidgetSizeUtil$uicommon_release(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->getQuickOptionUtil()Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setQuickOptionUtil$uicommon_release(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setLocked$uicommon_release(Z)V

    new-instance v1, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder$showResizeFrame$1$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder$showResizeFrame$1$1;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setDismissRequestLambda$uicommon_release(Lum/c;)V

    new-instance v1, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder$showResizeFrame$1$2;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder$showResizeFrame$1$2;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setOnDetachedFromWindowLambda$uicommon_release(Lum/a;)V

    invoke-virtual {v0, p3}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setWidgetResizableFrameListener$uicommon_release(Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;)V

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setTargetSpannableView$uicommon_release(Lcom/honeyspace/ui/common/widget/SpannableView;)V

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->updateEdgeHandleState(Z)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->widgetResizableFrame:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;

    return-void

    :cond_1
    :goto_0
    const-string p1, "showResizeFrame - SpannableView is invalid child of CellLayout"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
