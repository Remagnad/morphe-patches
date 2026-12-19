.class public final Lxb/c0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lxb/m0;


# direct methods
.method public constructor <init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxb/c0;->e:Lxb/m0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lxb/c0;

    iget-object p0, p0, Lxb/c0;->e:Lxb/m0;

    invoke-direct {p1, p0, p2}, Lxb/c0;-><init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxb/c0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxb/c0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxb/c0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lxb/c0;->e:Lxb/m0;

    iget-object p1, p0, Lxb/m0;->B:Lvb/a;

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-eqz p1, :cond_3

    :try_start_0
    iget-boolean v1, p1, Lc6/b;->q:Z

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    iget v1, p1, Lc6/b;->p:I

    and-int/lit8 v1, v1, -0x3

    iput v1, p1, Lc6/b;->p:I

    iget-object v2, p1, Lc6/b;->o:Lb6/c;

    if-eqz v2, :cond_2

    iget-object v3, p1, Lc6/b;->t:Landroid/view/WindowManager$LayoutParams;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_2

    :try_start_1
    sget v3, Lc6/b;->v:I

    const/4 v4, 0x4

    if-ge v3, v4, :cond_1

    check-cast v2, Lb6/a;

    invoke-virtual {v2}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v1

    const/4 v3, 0x7

    invoke-virtual {v2, v1, v3}, Lb6/a;->Z(Landroid/os/Parcel;I)V

    goto :goto_0

    :cond_1
    check-cast v2, Lb6/a;

    invoke-virtual {v2, v1}, Lb6/a;->a0(I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :cond_2
    :goto_0
    :try_start_2
    const-string v1, "stateChanged "

    iget v2, p1, Lc6/b;->p:I

    iget-object v3, p1, Lc6/b;->j:Lq0/c;

    invoke-virtual {v3, v2, v1}, Lq0/c;->b(ILjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_1
    move-object v1, v0

    goto :goto_2

    :catchall_0
    move-exception v1

    invoke-static {v1}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object v1

    :goto_2
    invoke-static {v1}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error while onPause : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    invoke-virtual {p0}, Lxb/m0;->f()Lcom/honeyspace/ui/common/SPayHandler;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/honeyspace/ui/common/SPayHandler;->setPaused(Z)V

    invoke-virtual {p0}, Lxb/m0;->f()Lcom/honeyspace/ui/common/SPayHandler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    instance-of v2, p1, Landroid/app/Activity;

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    check-cast p1, Landroid/app/Activity;

    goto :goto_3

    :cond_4
    move-object p1, v3

    :goto_3
    if-eqz p1, :cond_5

    sget-object v2, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->Companion:Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;->dismiss(Landroid/app/Activity;)V

    :cond_5
    sget-object p1, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->Companion:Lcom/honeyspace/ui/common/dialog/DeletePageDialog$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/dialog/DeletePageDialog$Companion;->isDialogActive()Z

    move-result v2

    if-nez v2, :cond_7

    sget-object v2, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;->Companion:Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog$Companion;->isDialogActive()Z

    move-result v2

    if-nez v2, :cond_7

    sget-object v2, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->Companion:Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog$Companion;->isDialogActive()Z

    move-result v2

    if-nez v2, :cond_7

    sget-object v2, Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog;->Companion:Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog$Companion;->isDialogActive()Z

    move-result v2

    if-nez v2, :cond_7

    sget-object v2, Lcom/honeyspace/ui/common/folderlock/LockConfirmDialog;->Companion:Lcom/honeyspace/ui/common/folderlock/LockConfirmDialog$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/folderlock/LockConfirmDialog$Companion;->isDialogActive()Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :cond_7
    :goto_4
    if-eqz v1, :cond_9

    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lxb/m0;->i:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-interface {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->close()V

    :cond_8
    sget-object v1, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;->Companion:Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog$Companion;->closeDialog()Ljava/lang/Void;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/dialog/DeletePageDialog$Companion;->closeDialog()Lmm/n;

    sget-object p1, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->Companion:Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog$Companion;->closeDialog()Lmm/n;

    sget-object p1, Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog;->Companion:Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog$Companion;->closeDialog()Ljava/lang/Void;

    sget-object p1, Lcom/honeyspace/ui/common/folderlock/LockConfirmDialog;->Companion:Lcom/honeyspace/ui/common/folderlock/LockConfirmDialog$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/folderlock/LockConfirmDialog$Companion;->closeDialog()Ljava/lang/Void;

    :cond_9
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isMoveMode()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lxb/b0;

    invoke-direct {v7, p0, v3}, Lxb/b0;-><init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_a
    iget-object p0, p0, Lxb/m0;->x:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    if-eqz p0, :cond_c

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->locatedAppBouncing:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getLocatedAppBouncing()Lcom/honeyspace/ui/common/LocatedAppBouncing;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/LocatedAppBouncing;->resetLocatedApp()V

    :cond_b
    return-object v0

    :cond_c
    const-string p0, "homeView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method
