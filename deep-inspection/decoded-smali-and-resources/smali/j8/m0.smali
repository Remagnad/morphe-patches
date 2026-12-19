.class public final Lj8/m0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/Object;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/Object;

.field public final k:Ljava/lang/Object;

.field public final l:Ljava/lang/Object;

.field public m:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    const/4 v0, 0x0

    const-string v1, "context"

    .line 1
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj8/m0;->e:Landroid/content/Context;

    const-string v1, "SecondRestoreOperation"

    .line 3
    iput-object v1, p0, Lj8/m0;->i:Ljava/lang/String;

    const-string v1, "OneUI.db"

    .line 4
    const-class v2, Lcom/honeyspace/data/db/SpaceDB;

    invoke-static {p1, v2, v1}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object v1

    .line 5
    invoke-virtual {v1}, Lf3/b0;->b()V

    .line 6
    invoke-virtual {v1}, Lf3/b0;->a()Lf3/d0;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB;

    iput-object v1, p0, Lj8/m0;->j:Ljava/lang/Object;

    const-string v3, "HomeOnly.db"

    .line 7
    invoke-static {p1, v2, v3}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object v3

    .line 8
    invoke-virtual {v3}, Lf3/b0;->b()V

    .line 9
    invoke-virtual {v3}, Lf3/b0;->a()Lf3/d0;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/data/db/SpaceDB;

    iput-object v3, p0, Lj8/m0;->k:Ljava/lang/Object;

    const-string v4, "Easy.db"

    .line 10
    invoke-static {p1, v2, v4}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object p1

    .line 11
    invoke-virtual {p1}, Lf3/b0;->b()V

    .line 12
    invoke-virtual {p1}, Lf3/b0;->a()Lf3/d0;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/data/db/SpaceDB;

    iput-object p1, p0, Lj8/m0;->l:Ljava/lang/Object;

    const/4 v2, 0x3

    new-array v2, v2, [Lcom/honeyspace/data/db/SpaceDB;

    aput-object v1, v2, v0

    const/4 v0, 0x1

    aput-object v3, v2, v0

    const/4 v0, 0x2

    aput-object p1, v2, v0

    .line 13
    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lj8/m0;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/databinding/ObservableArrayList;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/ui/common/model/StatusLoggingHelper;Lma/f1;Lma/d1;)V
    .locals 1

    const-string v0, "context"

    .line 14
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModelScoped"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "statusLoggingHelper"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lj8/m0;->e:Landroid/content/Context;

    .line 17
    iput-object p2, p0, Lj8/m0;->h:Ljava/lang/Object;

    .line 18
    iput-object p4, p0, Lj8/m0;->j:Ljava/lang/Object;

    .line 19
    iput-object p5, p0, Lj8/m0;->k:Ljava/lang/Object;

    .line 20
    iput-object p6, p0, Lj8/m0;->l:Ljava/lang/Object;

    const-string p1, "AppListStatusLogger"

    .line 21
    iput-object p1, p0, Lj8/m0;->i:Ljava/lang/String;

    .line 22
    new-instance p1, Lr9/b;

    const/4 p2, 0x7

    invoke-direct {p1, p2, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lj8/m0;->m:Ljava/lang/Object;

    .line 23
    check-cast p1, Lmm/d;

    invoke-interface {p1}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/common/log/SALogging;

    .line 24
    invoke-virtual {p1}, Lcom/honeyspace/common/log/SALogging;->getStatusLoggingEvent()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance p2, Lma/b;

    const/4 p4, 0x0

    invoke-direct {p2, p3, p0, p4}, Lma/b;-><init>(Lkotlinx/coroutines/CoroutineScope;Lj8/m0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    .line 25
    invoke-static {p0, p3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/folderlock/LockOperator;Lhb/i0;Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1

    const-string v0, "context"

    .line 26
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "folderViewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sharedViewModel"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPotScope"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lj8/m0;->e:Landroid/content/Context;

    .line 29
    iput-object p2, p0, Lj8/m0;->j:Ljava/lang/Object;

    .line 30
    iput-object p3, p0, Lj8/m0;->k:Ljava/lang/Object;

    .line 31
    iput-object p4, p0, Lj8/m0;->l:Ljava/lang/Object;

    .line 32
    iput-object p5, p0, Lj8/m0;->h:Ljava/lang/Object;

    .line 33
    iput-object p6, p0, Lj8/m0;->m:Ljava/lang/Object;

    const-string p1, "FolderLockOperator"

    .line 34
    iput-object p1, p0, Lj8/m0;->i:Ljava/lang/String;

    return-void
.end method

.method public static c(Landroid/content/ComponentName;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    const-string v1, ","

    invoke-static {v0, v1, p0}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Lj8/m0;Ljava/lang/String;ILjava/lang/String;I)V
    .locals 8

    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_0

    const/4 p2, -0x1

    :cond_0
    move v3, p2

    and-int/lit8 p2, p4, 0x4

    if-eqz p2, :cond_1

    const-string p3, ""

    :cond_1
    move-object v4, p3

    iget-object p2, p0, Lj8/m0;->m:Ljava/lang/Object;

    check-cast p2, Lmm/d;

    invoke-interface {p2}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/common/log/SALogging;

    iget-object v1, p0, Lj8/m0;->e:Landroid/content/Context;

    const/4 v5, 0x0

    const/16 v6, 0x10

    const/4 v7, 0x0

    move-object v2, p1

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    return-void
.end method

.method public static g(Lj8/m0;ILjava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 8

    iget-object v0, p0, Lj8/m0;->k:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lhb/i0;

    iget-object v1, v1, Lhb/i0;->v:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, ""

    :cond_0
    move-object v6, v1

    check-cast v0, Lhb/i0;

    iget-object v0, v0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    new-instance v7, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v7, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcb/n;

    invoke-virtual {v1}, Lcb/n;->c()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v2 .. v7}, Lj8/m0;->f(ILjava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public static h(Lbb/g;ZLum/c;)V
    .locals 4

    if-eqz p0, :cond_5

    iget-object v0, p0, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->getLocked()Z

    move-result v1

    if-ne v1, p1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_2

    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    if-eqz v1, :cond_3

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    :cond_3
    if-nez v3, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v3, p1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->setLocked(Z)V

    :goto_2
    iget-object p0, p0, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-interface {p2, p0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 7

    iget-object v0, p0, Lj8/m0;->h:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lj8/m0;->m:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Leb/y0;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Leb/y0;-><init>(Lj8/m0;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final b(Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 13

    const-string v0, "displayType"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Execute secondRestoreOperation for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lj8/g1;

    iget-object v1, p0, Lj8/m0;->e:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lj8/g1;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    iput-object v0, p0, Lj8/m0;->m:Ljava/lang/Object;

    iget-object v0, p0, Lj8/m0;->h:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v3

    invoke-virtual {v3}, Lw8/d;->k()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v9

    sget-object v10, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v9, v10, :cond_3

    move v7, v8

    :cond_3
    if-eqz v7, :cond_2

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Lcom/honeyspace/sdk/database/entity/ItemData;

    sget-object v10, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v1, v9}, Lcom/honeyspace/common/utils/BnrUtils;->needKeepDummyItem(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_6
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    sget-object v6, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRestored(I)V

    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v6

    invoke-virtual {v6, v5}, Lw8/d;->o(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "restore app: "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    sget-object v4, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v4, v1}, Lcom/honeyspace/common/utils/BnrUtils;->resetKeepDummyList(Landroid/content/Context;)V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_8
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v10

    sget-object v11, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v10, v11, :cond_a

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v9

    sget-object v10, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v9, v10, :cond_9

    goto :goto_5

    :cond_9
    move v9, v7

    goto :goto_6

    :cond_a
    :goto_5
    move v9, v8

    :goto_6
    if-eqz v9, :cond_8

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_b
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    sget-object v6, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRestored(I)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v6

    sget-object v9, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v6, v9, :cond_c

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->setIcon(Landroid/graphics/Bitmap;)V

    :cond_c
    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v6

    invoke-virtual {v6, v5}, Lw8/d;->o(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "restore shortcut : "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_7

    :cond_d
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_e
    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v9

    sget-object v10, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v9, v10, :cond_f

    move v9, v8

    goto :goto_9

    :cond_f
    move v9, v7

    :goto_9
    if-eqz v9, :cond_e

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_10
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    sget-object v6, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRestored(I)V

    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v6

    invoke-virtual {v6, v5}, Lw8/d;->o(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "restore pairApps : "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_a

    :cond_11
    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, p1}, Lw8/d;->f(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v4

    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v5

    invoke-virtual {v5, v4, p1}, Lw8/d;->j(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/ArrayList;

    move-result-object v4

    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v4, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_12

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_12
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_13
    :goto_c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_16

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_15

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v10

    sget-object v11, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v10, v11, :cond_14

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v9

    sget-object v10, Lcom/honeyspace/sdk/database/field/ItemType;->STACKED_WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v9, v10, :cond_15

    :cond_14
    move v9, v8

    goto :goto_d

    :cond_15
    move v9, v7

    :goto_d
    if-eqz v9, :cond_13

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_16
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v5

    sget-object v6, Lj8/l0;->a:[I

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aget v5, v6, v5

    if-eq v5, v8, :cond_1c

    const/4 v6, 0x2

    if-eq v5, v6, :cond_17

    goto :goto_e

    :cond_17
    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v5

    invoke-virtual {v5}, Lw8/d;->k()Ljava/util/ArrayList;

    move-result-object v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_18
    :goto_f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v11

    sget-object v12, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v11, v12, :cond_19

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v10

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v11

    if-ne v10, v11, :cond_19

    move v10, v8

    goto :goto_10

    :cond_19
    move v10, v7

    :goto_10
    if-eqz v10, :cond_18

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_1a
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_11
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {p0, v6, v2}, Lj8/m0;->e(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/data/db/SpaceDB;)V

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "restore internalWidget : "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_11

    :cond_1b
    sget-object v5, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRestored(I)V

    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v5

    invoke-virtual {v5, v4}, Lw8/d;->o(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "restore stackedWidget : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_e

    :cond_1c
    invoke-virtual {p0, v4, v2}, Lj8/m0;->e(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/data/db/SpaceDB;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "restore widget : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_e

    :cond_1d
    return-void
.end method

.method public final e(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/data/db/SpaceDB;)V
    .locals 6

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAppWidgetId()I

    move-result v0

    iget-object v1, p0, Lj8/m0;->m:Ljava/lang/Object;

    check-cast v1, Lj8/g1;

    const-string v2, "widgetRestoreHelper"

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {v1, v0}, Lj8/g1;->b(I)I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-static {v4}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v4

    goto :goto_0

    :cond_0
    move-object v4, v3

    :goto_0
    if-nez v4, :cond_1

    new-instance v4, Landroid/content/ComponentName;

    const-string v5, ""

    invoke-direct {v4, v5, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object p0, p0, Lj8/m0;->m:Ljava/lang/Object;

    check-cast p0, Lj8/g1;

    if-eqz p0, :cond_2

    invoke-virtual {p0, v0, v1, v4}, Lj8/g1;->a(IILandroid/content/ComponentName;)Z

    invoke-virtual {p1, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setAppWidgetId(I)V

    sget-object p0, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRestored(I)V

    invoke-virtual {p2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p0

    invoke-virtual {p0, p1}, Lw8/d;->o(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public final f(ILjava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/util/List;)V
    .locals 9

    const-string v0, "label"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageList"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lj8/m0;->j:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    iget-object v2, p0, Lj8/m0;->e:Landroid/content/Context;

    new-instance v8, Lr9/b;

    const/16 v0, 0xc

    invoke-direct {v8, v0, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    move-object v3, p4

    move-object v4, p3

    move-object v5, p5

    move v6, p1

    move-object v7, p2

    invoke-virtual/range {v1 .. v8}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->startAppLockedActivity(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/util/List;ILjava/lang/String;Lum/a;)V

    iget-object p0, p0, Lj8/m0;->k:Ljava/lang/Object;

    check-cast p0, Lhb/i0;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lhb/i0;->i0:Z

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/m0;->i:Ljava/lang/String;

    return-object p0
.end method
