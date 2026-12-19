.class final Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/HoneySystemSource;)V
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
    c = "com.honeyspace.ui.common.minusonepage.MinusOnePageUtils$2"
    f = "MinusOnePageUtils.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance v0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;-><init>(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/entity/PackageOperation;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->invoke(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->label:I

    if-nez v0, :cond_12

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v2, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    if-eqz v2, :cond_3

    sget-object v2, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;->getMINUS_ONE_PAGE_APP_LIST()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Landroid/content/ComponentName;

    move-object v6, p1

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v5, v6, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$isMinusOnePagePackageChange(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result v5

    if-eqz v5, :cond_1

    move-object v1, v4

    :cond_2
    check-cast v1, Landroid/content/ComponentName;

    if-eqz v1, :cond_11

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    invoke-static {p0, v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$addResourceData(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Landroid/content/ComponentName;)V

    goto/16 :goto_4

    :cond_3
    instance-of v2, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    if-eqz v2, :cond_7

    sget-object v2, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;->getMINUS_ONE_PAGE_APP_LIST()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Landroid/content/ComponentName;

    move-object v6, p1

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v5, v6, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$isMinusOnePagePackageChange(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result v5

    if-eqz v5, :cond_4

    move-object v1, v4

    :cond_5
    check-cast v1, Landroid/content/ComponentName;

    if-eqz v1, :cond_11

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Landroid/content/ComponentName;

    const-string v2, "com.samsung.android.app.spage"

    const-string v3, "com.samsung.android.app.spage.main.MainActivity"

    invoke-direct {v0, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$setSpagePackageRemoved$p(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Z)V

    :cond_6
    invoke-static {p0, v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$removeResourceData(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Landroid/content/ComponentName;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$onMinusOnePackageUpdated(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_7
    instance-of v2, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    if-eqz v2, :cond_d

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v2

    if-eqz v2, :cond_c

    sget-object v2, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;->getMINUS_ONE_PAGE_APP_LIST()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Landroid/content/ComponentName;

    move-object v6, p1

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v5, v6, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$isMinusOnePagePackageChange(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result v5

    if-eqz v5, :cond_8

    goto :goto_1

    :cond_9
    move-object v4, v1

    :goto_1
    check-cast v4, Landroid/content/ComponentName;

    if-eqz v4, :cond_c

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    invoke-static {v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$get_resourceData$p(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getComponentName()Landroid/content/ComponentName;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    move-object v6, p1

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    move-object v1, v3

    :cond_b
    check-cast v1, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    if-nez v1, :cond_c

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$addResourceData(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Landroid/content/ComponentName;)V

    :cond_c
    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$onMinusOnePackageUpdated(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Ljava/lang/String;)V

    goto :goto_4

    :cond_d
    instance-of v2, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    if-eqz v2, :cond_11

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->getPackageNames()[Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    array-length v2, p1

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v2, :cond_11

    aget-object v4, p1, v3

    sget-object v5, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;->getMINUS_ONE_PAGE_APP_LIST()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Landroid/content/ComponentName;

    invoke-static {p0, v7, v4, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$isMinusOnePagePackageChange(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result v7

    if-eqz v7, :cond_e

    goto :goto_3

    :cond_f
    move-object v6, v1

    :goto_3
    check-cast v6, Landroid/content/ComponentName;

    if-eqz v6, :cond_10

    invoke-static {p0, v6}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$removeResourceData(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Landroid/content/ComponentName;)V

    invoke-static {p0, v4}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$onMinusOnePackageUpdated(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Ljava/lang/String;)V

    :cond_10
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_11
    :goto_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_12
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
