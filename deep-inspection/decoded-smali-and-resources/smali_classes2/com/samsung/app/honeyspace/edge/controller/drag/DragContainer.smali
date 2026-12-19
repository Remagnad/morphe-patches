.class public Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final CONTENT_URI_APPS:Landroid/net/Uri;

.field private static final CONTENT_URI_TASK:Landroid/net/Uri;

.field private static final METHOD_START_MULTI_WINDOW_GUIDE:Ljava/lang/String; = "startMultiWindowGuideView"

.field private static final TAG:Ljava/lang/String; = "Edge.DragContainer"


# instance fields
.field private mContentUri:Landroid/net/Uri;

.field private mContext:Landroid/content/Context;

.field private final mDragListener:Landroid/view/View$OnDragListener;

.field private final mDragView:Landroid/view/View;

.field private final mPackageToUri:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private mPanelWidth:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "content://com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->CONTENT_URI_APPS:Landroid/net/Uri;

    const-string v0, "content://com.samsung.android.app.taskedge.data.TaskEdgeDataProvider"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->CONTENT_URI_TASK:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mPackageToUri:Ljava/util/HashMap;

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mPanelWidth:I

    new-instance v0, Lhc/s0;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Lhc/s0;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mDragListener:Landroid/view/View$OnDragListener;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mDragView:Landroid/view/View;

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->init()V

    return-void
.end method

.method public static synthetic a(Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->lambda$new$0(Landroid/view/View;Landroid/view/DragEvent;)Z

    move-result p0

    return p0
.end method

.method private init()V
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mDragView:Landroid/view/View;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mDragListener:Landroid/view/View$OnDragListener;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->updateVisibleArea(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mPackageToUri:Ljava/util/HashMap;

    const-string v1, "com.sec.android.app.launcher"

    sget-object v2, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->CONTENT_URI_APPS:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mPackageToUri:Ljava/util/HashMap;

    const-string v0, "com.samsung.android.app.taskedge"

    sget-object v1, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->CONTENT_URI_TASK:Landroid/net/Uri;

    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private isNeedToShowDragView(Lcl/d;)Z
    .locals 1

    invoke-virtual {p1}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getProviderInfo()Lcom/samsung/android/cocktailbar/CocktailProviderInfo;

    move-result-object p1

    iget-object p1, p1, Lcom/samsung/android/cocktailbar/CocktailProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mPackageToUri:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mPackageToUri:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mContentUri:Landroid/net/Uri;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$new$0(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 3

    const-string p1, "startMultiWindowGuideView"

    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result p2

    const/4 v0, 0x1

    const-string v1, "Edge.DragContainer"

    if-eq p2, v0, :cond_2

    const/4 v0, 0x5

    const/4 v2, 0x0

    if-eq p2, v0, :cond_0

    return v2

    :cond_0
    :try_start_0
    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mContext:Landroid/content/Context;

    if-eqz p2, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mContentUri:Landroid/net/Uri;

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mContentUri:Landroid/net/Uri;

    const/4 v0, 0x0

    invoke-virtual {p2, p0, p1, v0, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return v2

    :cond_2
    const-string p0, "ACTION_DRAG_STARTED"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private updatePanelWidth(Lcl/d;)V
    .locals 2

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mPanelWidth:I

    invoke-virtual {p1}, Lcl/d;->getPanelWidth()I

    move-result v1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcl/d;->getPanelWidth()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->updateVisibleArea(I)V

    return-void
.end method


# virtual methods
.method public setVisibility(I)V
    .locals 0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object p1

    invoke-virtual {p1}, Lwk/i;->h()Lcl/d;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->updateVisibility(Lcl/d;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mDragView:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public updateVisibility(Lcl/d;)V
    .locals 2

    const/16 v0, 0x8

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mDragView:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->isNeedToShowDragView(Lcl/d;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->updatePanelWidth(Lcl/d;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mDragView:Landroid/view/View;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mDragView:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public updateVisibleArea(I)V
    .locals 2

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lhk/j;->c(Landroid/content/Context;)I

    move-result p1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mPanelWidth:I

    goto :goto_0

    :cond_0
    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mPanelWidth:I

    :goto_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mDragView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mPanelWidth:I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lhk/j;->g(Landroid/content/Context;)I

    move-result p0

    add-int/2addr p0, v0

    int-to-float p0, p0

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    iget v0, v0, Lhk/f;->c:F

    mul-float/2addr p0, v0

    float-to-int p0, p0

    invoke-static {}, Lk9/a;->Z()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p1, p0, v1, v1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v1, v1, p0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :goto_1
    return-void
.end method
