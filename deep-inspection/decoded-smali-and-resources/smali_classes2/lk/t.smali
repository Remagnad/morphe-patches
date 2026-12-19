.class public final Llk/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Llk/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lmk/a;

.field public final i:Lcom/honeyspace/ui/common/model/AppItemCreator;

.field public final j:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

.field public final k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

.field public final l:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final m:Lmi/e;

.field public final n:Lkotlinx/coroutines/CoroutineScope;

.field public final o:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final p:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final q:Ljava/lang/String;

.field public r:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public final s:[Ljava/lang/String;

.field public final t:[Ljava/lang/String;

.field public final u:Lpi/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lmk/a;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/source/RecentTaskDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lmi/e;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appsDao"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItemCreator"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recentTaskDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reflectionContainer"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llk/t;->e:Landroid/content/Context;

    iput-object p2, p0, Llk/t;->h:Lmk/a;

    iput-object p3, p0, Llk/t;->i:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iput-object p4, p0, Llk/t;->j:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    iput-object p5, p0, Llk/t;->k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iput-object p6, p0, Llk/t;->l:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p7, p0, Llk/t;->m:Lmi/e;

    iput-object p8, p0, Llk/t;->n:Lkotlinx/coroutines/CoroutineScope;

    iput-object p9, p0, Llk/t;->o:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p10, p0, Llk/t;->p:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string p2, "FromRecent.Repository"

    iput-object p2, p0, Llk/t;->q:Ljava/lang/String;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p2, p0, Llk/t;->r:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f03000b

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    const-string p3, "context.resources.getStr\u2026.from_recent_block_array)"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Llk/t;->s:[Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f03000d

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    const-string p2, "context.resources.getStr\u2026rray.package_block_array)"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Llk/t;->t:[Ljava/lang/String;

    new-instance p1, Lpi/a;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lpi/a;-><init>(I)V

    iput-object p1, p0, Llk/t;->u:Lpi/a;

    return-void
.end method

.method public static final synthetic a(Llk/t;)Lcom/honeyspace/ui/common/model/AppItemCreator;
    .locals 0

    iget-object p0, p0, Llk/t;->i:Lcom/honeyspace/ui/common/model/AppItemCreator;

    return-object p0
.end method

.method public static final synthetic b(Llk/t;)Lmk/a;
    .locals 0

    iget-object p0, p0, Llk/t;->h:Lmk/a;

    return-object p0
.end method

.method public static final synthetic c(Llk/t;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Llk/t;->e:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic d(Llk/t;)[Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Llk/t;->t:[Ljava/lang/String;

    return-object p0
.end method

.method public static final e(Llk/t;Lcom/android/systemui/shared/recents/model/Task;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Llk/h;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Llk/h;

    iget v4, v3, Llk/h;->n:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Llk/h;->n:I

    goto :goto_0

    :cond_0
    new-instance v3, Llk/h;

    invoke-direct {v3, v0, v2}, Llk/h;-><init>(Llk/t;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v10, v3

    iget-object v2, v10, Llk/h;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v10, Llk/h;->n:I

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-eqz v4, :cond_2

    if-ne v4, v13, :cond_1

    iget v0, v10, Llk/h;->k:I

    iget-object v1, v10, Llk/h;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v3, v10, Llk/h;->i:Landroid/content/ComponentName;

    iget-object v4, v10, Llk/h;->h:Lcom/android/systemui/shared/recents/model/Task;

    iget-object v5, v10, Llk/h;->e:Llk/t;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move v15, v0

    move-object/from16 v18, v1

    move-object v1, v4

    move-object v0, v5

    goto/16 :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v2}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    if-eqz v2, :cond_e

    invoke-virtual {v0, v2}, Llk/t;->g(Landroid/content/ComponentName;)Z

    move-result v4

    if-nez v4, :cond_3

    goto/16 :goto_7

    :cond_3
    iget-object v4, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v15, v4, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    sget-object v4, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "componentName.packageName"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v0, Llk/t;->e:Landroid/content/Context;

    invoke-virtual {v4, v6, v5, v15}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiWindow(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getRecentItem not support multi window pkg="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_4
    new-instance v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-direct {v12, v2, v15}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;I)V

    iget-object v4, v0, Llk/t;->i:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v11, 0x18

    const/16 v16, 0x0

    iput-object v0, v10, Llk/h;->e:Llk/t;

    iput-object v1, v10, Llk/h;->h:Lcom/android/systemui/shared/recents/model/Task;

    iput-object v2, v10, Llk/h;->i:Landroid/content/ComponentName;

    iput-object v12, v10, Llk/h;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v15, v10, Llk/h;->k:I

    iput v13, v10, Llk/h;->n:I

    move-object v7, v12

    move-object/from16 v17, v12

    move-object/from16 v12, v16

    invoke-static/range {v4 .. v12}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_5

    goto/16 :goto_8

    :cond_5
    move-object v3, v2

    move-object v2, v4

    move-object/from16 v18, v17

    :goto_1
    move-object/from16 v17, v2

    check-cast v17, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v26, 0x1fc

    const/16 v27, 0x0

    new-instance v2, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v16, v2

    invoke-direct/range {v16 .. v27}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZILkotlin/jvm/internal/f;)V

    iget-object v4, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v4, v4, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {v2, v4}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->setTaskId(I)V

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_7

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_7

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_6

    move v4, v13

    goto :goto_2

    :cond_6
    move v4, v5

    :goto_2
    if-ne v4, v13, :cond_7

    goto :goto_3

    :cond_7
    move v13, v5

    :goto_3
    if-eqz v13, :cond_a

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    if-nez v4, :cond_8

    goto :goto_5

    :cond_8
    new-instance v6, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/android/systemui/shared/system/PackageManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/PackageManagerWrapper;

    move-result-object v7

    invoke-virtual {v7, v3, v15}, Lcom/android/systemui/shared/system/PackageManagerWrapper;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v3

    if-nez v3, :cond_9

    move-object v3, v14

    goto :goto_4

    :cond_9
    iget-object v7, v0, Llk/t;->e:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_4
    invoke-direct {v6, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-interface {v4, v6}, Lcom/honeyspace/sdk/source/entity/IconItem;->setLabel(Landroidx/lifecycle/MutableLiveData;)V

    :cond_a
    :goto_5
    sget-boolean v3, Lki/d;->i:Z

    if-eqz v3, :cond_d

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getTaskId()I

    move-result v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v4

    invoke-virtual {v4, v3, v5}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getTaskThumbnail(IZ)Lcom/android/systemui/shared/recents/model/ThumbnailData;

    move-result-object v3

    iget-object v4, v3, Lcom/android/systemui/shared/recents/model/ThumbnailData;->thumbnail:Landroid/graphics/Bitmap;

    if-nez v4, :cond_b

    move-object v3, v14

    goto :goto_6

    :cond_b
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object v5, v3, Lcom/android/systemui/shared/recents/model/ThumbnailData;->insets:Landroid/graphics/Rect;

    iget v6, v5, Landroid/graphics/Rect;->left:I

    sub-int/2addr v4, v6

    iget v5, v5, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, v5

    iget-object v5, v3, Lcom/android/systemui/shared/recents/model/ThumbnailData;->thumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    iget-object v6, v3, Lcom/android/systemui/shared/recents/model/ThumbnailData;->insets:Landroid/graphics/Rect;

    iget v7, v6, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v7

    iget v8, v6, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v5, v8

    iget-object v3, v3, Lcom/android/systemui/shared/recents/model/ThumbnailData;->thumbnail:Landroid/graphics/Bitmap;

    iget v6, v6, Landroid/graphics/Rect;->left:I

    invoke-static {v3, v6, v7, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_6
    invoke-virtual {v2, v3}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->setThumbnail(Landroid/graphics/Bitmap;)V

    iget v3, v1, Lcom/android/systemui/shared/recents/model/Task;->colorBackground:I

    invoke-virtual {v2, v3}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->setColorBackground(I)V

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    if-eqz v3, :cond_c

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Ljava/lang/CharSequence;

    :cond_c
    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->setLabel(Ljava/lang/String;)V

    iget-boolean v1, v1, Lcom/android/systemui/shared/recents/model/Task;->isLocked:Z

    invoke-virtual {v2, v1}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->setSecuredContents(Z)V

    :cond_d
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "getRecentItem item="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v3, v2

    goto :goto_8

    :cond_e
    :goto_7
    move-object v3, v14

    :goto_8
    return-object v3
.end method

.method public static final synthetic f(Llk/t;)Lmi/e;
    .locals 0

    iget-object p0, p0, Llk/t;->m:Lmi/e;

    return-object p0
.end method


# virtual methods
.method public final g(Landroid/content/ComponentName;)Z
    .locals 2

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Llk/t;->s:[Ljava/lang/String;

    invoke-static {v0, v1}, Lnm/j;->b1(Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object p0, p0, Llk/t;->t:[Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lnm/j;->b1(Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Llk/t;->q:Ljava/lang/String;

    return-object p0
.end method
