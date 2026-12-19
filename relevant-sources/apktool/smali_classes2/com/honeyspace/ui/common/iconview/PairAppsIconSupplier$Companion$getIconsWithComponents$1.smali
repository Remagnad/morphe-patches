.class final Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->getIconsWithComponents(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;)Ljava/util/List;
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
    c = "com.honeyspace.ui.common.iconview.PairAppsIconSupplier$Companion$getIconsWithComponents$1"
    f = "PairAppsIconSupplier.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x1f5,
        0x1fc,
        0x204
    }
    m = "invokeSuspend"
    n = {
        "icons",
        "title",
        "it",
        "sessionInfo",
        "icons",
        "title",
        "it",
        "sessionInfo",
        "icons",
        "title",
        "it"
    }
    s = {
        "L$0",
        "L$1",
        "L$6",
        "L$7",
        "L$0",
        "L$1",
        "L$6",
        "L$7",
        "L$0",
        "L$1",
        "L$6"
    }
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $iconSource:Lcom/honeyspace/sdk/source/IconSource;

.field final synthetic $item:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field label:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/entity/PairAppsItem;",
            "Lcom/honeyspace/sdk/source/IconSource;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->$item:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->$iconSource:Lcom/honeyspace/sdk/source/IconSource;

    iput-object p3, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->$context:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$2$lambda$0(Lmm/d;)Lcom/honeyspace/ui/common/InstallSessionHelper;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmm/d;",
            ")",
            "Lcom/honeyspace/ui/common/InstallSessionHelper;"
        }
    .end annotation

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/InstallSessionHelper;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->$item:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->$iconSource:Lcom/honeyspace/sdk/source/IconSource;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->$context:Landroid/content/Context;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lmm/f;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->label:I

    const-string v5, "/"

    const-string v6, ""

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v9, :cond_2

    if-eq v2, v8, :cond_1

    if-ne v2, v7, :cond_0

    iget-object v2, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$6:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    iget-object v10, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$5:Ljava/lang/Object;

    check-cast v10, Ljava/util/Iterator;

    iget-object v11, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$4:Ljava/lang/Object;

    check-cast v11, Landroid/content/Context;

    iget-object v12, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$3:Ljava/lang/Object;

    check-cast v12, Lcom/honeyspace/sdk/source/IconSource;

    iget-object v13, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$2:Ljava/lang/Object;

    check-cast v13, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v14, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$1:Ljava/lang/Object;

    check-cast v14, Lkotlin/jvm/internal/z;

    iget-object v15, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$0:Ljava/lang/Object;

    check-cast v15, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v3, p1

    const/4 v4, 0x0

    move/from16 v17, v8

    move v8, v7

    move/from16 v7, v17

    goto/16 :goto_7

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$7:Ljava/lang/Object;

    check-cast v2, Landroid/content/pm/PackageInstaller$SessionInfo;

    iget-object v10, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$6:Ljava/lang/Object;

    check-cast v10, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    iget-object v11, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$5:Ljava/lang/Object;

    check-cast v11, Ljava/util/Iterator;

    iget-object v12, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$4:Ljava/lang/Object;

    check-cast v12, Landroid/content/Context;

    iget-object v13, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$3:Ljava/lang/Object;

    check-cast v13, Lcom/honeyspace/sdk/source/IconSource;

    iget-object v14, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$2:Ljava/lang/Object;

    check-cast v14, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v15, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$1:Ljava/lang/Object;

    check-cast v15, Lkotlin/jvm/internal/z;

    iget-object v3, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$0:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    move v7, v8

    goto/16 :goto_4

    :cond_2
    iget-object v2, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$7:Ljava/lang/Object;

    check-cast v2, Landroid/content/pm/PackageInstaller$SessionInfo;

    iget-object v3, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$6:Ljava/lang/Object;

    check-cast v3, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    iget-object v10, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$5:Ljava/lang/Object;

    check-cast v10, Ljava/util/Iterator;

    iget-object v11, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$4:Ljava/lang/Object;

    check-cast v11, Landroid/content/Context;

    iget-object v12, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$3:Ljava/lang/Object;

    check-cast v12, Lcom/honeyspace/sdk/source/IconSource;

    iget-object v13, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$2:Ljava/lang/Object;

    check-cast v13, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v14, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$1:Ljava/lang/Object;

    check-cast v14, Lkotlin/jvm/internal/z;

    iget-object v15, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$0:Ljava/lang/Object;

    check-cast v15, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    move-object/from16 v17, v10

    move-object v10, v3

    :goto_0
    move-object v3, v15

    move-object v15, v14

    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move-object/from16 v11, v17

    goto/16 :goto_2

    :cond_3
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Lkotlin/jvm/internal/z;

    invoke-direct {v3}, Lkotlin/jvm/internal/z;-><init>()V

    iput-object v6, v3, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object v10, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->$item:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v10

    iget-object v11, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->$item:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v12, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->$iconSource:Lcom/honeyspace/sdk/source/IconSource;

    iget-object v13, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->$context:Landroid/content/Context;

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move-object v15, v2

    move-object v14, v3

    move-object/from16 v17, v13

    move-object v13, v11

    move-object/from16 v11, v17

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    sget-object v7, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    if-ne v3, v7, :cond_e

    new-instance v3, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1$1$installSessionHelper$2;

    invoke-direct {v3, v11}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1$1$installSessionHelper$2;-><init>(Landroid/content/Context;)V

    invoke-static {v3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v3

    sget-object v7, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    invoke-static {v3}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->invokeSuspend$lambda$2$lambda$0(Lmm/d;)Lcom/honeyspace/ui/common/InstallSessionHelper;

    move-result-object v3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v3, v4}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$getSessionInfo(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Lcom/honeyspace/ui/common/InstallSessionHelper;Ljava/lang/String;)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object v3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    iput-object v15, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$0:Ljava/lang/Object;

    iput-object v14, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$1:Ljava/lang/Object;

    iput-object v13, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$2:Ljava/lang/Object;

    iput-object v12, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$3:Ljava/lang/Object;

    iput-object v11, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$4:Ljava/lang/Object;

    iput-object v10, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$5:Ljava/lang/Object;

    iput-object v2, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$6:Ljava/lang/Object;

    iput-object v3, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$7:Ljava/lang/Object;

    iput v9, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->label:I

    invoke-interface {v12, v4, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_4

    return-object v1

    :cond_4
    move-object/from16 v17, v10

    move-object v10, v2

    move-object v2, v3

    goto/16 :goto_0

    :goto_2
    check-cast v4, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_5

    sget-object v7, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v4, v9}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$copyWithConfig(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_7

    :cond_5
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppIcon()Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_6

    sget-object v7, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v4, v9}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$copyWithConfig(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_3

    :cond_6
    sget-object v4, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    invoke-static {v4, v13}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$getDefaultIcon(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Lcom/honeyspace/sdk/source/IconSource;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v4

    :cond_7
    :goto_3
    new-instance v7, Lmm/f;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v9

    new-instance v8, Landroid/graphics/drawable/BitmapDrawable;

    move-object/from16 p0, v5

    invoke-virtual {v12}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-direct {v8, v5, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-direct {v7, v9, v8}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    iput-object v3, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$0:Ljava/lang/Object;

    iput-object v15, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$1:Ljava/lang/Object;

    iput-object v14, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$2:Ljava/lang/Object;

    iput-object v13, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$3:Ljava/lang/Object;

    iput-object v12, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$4:Ljava/lang/Object;

    iput-object v11, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$5:Ljava/lang/Object;

    iput-object v10, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$6:Ljava/lang/Object;

    iput-object v2, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$7:Ljava/lang/Object;

    const/4 v7, 0x2

    iput v7, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->label:I

    invoke-interface {v13, v4, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_8

    return-object v1

    :cond_8
    move-object/from16 v5, p0

    :goto_4
    check-cast v4, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz v4, :cond_9

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v4

    if-nez v4, :cond_b

    :cond_9
    if-eqz v2, :cond_a

    iget-object v2, v2, Landroid/content/pm/PackageInstaller$SessionInfo;->appLabel:Ljava/lang/CharSequence;

    move-object v4, v2

    goto :goto_5

    :cond_a
    const/4 v4, 0x0

    :goto_5
    if-nez v4, :cond_b

    move-object v4, v6

    :cond_b
    sget-object v2, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v14, v10, v8}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$updateChildrenInfo(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;Ljava/lang/String;)V

    iget-object v2, v15, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_c

    const/4 v2, 0x1

    goto :goto_6

    :cond_c
    const/4 v2, 0x0

    :goto_6
    if-eqz v2, :cond_d

    iget-object v2, v15, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v15, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    :cond_d
    iget-object v2, v15, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v15, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move-object v14, v15

    move-object v15, v3

    goto/16 :goto_a

    :cond_e
    move v7, v8

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    iput-object v15, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$0:Ljava/lang/Object;

    iput-object v14, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$1:Ljava/lang/Object;

    iput-object v13, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$2:Ljava/lang/Object;

    iput-object v12, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$3:Ljava/lang/Object;

    iput-object v11, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$4:Ljava/lang/Object;

    iput-object v10, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$5:Ljava/lang/Object;

    iput-object v2, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$6:Ljava/lang/Object;

    const/4 v4, 0x0

    iput-object v4, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->L$7:Ljava/lang/Object;

    const/4 v8, 0x3

    iput v8, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->label:I

    invoke-interface {v12, v3, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_f

    return-object v1

    :cond_f
    :goto_7
    check-cast v3, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-nez v3, :cond_10

    sget-object v3, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    invoke-static {v3, v12}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$getDefaultIcon(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Lcom/honeyspace/sdk/source/IconSource;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    move-result-object v3

    :cond_10
    sget-object v9, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->isAttachable()Lum/c;

    move-result-object v4

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    invoke-interface {v4, v7}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-virtual {v9, v11, v4}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->getIcon(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_13

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_12

    sget-object v7, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v4, v9}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$copyWithConfig(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_8

    :cond_11
    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_12

    sget-object v7, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v4, v9}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$copyWithConfig(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_8

    :cond_12
    const/4 v4, 0x0

    :cond_13
    :goto_8
    new-instance v7, Lmm/f;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v9

    new-instance v8, Landroid/graphics/drawable/BitmapDrawable;

    move-object/from16 p0, v0

    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-direct {v8, v0, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-direct {v7, v9, v8}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v15, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v13, v2, v4}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$updateChildrenInfo(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;Ljava/lang/String;)V

    iget-object v0, v14, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_9

    :cond_14
    const/4 v0, 0x0

    :goto_9
    if-eqz v0, :cond_15

    iget-object v0, v14, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    :cond_15
    iget-object v0, v14, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v14, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    move-object/from16 v0, p0

    :goto_a
    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    goto/16 :goto_1

    :cond_16
    iget-object v0, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;->$item:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    iget-object v1, v14, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-object v15
.end method
