.class public final Lcom/honeyspace/core/background/CapturedBlurView;
.super Landroid/view/View;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Li8/o;

.field public i:Lcom/honeyspace/sdk/BackgroundUtils;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "CapturedBlurView"

    iput-object p1, p0, Lcom/honeyspace/core/background/CapturedBlurView;->e:Ljava/lang/String;

    return-void
.end method

.method public static final a(Lcom/honeyspace/core/background/CapturedBlurView;)V
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "updateBlur()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/core/background/CapturedBlurView;->getCapturedBlurViewModel()Li8/o;

    move-result-object v0

    invoke-virtual {v0}, Li8/o;->g()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Landroid/view/View;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/core/background/CapturedBlurView;->getCapturedBlurViewModel()Li8/o;

    move-result-object v0

    invoke-virtual {v0}, Li8/o;->b()Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/SemBlurInfo$Builder;->build()Landroid/view/SemBlurInfo;

    move-result-object v1

    :cond_1
    invoke-virtual {p0, v1}, Landroid/view/View;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method


# virtual methods
.method public final getBackgroundUtils()Lcom/honeyspace/sdk/BackgroundUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/background/CapturedBlurView;->i:Lcom/honeyspace/sdk/BackgroundUtils;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "backgroundUtils"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getCapturedBlurViewModel()Li8/o;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/background/CapturedBlurView;->h:Li8/o;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "capturedBlurViewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/background/CapturedBlurView;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onAttachedToWindow()V
    .locals 6

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Lcom/honeyspace/core/background/CapturedBlurView;->getCapturedBlurViewModel()Li8/o;

    move-result-object v0

    iget v1, v0, Li8/o;->F:I

    const/4 v2, 0x1

    if-nez v1, :cond_0

    const-string v1, "registerObserver"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Li8/o;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "wallpaper_finish_drawing"

    invoke-static {v4}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    iget-object v5, v0, Li8/o;->H:Li8/n;

    invoke-virtual {v3, v4, v2, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    const-string v3, "registerWallpaperChangedReceiver"

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.WALLPAPER_CHANGED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Li8/o;->I:Lf/h0;

    const/4 v5, 0x2

    invoke-virtual {v1, v4, v3, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_0
    iget v1, v0, Li8/o;->F:I

    add-int/2addr v1, v2

    iput v1, v0, Li8/o;->F:I

    invoke-virtual {p0}, Lcom/honeyspace/core/background/CapturedBlurView;->getCapturedBlurViewModel()Li8/o;

    move-result-object v0

    iget-object v0, v0, Li8/o;->m:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Li8/k;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Li8/k;-><init>(Lcom/honeyspace/core/background/CapturedBlurView;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Lcom/honeyspace/core/background/CapturedBlurView;->getCapturedBlurViewModel()Li8/o;

    move-result-object p0

    iget-boolean p1, p0, Li8/o;->y:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Li8/o;->c()I

    move-result p1

    iget v0, p0, Li8/o;->w:I

    sub-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/16 v0, 0xb4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Li8/o;->c()I

    move-result p1

    iput p1, p0, Li8/o;->w:I

    :cond_0
    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 3

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    invoke-virtual {p0}, Lcom/honeyspace/core/background/CapturedBlurView;->getCapturedBlurViewModel()Li8/o;

    move-result-object p0

    iget v0, p0, Li8/o;->F:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v0, "unregisterObserver"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Li8/o;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Li8/o;->H:Li8/n;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const-string v1, "unRegisterWallpaperChangedReceiver"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Li8/o;->I:Lf/h0;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    iget v0, p0, Li8/o;->F:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Li8/o;->F:I

    return-void
.end method

.method public final setBackgroundUtils(Lcom/honeyspace/sdk/BackgroundUtils;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/core/background/CapturedBlurView;->i:Lcom/honeyspace/sdk/BackgroundUtils;

    return-void
.end method

.method public final setCapturedBlurViewModel(Li8/o;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/core/background/CapturedBlurView;->h:Li8/o;

    return-void
.end method
