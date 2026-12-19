.class public final Leb/d1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Leb/h1;


# direct methods
.method public constructor <init>(Leb/h1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/d1;->h:Leb/h1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Leb/d1;

    iget-object p0, p0, Leb/d1;->h:Leb/h1;

    invoke-direct {v0, p0, p2}, Leb/d1;-><init>(Leb/h1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Leb/d1;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/content/Intent;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/d1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/d1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/d1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Leb/d1;->e:Ljava/lang/Object;

    check-cast p1, Landroid/content/Intent;

    iget-object p0, p0, Leb/d1;->h:Leb/h1;

    invoke-virtual {p0}, Leb/h1;->F()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-result-object v0

    iget v0, v0, Lhb/i0;->P:I

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    iget-object v4, p0, Leb/o0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-virtual {v0, v3, v4, v2}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyVisibleOverlayApps(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;I)V

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Leb/h1;->F()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lhb/i0;->k0:Z

    if-nez v0, :cond_6

    const-string v0, "com.samsung.applock.status.APPLOCK_STATUS_UNLOCKED_PACKAGE"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "com.samsung.applock.status.APPLOCK_CHECKED_STATUS"

    invoke-virtual {p1, v3}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "lockCheckedStatus ="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", unlockedPackages ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v3, 0x0

    if-eqz p1, :cond_5

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    move p1, v3

    goto :goto_1

    :cond_2
    :goto_0
    move p1, v2

    :goto_1
    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {p0}, Leb/h1;->F()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-result-object p1

    new-instance v4, Ldn/f;

    const-string v5, ","

    invoke-direct {v4, v5}, Ldn/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ldn/f;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    invoke-static {v0, v4}, Lnm/m;->T0(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    iget-object v0, p1, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v0, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcb/n;

    invoke-virtual {v6}, Lcb/n;->c()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    invoke-static {v5, v0}, Lnm/m;->T0(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "verifyFolderUnlockState() childrenPackageSet ="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v4, v0}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result p1

    goto :goto_4

    :cond_5
    :goto_3
    move p1, v3

    :goto_4
    if-eqz p1, :cond_6

    sget-object p1, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {p0}, Leb/h1;->F()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-result-object v0

    iget v0, v0, Lhb/i0;->i:I

    invoke-virtual {p1, v0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyFolderUnlock(I)V

    invoke-virtual {p0}, Leb/h1;->F()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-result-object p1

    iget p1, p1, Lhb/i0;->P:I

    if-ne p1, v1, :cond_6

    invoke-virtual {p0}, Leb/o0;->m()Lj8/m0;

    move-result-object p1

    iget-object v0, p0, Leb/o0;->n:Lbb/g;

    new-instance v1, Leb/b1;

    invoke-direct {v1, p0, v2}, Leb/b1;-><init>(Leb/h1;I)V

    new-instance v4, Lr9/b;

    const/16 v5, 0xd

    invoke-direct {v4, v5, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    iget-object p0, p1, Lj8/m0;->k:Ljava/lang/Object;

    check-cast p0, Lhb/i0;

    iget-boolean v5, p0, Lhb/i0;->i0:Z

    if-eqz v5, :cond_6

    invoke-virtual {v4}, Lr9/b;->invoke()Ljava/lang/Object;

    iput-boolean v2, p0, Lhb/i0;->k0:Z

    invoke-static {v0, v3, v1}, Lj8/m0;->h(Lbb/g;ZLum/c;)V

    iput-boolean v3, p0, Lhb/i0;->i0:Z

    iget-object v0, p1, Lj8/m0;->l:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    const/4 v1, -0x1

    iput v1, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->u:I

    iget-object p1, p1, Lj8/m0;->j:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    iget p0, p0, Lhb/i0;->i:I

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->addTemporaryUnlocked(I)V

    :cond_6
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
