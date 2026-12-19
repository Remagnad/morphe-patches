.class public Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final ALPHA_START_VALUE:F = 0.5f

.field public static final TAG:Ljava/lang/String; = "Edge.CocktailBlurManager"

.field private static sInstance:Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

.field private mFullBlurView:Landroid/view/View;

.field private mFullDimView:Landroid/view/View;

.field private final mReduceTransparencyContentObserver:Landroid/database/ContentObserver;

.field private mWindow:Landroid/view/Window;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager$1;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager$1;-><init>(Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mReduceTransparencyContentObserver:Landroid/database/ContentObserver;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mContext:Landroid/content/Context;

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->initController(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->registerReduceTransparencyObserver()V

    return-void
.end method

.method public static bridge synthetic a(Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static bridge synthetic b(Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->initController(Landroid/content/Context;)V

    return-void
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;
    .locals 2

    const-class v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->sInstance:Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    if-nez v1, :cond_0

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    invoke-direct {v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->sInstance:Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    :cond_0
    sget-object p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->sInstance:Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private initController(Landroid/content/Context;)V
    .locals 3

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "accessibility_reduce_transparency"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    move v2, v1

    :cond_0
    if-eqz v2, :cond_1

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;

    invoke-direct {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    goto :goto_0

    :cond_1
    sget-boolean v0, Lxj/a;->g:Z

    if-eqz v0, :cond_2

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController;

    invoke-direct {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    goto :goto_0

    :cond_2
    sget-boolean v0, Lxj/a;->t:Z

    if-eqz v0, :cond_3

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;

    invoke-direct {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    goto :goto_0

    :cond_3
    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;

    invoke-direct {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/DimBlurController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    :goto_0
    return-void
.end method

.method private registerReduceTransparencyObserver()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "accessibility_reduce_transparency"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mReduceTransparencyContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private static declared-synchronized setInstance(Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;)V
    .locals 1

    const-class v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->sInstance:Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private unregisterReduceTransparencyObserver()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mReduceTransparencyContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method


# virtual methods
.method public getFullBlurAlpha()F
    .locals 1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->isNullFullBlurDimView()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullBlurView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p0

    return p0
.end method

.method public initPartialBlurView(Lcl/d;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->initPartialBlurView(Lcl/d;)V

    return-void
.end method

.method public isNullFullBlurDimView()Z
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullBlurView:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullDimView:Landroid/view/View;

    if-nez p0, :cond_0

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

.method public isVisibleFullBlurBg()Z
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->isNullFullBlurDimView()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullBlurView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public onConfigurationChanged()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->onConfigurationChanged()V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->unregisterReduceTransparencyObserver()V

    const/4 p0, 0x0

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setInstance(Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;)V

    return-void
.end method

.method public onNightModeChanged()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->onNightModeChanged()V

    return-void
.end method

.method public removeFullBlurBg()V
    .locals 1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->isNullFullBlurDimView()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullBlurView:Landroid/view/View;

    invoke-virtual {v0, p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->removeFullBlurBg(Landroid/view/View;)V

    return-void
.end method

.method public setFullBlurAlpha(F)V
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->isNullFullBlurDimView()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullBlurView:Landroid/view/View;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullDimView:Landroid/view/View;

    invoke-virtual {v0, v1, p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->setFullBlurAlpha(Landroid/view/View;Landroid/view/View;F)V

    return-void
.end method

.method public setFullBlurBg()V
    .locals 1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->isNullFullBlurDimView()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullBlurView:Landroid/view/View;

    invoke-virtual {v0, p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->setFullBlurBg(Landroid/view/View;)V

    return-void
.end method

.method public setFullBlurDimView(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullBlurView:Landroid/view/View;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullDimView:Landroid/view/View;

    return-void
.end method

.method public setPartialBlurAlpha(Lcl/d;F)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    invoke-virtual {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->setPartialBlurAlpha(Lcl/d;F)V

    return-void
.end method

.method public setPartialBlurBg(Lcl/d;Z)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    invoke-virtual {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->setPartialBlurBg(Lcl/d;Z)V

    return-void
.end method

.method public setWindow(Landroid/view/Window;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mWindow:Landroid/view/Window;

    return-void
.end method

.method public updateBlurAlpha(F)V
    .locals 2

    sget-boolean v0, Lhk/j;->d:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    sub-float/2addr p1, v0

    div-float/2addr p1, v0

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    invoke-virtual {v0}, Lwk/i;->k()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setFullBlurAlpha(F)V

    goto :goto_1

    :cond_2
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object p0

    iget-object p0, p0, Lwk/i;->d:Ldl/c;

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Ldl/c;->b()Lcl/d;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setPartialBlurAlpha(Lcl/d;F)V

    :cond_4
    :goto_1
    return-void
.end method

.method public updateBlurBackground(Z)V
    .locals 3

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->isNullFullBlurDimView()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullBlurView:Landroid/view/View;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullDimView:Landroid/view/View;

    invoke-virtual {v0, v1, v2, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->updateBlurBackground(Landroid/view/View;Landroid/view/View;Z)V

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object p1

    invoke-virtual {p1}, Lwk/i;->k()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setFullBlurBg()V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mWindow:Landroid/view/Window;

    invoke-static {p1, p0, v0}, Lhi/a;->h1(Landroid/content/Context;Landroid/view/Window;Z)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object p1

    invoke-virtual {p1, v0}, Lwk/i;->w(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mWindow:Landroid/view/Window;

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Lhi/a;->h1(Landroid/content/Context;Landroid/view/Window;Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public updateFullBlurBackground()V
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->isNullFullBlurDimView()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mController:Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullBlurView:Landroid/view/View;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mFullDimView:Landroid/view/View;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->updateBlurBackground(Landroid/view/View;Landroid/view/View;Z)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->setFullBlurBg()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->mWindow:Landroid/view/Window;

    invoke-static {v0, p0, v3}, Lhi/a;->h1(Landroid/content/Context;Landroid/view/Window;Z)V

    return-void
.end method
