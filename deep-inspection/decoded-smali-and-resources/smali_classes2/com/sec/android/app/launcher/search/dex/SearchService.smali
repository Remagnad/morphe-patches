.class public final Lcom/sec/android/app/launcher/search/dex/SearchService;
.super Lpl/a;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Landroidx/lifecycle/LifecycleOwner;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# static fields
.field public static final synthetic u:I


# instance fields
.field public backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySpaceManagerContainer:Lh8/y2;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final k:Ljava/lang/String;

.field public final l:Landroidx/lifecycle/ServiceLifecycleDispatcher;

.field public m:Lcom/honeyspace/sdk/Honey;

.field public n:Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;

.field public o:Ly3/c;

.field public p:Landroid/view/WindowManager;

.field public final q:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final r:Lcl/j;

.field public final s:Ltl/d;

.field public searchHoneyPotManager:Le9/d;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final t:Ltl/b;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lpl/a;-><init>(I)V

    const-string v0, "SearchService"

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->k:Ljava/lang/String;

    new-instance v0, Landroidx/lifecycle/ServiceLifecycleDispatcher;

    invoke-direct {v0, p0}, Landroidx/lifecycle/ServiceLifecycleDispatcher;-><init>(Landroidx/lifecycle/LifecycleOwner;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->l:Landroidx/lifecycle/ServiceLifecycleDispatcher;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->q:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Lcl/j;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Lcl/j;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->r:Lcl/j;

    new-instance v0, Ltl/d;

    invoke-direct {v0, p0}, Ltl/d;-><init>(Lcom/sec/android/app/launcher/search/dex/SearchService;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->s:Ltl/d;

    new-instance v0, Ltl/b;

    invoke-direct {v0, p0}, Ltl/b;-><init>(Lcom/sec/android/app/launcher/search/dex/SearchService;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->t:Ltl/b;

    return-void
.end method

.method public static c(Lcom/sec/android/app/launcher/search/dex/SearchService;Lcom/samsung/android/desktopmode/SemDesktopModeState;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->k:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDesktopModeStateChanged "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_1

    iget p1, p1, Lcom/samsung/android/desktopmode/SemDesktopModeState;->enabled:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/sec/android/app/launcher/search/dex/SearchService;->stopUiSupportService()V

    :cond_1
    return-void
.end method

.method public static final d(Lcom/sec/android/app/launcher/search/dex/SearchService;Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;
    .locals 7

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07018d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070189

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07018b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07018a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    new-instance v4, Ltl/a;

    invoke-direct {v4, p1}, Ltl/a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4}, Ltl/a;->a()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    mul-int/lit8 v5, v3, 0x2

    sub-int v5, p1, v5

    if-le v1, v5, :cond_0

    move v1, v5

    :cond_0
    invoke-super {p0}, Lcom/samsung/android/app/SemUiSupportService;->createLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    const-string v5, "super.createLayoutParams()"

    invoke-static {p0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput v1, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_1

    goto :goto_0

    :cond_1
    sub-int/2addr v4, v0

    sub-int v2, v4, v2

    :goto_0
    iput v2, p0, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int/2addr p1, v1

    sub-int/2addr p1, v3

    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->y:I

    const/16 p1, 0x7f6

    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->type:I

    const p1, 0x800035

    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget p1, p0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 p1, p1, 0x20

    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->flags:I

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Finder/SearchService"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    return-object p0
.end method


# virtual methods
.method public final createLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    invoke-super {p0}, Lcom/samsung/android/app/SemUiSupportService;->createLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    const-string v0, "super.createLayoutParams()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v0, 0x0

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    return-object p0
.end method

.method public final getLifecycle()Landroidx/lifecycle/Lifecycle;
    .locals 1

    iget-object p0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->l:Landroidx/lifecycle/ServiceLifecycleDispatcher;

    invoke-virtual {p0}, Landroidx/lifecycle/ServiceLifecycleDispatcher;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p0

    const-string v0, "serviceLifecycleDispatcher.lifecycle"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->k:Ljava/lang/String;

    return-object p0
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->l:Landroidx/lifecycle/ServiceLifecycleDispatcher;

    invoke-virtual {v0}, Landroidx/lifecycle/ServiceLifecycleDispatcher;->onServicePreSuperOnBind()V

    invoke-super {p0, p1}, Lcom/samsung/android/app/SemUiSupportService;->onBind(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/app/Service;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    const-string v0, "onConfigurationChanged"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->m:Lcom/honeyspace/sdk/Honey;

    check-cast p0, Lr9/n;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Lr9/n;->configurationChanged(Landroid/content/res/Configuration;IZ)V

    :cond_0
    return-void
.end method

.method public final onCreate()V
    .locals 5

    const-string v0, "onCreate"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->l:Landroidx/lifecycle/ServiceLifecycleDispatcher;

    invoke-virtual {v0}, Landroidx/lifecycle/ServiceLifecycleDispatcher;->onServicePreSuperOnCreate()V

    invoke-super {p0}, Lpl/a;->onCreate()V

    invoke-static {p0}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->isEmergencyMode(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "this.contentResolver"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "minimal_battery_use"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "e : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move v0, v1

    :goto_0
    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_1

    :cond_0
    move v0, v1

    :goto_1
    if-eqz v0, :cond_1

    goto :goto_2

    :cond_1
    new-instance v0, Ly3/c;

    invoke-direct {v0, p0}, Ly3/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->o:Ly3/c;

    iget-object v3, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->t:Ltl/b;

    invoke-virtual {v0, v3}, Ly3/c;->e(Ltl/b;)V

    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->honeySpaceManagerContainer:Lh8/y2;

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    invoke-static {v0, v1, v2, v3}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySpaceManager$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object v0

    new-instance v1, Lkotlin/jvm/internal/z;

    invoke-direct {v1}, Lkotlin/jvm/internal/z;-><init>()V

    iput-object p0, v1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance v4, Ltl/c;

    invoke-direct {v4, p0, v1, v0, v3}, Ltl/c;-><init>(Lcom/sec/android/app/launcher/search/dex/SearchService;Lkotlin/jvm/internal/z;Lcom/honeyspace/sdk/HoneySpaceManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v4, v2, v3}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_2
    const-string p0, "honeySpaceManagerContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_3
    :goto_2
    invoke-virtual {p0}, Lcom/sec/android/app/launcher/search/dex/SearchService;->stopUiSupportService()V

    return-void
.end method

.method public final onDestroy()V
    .locals 4

    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->k:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->m:Lcom/honeyspace/sdk/Honey;

    check-cast v0, Lr9/n;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lr9/n;->preHide()V

    invoke-virtual {v0}, Lr9/n;->hide()V

    :try_start_0
    iget-object v1, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->p:Landroid/view/WindowManager;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onDestroy : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SearchHoneyPot"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    invoke-virtual {v0}, Lr9/n;->onDestroy()V

    :cond_1
    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->o:Ly3/c;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->t:Ltl/b;

    invoke-virtual {v0, v1}, Ly3/c;->g(Ltl/b;)V

    :cond_2
    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->l:Landroidx/lifecycle/ServiceLifecycleDispatcher;

    invoke-virtual {v0}, Landroidx/lifecycle/ServiceLifecycleDispatcher;->onServicePreSuperOnDestroy()V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public final onStart(Landroid/content/Intent;I)V
    .locals 1

    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->l:Landroidx/lifecycle/ServiceLifecycleDispatcher;

    invoke-virtual {v0}, Landroidx/lifecycle/ServiceLifecycleDispatcher;->onServicePreSuperOnStart()V

    invoke-super {p0, p1, p2}, Landroid/app/Service;->onStart(Landroid/content/Intent;I)V

    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->q:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/search/dex/SearchService;->stopUiSupportService()V

    return v1

    :cond_0
    if-eqz p1, :cond_1

    const-string v0, "keyword"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->m:Lcom/honeyspace/sdk/Honey;

    if-eqz v2, :cond_3

    check-cast v2, Lr9/n;

    iget-object v3, v2, Lr9/n;->q:Lr9/q;

    iget-object v3, v3, Lr9/q;->e:Laa/g;

    iget-object v3, v3, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz v3, :cond_2

    iget-object v3, v3, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->i:Lo9/m;

    invoke-virtual {v3, v0}, Lo9/m;->a(Ljava/lang/String;)V

    :cond_2
    iget-object v0, v2, Lr9/n;->i:Ly9/b;

    invoke-virtual {v0, v1}, Ly9/b;->a(Z)V

    :cond_3
    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->k:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onStartCommand. intent - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->l:Landroidx/lifecycle/ServiceLifecycleDispatcher;

    invoke-virtual {v0}, Landroidx/lifecycle/ServiceLifecycleDispatcher;->onServicePreSuperOnStart()V

    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p0

    return p0
.end method

.method public final stopUiSupportService()V
    .locals 2

    iget-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->k:Ljava/lang/String;

    const-string v1, "stopUiSupportService"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0}, Lcom/samsung/android/app/SemUiSupportService;->stopUiSupportService()V

    return-void
.end method
