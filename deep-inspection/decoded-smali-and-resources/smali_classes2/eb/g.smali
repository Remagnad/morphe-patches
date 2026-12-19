.class public final Leb/g;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Leb/o0;


# direct methods
.method public synthetic constructor <init>(Leb/o0;I)V
    .locals 0

    iput p2, p0, Leb/g;->e:I

    iput-object p1, p0, Leb/g;->h:Leb/o0;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/source/entity/FolderItem;)V
    .locals 3

    iget v0, p0, Leb/g;->e:I

    const/4 v1, 0x6

    const/4 v2, 0x0

    iget-object p0, p0, Leb/g;->h:Leb/o0;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, p1, v2, v1}, Leb/o0;->D(Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;ZI)V

    return-void

    :pswitch_1
    invoke-static {p0, p1, v2, v1}, Leb/o0;->D(Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;ZI)V

    return-void

    :pswitch_2
    invoke-static {p0, p1, v2, v1}, Leb/o0;->D(Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;ZI)V

    return-void

    :goto_0
    invoke-static {p0, p1, v2, v1}, Leb/o0;->D(Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;ZI)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Ljava/util/List;)V
    .locals 9

    iget v0, p0, Leb/g;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object p0, p0, Leb/g;->h:Leb/o0;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->P:I

    if-eq v0, v2, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v6, Leb/h0;

    invoke-direct {v6, p0, p1, v1}, Leb/h0;-><init>(Leb/o0;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void

    :goto_0
    const-string v0, "itemList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Leb/o0;->m()Lj8/m0;

    move-result-object v0

    invoke-virtual {v0}, Lj8/m0;->a()V

    :cond_1
    invoke-virtual {p0}, Leb/o0;->m()Lj8/m0;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/BaseItem;

    instance-of v4, v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v4, :cond_3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    instance-of v4, v3, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v4, :cond_5

    check-cast v3, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_4
    move-object v3, v1

    goto :goto_2

    :cond_5
    const-string v3, ""

    :goto_2
    if-eqz v3, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-object v3, p0, Lj8/m0;->j:Ljava/lang/Object;

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    check-cast v3, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->isLocked(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v2

    if-eqz v0, :cond_9

    check-cast v3, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    iget-object v0, p0, Lj8/m0;->e:Landroid/content/Context;

    const-string v1, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/Activity;

    new-instance v1, La2/c;

    const/16 v2, 0x14

    invoke-direct {v1, v2, p0, p1}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v0, v1}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->showConfirmDialog(Landroid/app/Activity;Lum/c;)V

    :cond_9
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, Lmm/n;->a:Lmm/n;

    const/4 v1, 0x0

    iget v2, p0, Leb/g;->e:I

    const/4 v3, 0x0

    iget-object v4, p0, Leb/g;->h:Leb/o0;

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    check-cast p1, Lcb/n;

    const-string p0, "item"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Leb/o0;->m()Lj8/m0;

    move-result-object v5

    invoke-virtual {p1}, Lcb/n;->c()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "item.getComponentName().packageName"

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v5, Lj8/m0;->j:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    invoke-virtual {v2, p0}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->canLock(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string p1, "startAppLockActivity invalid lock package: "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v2, p0}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->isLocked(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v5, Lj8/m0;->k:Ljava/lang/Object;

    check-cast v2, Lhb/i0;

    iget-boolean v2, v2, Lhb/i0;->k0:Z

    if-nez v2, :cond_2

    const-string v2, "startAppLockActivity request locked: "

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/16 v6, 0x7d

    const-string v7, "request_lock"

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_1

    const/4 v3, 0x7

    invoke-static {v2, v1, v1, v3}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v3

    :cond_1
    move-object v8, v3

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {p0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    invoke-virtual/range {v5 .. v10}, Lj8/m0;->f(ILjava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_0

    :cond_2
    const-string p1, "startAppLockActivity already locked: "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5}, Lj8/m0;->a()V

    :goto_0
    return-object v0

    :pswitch_1
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Leb/g;->b(Ljava/util/List;)V

    return-object v0

    :pswitch_2
    check-cast p1, Landroid/content/Intent;

    const-string p0, "intent"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object p0

    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_3

    move-object v3, p0

    check-cast v3, Landroid/app/Activity;

    :cond_3
    if-eqz v3, :cond_4

    const/4 p0, 0x2

    invoke-virtual {v3, p1, p0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_4
    return-object v0

    :pswitch_3
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {v4}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setFolderItemData loaded: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p0, :cond_5

    invoke-virtual {v4, v1}, Leb/o0;->v(Z)V

    :cond_5
    return-object v0

    :pswitch_4
    check-cast p1, Ljava/lang/String;

    iget-object p0, v4, Leb/o0;->n:Lbb/g;

    if-eqz p0, :cond_7

    invoke-virtual {v4}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "observeTitle: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_6
    new-instance p1, Lcom/honeyspace/ui/common/widget/a;

    const/4 v1, 0x4

    invoke-direct {p1, v1, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    iget-object p0, p0, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_7
    return-object v0

    :pswitch_5
    check-cast p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {p0, p1}, Leb/g;->a(Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    return-object v0

    :pswitch_6
    check-cast p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {p0, p1}, Leb/g;->a(Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    return-object v0

    :pswitch_7
    check-cast p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {p0, p1}, Leb/g;->a(Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    return-object v0

    :pswitch_8
    check-cast p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {p0, p1}, Leb/g;->a(Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    return-object v0

    :goto_1
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Leb/g;->b(Ljava/util/List;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
