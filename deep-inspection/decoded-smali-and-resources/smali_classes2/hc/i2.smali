.class public final Lhc/i2;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lhc/m2;

.field public final h:Lcom/honeyspace/sdk/source/entity/IconItem;

.field public final i:Lcom/honeyspace/sdk/HoneySharedData;

.field public final j:Lcom/honeyspace/sdk/HoneyActionController;

.field public final k:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final l:Lcc/f;

.field public final m:Ljava/lang/String;

.field public n:Landroidx/recyclerview/widget/RecyclerView;

.field public final o:Lmm/j;


# direct methods
.method public constructor <init>(Lhc/m2;Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/HoneyScreenManager;Lcc/f;)V
    .locals 1

    const-string v0, "parentHoneyPot"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyActionController"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskUtil"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    iput-object p1, p0, Lhc/i2;->e:Lhc/m2;

    iput-object p2, p0, Lhc/i2;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    iput-object p3, p0, Lhc/i2;->i:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p4, p0, Lhc/i2;->j:Lcom/honeyspace/sdk/HoneyActionController;

    iput-object p5, p0, Lhc/i2;->k:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p6, p0, Lhc/i2;->l:Lcc/f;

    const-string p1, "PreviewWindowListAdaptor"

    iput-object p1, p0, Lhc/i2;->m:Ljava/lang/String;

    new-instance p1, Lhc/c;

    const/4 p2, 0x4

    invoke-direct {p1, p2, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lhc/i2;->o:Lmm/j;

    return-void
.end method

.method public static final a(Lhc/i2;Landroid/widget/ImageView;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p3, Lhc/c2;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lhc/c2;

    iget v1, v0, Lhc/c2;->n:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lhc/c2;->n:I

    goto :goto_0

    :cond_0
    new-instance v0, Lhc/c2;

    invoke-direct {v0, p0, p3}, Lhc/c2;-><init>(Lhc/i2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lhc/c2;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lhc/c2;->n:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget p2, v0, Lhc/c2;->k:I

    iget-object p0, v0, Lhc/c2;->j:Lkotlin/jvm/internal/z;

    iget-object p1, v0, Lhc/c2;->i:Landroid/content/res/Resources;

    iget-object v1, v0, Lhc/c2;->h:Landroid/widget/ImageView;

    iget-object v0, v0, Lhc/c2;->e:Lhc/i2;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p3, p0, Lhc/i2;->e:Lhc/m2;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object v5, p0, Lhc/i2;->n:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v5, :cond_3

    invoke-static {v5}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    if-eqz v6, :cond_3

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lhc/d2;

    invoke-direct {v9, v2, p0, v4}, Lhc/d2;-><init>(Lkotlin/jvm/internal/z;Lhc/i2;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v5

    goto :goto_1

    :cond_3
    move-object v5, v4

    :goto_1
    if-eqz v5, :cond_5

    iput-object p0, v0, Lhc/c2;->e:Lhc/i2;

    iput-object p1, v0, Lhc/c2;->h:Landroid/widget/ImageView;

    iput-object p3, v0, Lhc/c2;->i:Landroid/content/res/Resources;

    iput-object v2, v0, Lhc/c2;->j:Lkotlin/jvm/internal/z;

    iput p2, v0, Lhc/c2;->k:I

    iput v3, v0, Lhc/c2;->n:I

    invoke-interface {v5, v0}, Lkotlinx/coroutines/Job;->join(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_4

    goto/16 :goto_8

    :cond_4
    move-object v0, p0

    move-object v1, p1

    move-object p1, p3

    move-object p0, v2

    :goto_2
    move-object v2, p0

    move-object p3, p1

    move-object p0, v0

    move-object p1, v1

    :cond_5
    iget-object v6, p0, Lhc/i2;->l:Lcc/f;

    iget-object v0, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    const-string v1, "res"

    invoke-static {p3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "splitScreenItems"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfc/o;

    iget-object v2, v1, Lfc/o;->a:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v5, v5, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v5, v5, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    if-ne v5, p2, :cond_7

    goto :goto_3

    :cond_8
    move-object v1, v4

    :goto_3
    const/4 v0, 0x0

    if-nez v1, :cond_9

    move-object v1, v4

    goto :goto_5

    :cond_9
    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    new-instance v11, Lb2/c;

    const/4 v10, 0x2

    move-object v5, v11

    move-object v7, v1

    move-object v8, v2

    move-object v9, p3

    invoke-direct/range {v5 .. v10}, Lb2/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v5, v1, Lfc/o;->a:Ljava/util/List;

    const-string v6, "tasks"

    invoke-static {v5, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Lfc/o;->b:Lcom/honeyspace/ui/common/util/SplitBounds;

    const-string v6, "splitBounds"

    invoke-static {v1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/shared/recents/model/Task;

    new-instance v8, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;

    iget-object v7, v7, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v7, v7, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v9

    invoke-virtual {v9, v7, v0}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getTaskThumbnail(IZ)Lcom/android/systemui/shared/recents/model/ThumbnailData;

    move-result-object v7

    const-string v9, "getInstance().getTaskThumbnail(taskId, false)"

    invoke-static {v7, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v8, v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;-><init>(Lcom/android/systemui/shared/recents/model/ThumbnailData;)V

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_a
    invoke-static {v6, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->sortToThumbnailBy(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v11, v1}, Lb2/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Bitmap;

    :goto_5
    if-nez v1, :cond_b

    iget-object v1, p0, Lhc/i2;->l:Lcc/f;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v1

    invoke-virtual {v1, p2, v0}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getTaskThumbnail(IZ)Lcom/android/systemui/shared/recents/model/ThumbnailData;

    move-result-object p2

    iget-object v1, p2, Lcom/android/systemui/shared/recents/model/ThumbnailData;->thumbnail:Landroid/graphics/Bitmap;

    :cond_b
    if-nez v1, :cond_d

    const p2, 0x7f0705f6

    invoke-virtual {p3, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iget-object p0, p0, Lhc/i2;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/Drawable;

    if-eqz p0, :cond_c

    const/4 p3, 0x7

    invoke-static {p0, v0, v0, p3}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-static {p0, p2, p2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v4

    :cond_c
    sget-object p0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const p0, 0x3f333333    # 0.7f

    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    move-object v1, v4

    goto :goto_7

    :cond_d
    sget-object p0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {p1}, Landroid/widget/ImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Matrix;->reset()V

    const p2, 0x7f0705f8

    invoke-virtual {p3, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    int-to-float p2, p2

    const v0, 0x7f0705f7

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_e

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/graphics/Bitmap;->getScaledWidth(Landroid/util/DisplayMetrics;)I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p2, p3

    goto :goto_6

    :cond_e
    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/graphics/Bitmap;->getScaledHeight(Landroid/util/DisplayMetrics;)I

    move-result p2

    int-to-float p2, p2

    div-float p2, v0, p2

    :goto_6
    const/4 p3, 0x0

    invoke-virtual {p0, p2, p2, p3, p3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    :goto_7
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    move-object v1, p1

    :goto_8
    return-object v1
.end method

.method public static b(Landroid/view/View;Z)V
    .locals 2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    if-eqz p0, :cond_1

    const-wide/16 v0, 0x12c

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    return-void
.end method

.method public static c(Lhc/i2;Lcom/honeyspace/common/data/PanelState;)V
    .locals 11

    const/4 v4, 0x0

    const-wide/16 v1, 0x0

    iget-object v0, p0, Lhc/i2;->e:Lhc/m2;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    if-eqz v7, :cond_0

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lhc/f2;

    const/4 v6, 0x0

    move-object v0, v10

    move-object v3, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v6}, Lhc/f2;-><init>(JLhc/i2;Landroid/view/View;Lcom/honeyspace/common/data/PanelState;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 p1, 0x0

    move-object v5, v7

    move-object v6, v8

    move-object v7, v9

    move-object v8, v10

    move v9, p0

    move-object v10, p1

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public static d(Lhc/i2;Lcom/honeyspace/common/data/PanelState;)V
    .locals 11

    const/4 v4, 0x0

    const-wide/16 v1, 0x0

    iget-object v0, p0, Lhc/i2;->e:Lhc/m2;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    if-eqz v7, :cond_0

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lhc/g2;

    const/4 v6, 0x0

    move-object v0, v10

    move-object v3, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v6}, Lhc/g2;-><init>(JLhc/i2;Landroid/view/View;Lcom/honeyspace/common/data/PanelState;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 p1, 0x0

    move-object v5, v7

    move-object v6, v8

    move-object v7, v9

    move-object v8, v10

    move v9, p0

    move-object v10, p1

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method


# virtual methods
.method public final getItemCount()I
    .locals 1

    iget-object p0, p0, Lhc/i2;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v0, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v0, 0x6

    invoke-static {v0, p0}, Ljava/lang/Integer;->min(II)I

    move-result p0

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhc/i2;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lhc/i2;->n:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 17

    move-object/from16 v6, p0

    move/from16 v0, p2

    move-object/from16 v7, p1

    check-cast v7, Lhc/z1;

    const-string v1, "holder"

    invoke-static {v7, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    iget-object v2, v6, Lhc/i2;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-static {v2, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x6

    if-gt v1, v3, :cond_0

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "{\n            appItem.ru\u2026dList[position]\n        }"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v3

    add-int/2addr v1, v0

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "{\n            var offset\u2026ition + offset]\n        }"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    :goto_0
    move v3, v1

    iput v3, v7, Lhc/z1;->h:I

    new-instance v4, Lkotlin/jvm/internal/z;

    invoke-direct {v4}, Lkotlin/jvm/internal/z;-><init>()V

    iget-object v1, v6, Lhc/i2;->l:Lcc/f;

    invoke-virtual {v1, v3}, Lcc/f;->b(I)Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v1

    const/4 v5, 0x0

    if-eqz v1, :cond_1

    iget-object v1, v1, Landroid/app/ActivityManager$RunningTaskInfo;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    goto :goto_1

    :cond_1
    move-object v1, v5

    :goto_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/app/ActivityManager$TaskDescription;->getLabel()Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_2
    move-object v8, v5

    :goto_2
    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v8, :cond_4

    invoke-virtual {v1}, Landroid/app/ActivityManager$TaskDescription;->getLabel()Ljava/lang/String;

    move-result-object v8

    const-string v11, "taskDesc.label"

    invoke-static {v8, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_3

    move v8, v9

    goto :goto_3

    :cond_3
    move v8, v10

    :goto_3
    if-nez v8, :cond_4

    invoke-virtual {v1}, Landroid/app/ActivityManager$TaskDescription;->getLabel()Ljava/lang/String;

    move-result-object v5

    :cond_4
    iput-object v5, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    if-nez v5, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    :cond_5
    iget-object v1, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object v8, v7, Lhc/z1;->e:Lec/g;

    if-eqz v1, :cond_6

    iget-object v2, v8, Lec/g;->j:Landroid/widget/TextView;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    iget-object v1, v8, Lec/g;->j:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "[Preview] onBindViewHolder label: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " position: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, v8, Lec/g;->i:Landroid/widget/ImageView;

    iget-object v0, v6, Lhc/i2;->n:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_7

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    if-eqz v11, :cond_7

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Lhc/e2;

    const/4 v5, 0x0

    move-object v0, v14

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lhc/e2;-><init>(Lhc/i2;Landroid/widget/ImageView;ILkotlin/jvm/internal/z;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_7
    new-instance v0, Lhc/y1;

    invoke-direct {v0, v6, v7, v10}, Lhc/y1;-><init>(Lhc/i2;Lhc/z1;I)V

    iget-object v1, v8, Lec/g;->i:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lhc/y1;

    invoke-direct {v0, v6, v7, v9}, Lhc/y1;-><init>(Lhc/i2;Lhc/z1;I)V

    iget-object v1, v8, Lec/g;->e:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/android/systemui/shared/rotation/b;

    invoke-direct {v0, v9, v6}, Lcom/android/systemui/shared/rotation/b;-><init>(ILjava/lang/Object;)V

    iget-object v1, v8, Lec/g;->h:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 3

    const-string p2, "parent"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lec/g;->k:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    const v1, 0x7f0d013f

    const/4 v2, 0x0

    invoke-static {p2, v1, p1, v2, v0}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lec/g;

    const-string p2, "inflate(\n            Lay\u2026          false\n        )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhc/i2;->e:Lhc/m2;

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    new-instance p0, Lhc/z1;

    invoke-direct {p0, p1}, Lhc/z1;-><init>(Lec/g;)V

    return-object p0
.end method
