.class final Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->addItem(Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/sdk/database/field/DisplayType;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.common.postposition.WorkspacePostPositionOperator$addItem$3"
    f = "WorkspacePostPositionOperator.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

.field final synthetic $extraOperation:Lum/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/e;"
        }
    .end annotation
.end field

.field final synthetic $item:Lcom/honeyspace/sdk/source/entity/AppItem;

.field final synthetic $packageName:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/source/entity/AppItem;Lum/e;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/field/DisplayType;",
            "Ljava/lang/String;",
            "Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;",
            "Lcom/honeyspace/sdk/source/entity/AppItem;",
            "Lum/e;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object p2, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$packageName:Ljava/lang/String;

    iput-object p3, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->this$0:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iput-object p4, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$item:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput-object p5, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$extraOperation:Lum/e;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;

    iget-object v1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v2, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$packageName:Ljava/lang/String;

    iget-object v3, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->this$0:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iget-object v4, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$item:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v5, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$extraOperation:Lum/e;

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;-><init>(Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/source/entity/AppItem;Lum/e;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->label:I

    if-nez v0, :cond_c

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    const-string v1, "myUserHandle()"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne p1, v0, :cond_5

    iget-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$packageName:Ljava/lang/String;

    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->this$0:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iget-object v4, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$item:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$extraOperation:Lum/e;

    invoke-virtual {v0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-result-object v5

    invoke-interface {v5, p1}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->isExistOnHome(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "addItem : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v8

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v9

    invoke-static {v8, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    move v8, v2

    goto :goto_1

    :cond_1
    move v8, v3

    :goto_1
    if-eqz v8, :cond_0

    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-result-object v3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->getHomeItems(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getItemType()I

    move-result v6

    if-nez v6, :cond_4

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v6

    invoke-static {v6, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v2, v6, v5, v4}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->access$addHomeItem(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/common/postposition/PostPositionActionResult;->getType()Lcom/honeyspace/common/postposition/PostPositionActionType;

    move-result-object v6

    invoke-virtual {v5}, Lcom/honeyspace/common/postposition/PostPositionActionResult;->getTargetFolderId()I

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p0, v6, v5}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_5
    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$packageName:Ljava/lang/String;

    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->this$0:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iget-object v4, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$item:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;->$extraOperation:Lum/e;

    invoke-virtual {v0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-result-object v5

    invoke-interface {v5, p1}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->isExistOnFrontHome(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "addItem(front) : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_6
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v8

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v9

    invoke-static {v8, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    move v8, v2

    goto :goto_4

    :cond_7
    move v8, v3

    :goto_4
    if-eqz v8, :cond_6

    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-result-object v3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->getFrontHomeItems(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_a
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getItemType()I

    move-result v6

    if-nez v6, :cond_a

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v6

    invoke-static {v6, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v2, v6, v5, v4}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->access$addFrontHomeItem(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/common/postposition/PostPositionActionResult;->getType()Lcom/honeyspace/common/postposition/PostPositionActionType;

    move-result-object v6

    invoke-virtual {v5}, Lcom/honeyspace/common/postposition/PostPositionActionResult;->getTargetFolderId()I

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {p0, v6, v5}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_b
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
