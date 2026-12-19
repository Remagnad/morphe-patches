.class public abstract Lhb/i0;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:Landroidx/lifecycle/MutableLiveData;

.field public final B:Landroidx/lifecycle/MutableLiveData;

.field public final C:Landroidx/lifecycle/MutableLiveData;

.field public final D:Landroidx/lifecycle/MutableLiveData;

.field public E:I

.field public F:I

.field public final G:Z

.field public H:Lcb/h;

.field public I:Lcom/honeyspace/sdk/source/entity/IconStyle;

.field public final J:Landroidx/lifecycle/MutableLiveData;

.field public final K:Landroidx/lifecycle/MutableLiveData;

.field public L:I

.field public M:Z

.field public N:Z

.field public O:Lcom/honeyspace/sdk/HoneyState;

.field public P:I

.field public final Q:Landroidx/databinding/ObservableArrayList;

.field public final R:Landroidx/databinding/ObservableArrayList;

.field public S:Leb/g2;

.field public T:Lhb/a;

.field public final U:Ljava/util/ArrayList;

.field public final V:Ljava/util/ArrayList;

.field public W:I

.field public X:Lcom/honeyspace/ui/common/drag/DragInfo;

.field public final Y:Ljava/util/ArrayList;

.field public Z:Ljava/lang/String;

.field public a0:Lum/e;

.field public b0:Lum/c;

.field public c0:I

.field public d0:Z

.field public final e:Landroid/content/Context;

.field public final e0:Landroidx/lifecycle/MutableLiveData;

.field public final f0:Landroidx/lifecycle/MutableLiveData;

.field public g0:Lcom/honeyspace/sdk/source/entity/PendingItem;

.field public final h:Ljava/lang/String;

.field public h0:Lum/c;

.field public i:I

.field public i0:Z

.field public final j:Landroidx/databinding/ObservableArrayList;

.field public j0:Z

.field public final k:Landroidx/databinding/ObservableArrayList;

.field public k0:Z

.field public final l:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public l0:Lum/c;

.field public final m:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public m0:Lum/c;

.field public n:Lum/c;

.field public n0:Z

.field public o:Lum/c;

.field public o0:Z

.field public final p:Ljava/util/ArrayList;

.field public p0:Lum/c;

.field public q:I

.field public q0:Lum/a;

.field public r:I

.field public r0:Lum/a;

.field public s:Lum/f;

.field public s0:Lum/a;

.field public t:Lum/a;

.field public t0:Lkotlinx/coroutines/Job;

.field public final u:Landroidx/lifecycle/MutableLiveData;

.field public u0:Z

.field public final v:Landroidx/lifecycle/MutableLiveData;

.field public v0:Lum/a;

.field public final w:Landroidx/lifecycle/MutableLiveData;

.field public final x:Landroidx/lifecycle/MutableLiveData;

.field public y:F

.field public z:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    iput-object p1, p0, Lhb/i0;->e:Landroid/content/Context;

    const-string p1, "AbsFolderViewModel"

    iput-object p1, p0, Lhb/i0;->h:Ljava/lang/String;

    new-instance p1, Landroidx/databinding/ObservableArrayList;

    invoke-direct {p1}, Landroidx/databinding/ObservableArrayList;-><init>()V

    iput-object p1, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    iput-object p1, p0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lhb/i0;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p1, p0, Lhb/i0;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lhb/i0;->p:Ljava/util/ArrayList;

    const/4 p1, -0x1

    iput p1, p0, Lhb/i0;->q:I

    sget-object v0, Lq/b;->j:Lq/b;

    iput-object v0, p0, Lhb/i0;->s:Lum/f;

    sget-object v0, Lf9/y1;->y:Lf9/y1;

    iput-object v0, p0, Lhb/i0;->t:Lum/a;

    new-instance v0, Landroidx/lifecycle/MutableLiveData;

    const-string v1, ""

    invoke-direct {v0, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lhb/i0;->u:Landroidx/lifecycle/MutableLiveData;

    iput-object v0, p0, Lhb/i0;->v:Landroidx/lifecycle/MutableLiveData;

    new-instance v0, Landroidx/lifecycle/MutableLiveData;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-direct {v0, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lhb/i0;->w:Landroidx/lifecycle/MutableLiveData;

    iput-object v0, p0, Lhb/i0;->x:Landroidx/lifecycle/MutableLiveData;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lhb/i0;->y:F

    new-instance v3, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v3, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v3, p0, Lhb/i0;->A:Landroidx/lifecycle/MutableLiveData;

    iput-object v3, p0, Lhb/i0;->B:Landroidx/lifecycle/MutableLiveData;

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {v2, v0}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v2, p0, Lhb/i0;->C:Landroidx/lifecycle/MutableLiveData;

    iput-object v2, p0, Lhb/i0;->D:Landroidx/lifecycle/MutableLiveData;

    const/4 v0, 0x3

    iput v0, p0, Lhb/i0;->E:I

    const/4 v0, 0x4

    iput v0, p0, Lhb/i0;->F:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lhb/i0;->G:Z

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v2, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v2, p0, Lhb/i0;->J:Landroidx/lifecycle/MutableLiveData;

    iput-object v2, p0, Lhb/i0;->K:Landroidx/lifecycle/MutableLiveData;

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    iput-object v1, p0, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    new-instance v1, Landroidx/databinding/ObservableArrayList;

    invoke-direct {v1}, Landroidx/databinding/ObservableArrayList;-><init>()V

    iput-object v1, p0, Lhb/i0;->Q:Landroidx/databinding/ObservableArrayList;

    iput-object v1, p0, Lhb/i0;->R:Landroidx/databinding/ObservableArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lhb/i0;->U:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lhb/i0;->V:Ljava/util/ArrayList;

    iput p1, p0, Lhb/i0;->W:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lhb/i0;->Y:Ljava/util/ArrayList;

    sget-object v1, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->CUSTOM_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lhb/i0;->Z:Ljava/lang/String;

    sget-object v1, Lg1/r;->m:Lg1/r;

    iput-object v1, p0, Lhb/i0;->a0:Lum/e;

    sget-object v1, Lfa/d;->v:Lfa/d;

    iput-object v1, p0, Lhb/i0;->b0:Lum/c;

    iput p1, p0, Lhb/i0;->c0:I

    new-instance p1, Landroidx/lifecycle/MutableLiveData;

    new-instance v1, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;-><init>(ZZ)V

    invoke-direct {p1, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lhb/i0;->e0:Landroidx/lifecycle/MutableLiveData;

    new-instance p1, Landroidx/lifecycle/MutableLiveData;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {p1, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lhb/i0;->f0:Landroidx/lifecycle/MutableLiveData;

    sget-object p1, Lfa/d;->w:Lfa/d;

    iput-object p1, p0, Lhb/i0;->l0:Lum/c;

    sget-object p1, Lfa/d;->t:Lfa/d;

    iput-object p1, p0, Lhb/i0;->m0:Lum/c;

    iput-boolean v0, p0, Lhb/i0;->n0:Z

    sget-object p1, Lfa/d;->s:Lfa/d;

    iput-object p1, p0, Lhb/i0;->p0:Lum/c;

    sget-object p1, Lf9/y1;->w:Lf9/y1;

    iput-object p1, p0, Lhb/i0;->q0:Lum/a;

    sget-object p1, Lf9/y1;->v:Lf9/y1;

    iput-object p1, p0, Lhb/i0;->r0:Lum/a;

    sget-object p1, Lf9/y1;->x:Lf9/y1;

    iput-object p1, p0, Lhb/i0;->s0:Lum/a;

    return-void
.end method

.method public static M0(Landroid/view/View;Landroid/graphics/PointF;)Z
    .locals 5

    if-eqz p0, :cond_0

    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    add-float/2addr v4, p0

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget p0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, p0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static Z0(Lhb/i0;Ljava/util/List;)V
    .locals 5

    invoke-virtual {p0}, Lhb/i0;->s0()Z

    move-result v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "removedList"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "notifyItemsRemoved: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v1, p0, Lhb/i0;->d0:Z

    if-nez v1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lhb/i0;->c1(Z)V

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lhb/i0;->Y:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lhb/b;

    new-instance v3, Leb/g0;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4, v4}, Leb/g0;-><init>(Lhb/i0;ZI)V

    check-cast v2, Leb/j;

    invoke-virtual {v2, p1, v0, v3}, Leb/j;->b(Ljava/util/List;ZLum/a;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static final a(Lhb/i0;)V
    .locals 6

    iget-object v0, p0, Lhb/i0;->p:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "addPendingItemToLast: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getIconItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iget-object v4, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-static {v4, v3}, Lhb/i0;->x(Landroidx/databinding/ObservableArrayList;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0, v2}, Lhb/i0;->f(Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public static final b(Lhb/i0;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Lhb/e;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lhb/e;

    iget v3, v2, Lhb/e;->n:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lhb/e;->n:I

    goto :goto_0

    :cond_0
    new-instance v2, Lhb/e;

    invoke-direct {v2, v0, v1}, Lhb/e;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v9, v2

    iget-object v1, v9, Lhb/e;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    iget v3, v9, Lhb/e;->n:I

    sget-object v12, Lmm/n;->a:Lmm/n;

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-eqz v3, :cond_2

    if-ne v3, v13, :cond_1

    iget v0, v9, Lhb/e;->k:I

    iget-object v2, v9, Lhb/e;->j:Lhb/i0;

    iget-object v3, v9, Lhb/e;->i:Ljava/lang/String;

    iget-object v4, v9, Lhb/e;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v5, v9, Lhb/e;->e:Lhb/i0;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move v15, v0

    move-object v0, v2

    goto/16 :goto_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->l0()Lcom/honeyspace/ui/common/model/StkOperator;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/common/model/StkOperator;->isStk(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    goto/16 :goto_3

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lhb/i0;->l0()Lcom/honeyspace/ui/common/model/StkOperator;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/common/model/StkOperator;->restoreStkPosition(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    if-nez v4, :cond_4

    move v4, v13

    goto :goto_1

    :cond_4
    move v4, v14

    :goto_1
    if-eqz v4, :cond_5

    goto/16 :goto_3

    :cond_5
    aget-object v4, v3, v14

    aget-object v5, v3, v13

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x4

    aget-object v3, v3, v6

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    iget v3, v0, Lhb/i0;->i:I

    if-eq v5, v3, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lhb/i0;->A()Lcom/honeyspace/ui/common/model/AppItemCreator;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v4

    invoke-interface {v4}, Ldb/a;->e()I

    move-result v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v10, 0x18

    const/4 v11, 0x0

    iput-object v0, v9, Lhb/e;->e:Lhb/i0;

    move-object/from16 v6, p1

    iput-object v6, v9, Lhb/e;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v1, v9, Lhb/e;->i:Ljava/lang/String;

    iput-object v0, v9, Lhb/e;->j:Lhb/i0;

    iput v15, v9, Lhb/e;->k:I

    iput v13, v9, Lhb/e;->n:I

    invoke-static/range {v3 .. v11}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_7

    goto :goto_4

    :cond_7
    move-object/from16 v4, p1

    move-object v5, v0

    move-object/from16 v16, v3

    move-object v3, v1

    move-object/from16 v1, v16

    :goto_2
    check-cast v1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {v0, v15, v1, v13, v13}, Lhb/i0;->l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;

    move-result-object v0

    if-nez v0, :cond_8

    goto :goto_3

    :cond_8
    invoke-virtual {v5}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "add STK item "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5, v0, v13}, Lhb/i0;->e(Lcb/n;Z)V

    invoke-virtual {v5, v15, v13}, Lhb/i0;->m1(IZ)V

    invoke-virtual {v5, v0}, Lhb/i0;->X0(Lcb/n;)V

    invoke-virtual {v5, v14}, Lhb/i0;->Y0(Z)V

    invoke-virtual {v5}, Lhb/i0;->l0()Lcom/honeyspace/ui/common/model/StkOperator;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/model/StkOperator;->clearStkPref(Ljava/lang/String;)V

    :cond_9
    :goto_3
    move-object v2, v12

    :goto_4
    return-object v2
.end method

.method public static final c(Lhb/i0;Lcb/n;)I
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result p0

    :goto_0
    return p0
.end method

.method public static final d(Lhb/i0;)V
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    const/4 v1, 0x2

    const-wide/16 v2, 0x64

    invoke-static {p0, v2, v3, v0, v1}, Lhb/i0;->v1(Lhb/i0;JZI)V

    return-void
.end method

.method public static synthetic j0(Lhb/i0;)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p0, v0}, Lhb/i0;->i0(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic t1(Lhb/i0;IZI)Z
    .locals 1

    and-int/lit8 p3, p3, 0x4

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    move p3, v0

    :goto_0
    invoke-virtual {p0, p1, p2, p3, v0}, Lhb/i0;->s1(IZZZ)Z

    move-result p0

    return p0
.end method

.method public static v1(Lhb/i0;JZI)V
    .locals 11

    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_0

    const-wide/16 p1, 0x0

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p4, 0x2

    if-eqz p1, :cond_1

    const/4 p3, 0x0

    :cond_1
    move v4, p3

    iget-object p1, p0, Lhb/i0;->t0:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "updateIcon "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lhb/h0;

    const/4 v5, 0x0

    move-object v0, v8

    move-object v3, p0

    invoke-direct/range {v0 .. v5}, Lhb/h0;-><init>(JLhb/i0;ZLkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    move-object v5, p1

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic w0(Lhb/i0;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lhb/i0;->v0(Lcom/honeyspace/sdk/HoneyState;Z)V

    return-void
.end method

.method public static x(Landroidx/databinding/ObservableArrayList;Ljava/util/List;)Ljava/util/ArrayList;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcb/n;

    invoke-virtual {v2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static synthetic z0(Lhb/i0;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lhb/l;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lhb/l;

    iget v4, v3, Lhb/l;->k:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lhb/l;->k:I

    goto :goto_0

    :cond_0
    new-instance v3, Lhb/l;

    invoke-direct {v3, v0, v2}, Lhb/l;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v13, v3

    iget-object v2, v13, Lhb/l;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v13, Lhb/l;->k:I

    sget-object v5, Lnm/o;->e:Lnm/o;

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x3

    if-eqz v4, :cond_4

    if-eq v4, v7, :cond_3

    if-eq v4, v6, :cond_2

    if-ne v4, v8, :cond_1

    iget-object v0, v13, Lhb/l;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iget-object v1, v13, Lhb/l;->e:Lhb/i0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v16, v1

    move-object v1, v0

    move-object/from16 v0, v16

    goto/16 :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v13, Lhb/l;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iget-object v1, v13, Lhb/l;->e:Lhb/i0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v16, v1

    move-object v1, v0

    move-object/from16 v0, v16

    goto/16 :goto_3

    :cond_3
    iget-object v0, v13, Lhb/l;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iget-object v1, v13, Lhb/l;->e:Lhb/i0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v16, v1

    move-object v1, v0

    move-object/from16 v0, v16

    goto :goto_1

    :cond_4
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    if-eqz v2, :cond_5

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v2

    iget-object v3, v0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    new-instance v4, Lhb/g;

    const/4 v5, 0x5

    invoke-direct {v4, v5, v0}, Lhb/g;-><init>(ILhb/i0;)V

    invoke-virtual {v2, v3, v1, v4}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageRemoved(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;Lum/c;)V

    iget-object v0, v0, Lhb/i0;->p0:Lum/c;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_5

    :cond_5
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    const/4 v4, 0x0

    if-eqz v2, :cond_7

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v2

    iget-object v5, v0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    new-instance v9, Ln8/b;

    invoke-direct {v9, v8, v0}, Ln8/b;-><init>(ILjava/lang/Object;)V

    sget-object v8, Lfa/d;->u:Lfa/d;

    new-instance v10, Lhb/m;

    invoke-direct {v10, v4}, Lhb/m;-><init>(Lkotlin/coroutines/Continuation;)V

    iput-object v0, v13, Lhb/l;->e:Lhb/i0;

    iput-object v1, v13, Lhb/l;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iput v7, v13, Lhb/l;->k:I

    move-object v4, v2

    move-object v7, v9

    move-object v9, v10

    move-object v10, v13

    invoke-virtual/range {v4 .. v10}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageAdded(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;Lum/e;Lum/c;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_6

    return-object v3

    :cond_6
    :goto_1
    iget-object v0, v0, Lhb/i0;->p0:Lum/c;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_5

    :cond_7
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    if-eqz v2, :cond_a

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v2

    iget-object v5, v0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->P0()Z

    move-result v10

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->k0()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v11

    invoke-virtual {v11}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v11

    if-eqz v11, :cond_8

    new-instance v11, Lhb/n;

    invoke-direct {v11, v0, v4}, Lhb/n;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    goto :goto_2

    :cond_8
    move-object v11, v4

    :goto_2
    new-instance v12, Lhb/i;

    invoke-direct {v12, v0, v1, v7}, Lhb/i;-><init>(Lhb/i0;Lcom/honeyspace/sdk/source/entity/PackageOperation;I)V

    new-instance v14, Lhb/i;

    invoke-direct {v14, v0, v1, v6}, Lhb/i;-><init>(Lhb/i0;Lcom/honeyspace/sdk/source/entity/PackageOperation;I)V

    new-instance v15, Lhb/i;

    invoke-direct {v15, v0, v1, v8}, Lhb/i;-><init>(Lhb/i0;Lcom/honeyspace/sdk/source/entity/PackageOperation;I)V

    new-instance v8, Lhb/i;

    const/4 v4, 0x0

    invoke-direct {v8, v0, v1, v4}, Lhb/i;-><init>(Lhb/i0;Lcom/honeyspace/sdk/source/entity/PackageOperation;I)V

    iput-object v0, v13, Lhb/l;->e:Lhb/i0;

    iput-object v1, v13, Lhb/l;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iput v6, v13, Lhb/l;->k:I

    move-object v4, v2

    move-object v6, v9

    move v7, v10

    move-object v2, v8

    move-object v8, v11

    move-object v9, v12

    move-object v10, v14

    move-object v11, v15

    move-object v12, v2

    invoke-virtual/range {v4 .. v13}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageChanged(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;ZLum/e;Lum/c;Lum/c;Lum/c;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_9

    return-object v3

    :cond_9
    :goto_3
    iget-object v0, v0, Lhb/i0;->p0:Lum/c;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_5

    :cond_a
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    if-eqz v2, :cond_d

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v2

    iget-object v4, v0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    new-instance v9, Lhb/g;

    invoke-direct {v9, v7, v0}, Lhb/g;-><init>(ILhb/i0;)V

    iput-object v0, v13, Lhb/l;->e:Lhb/i0;

    iput-object v1, v13, Lhb/l;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iput v8, v13, Lhb/l;->k:I

    invoke-virtual {v2, v4, v6, v9, v13}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageAvailable(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_b

    return-object v3

    :cond_b
    :goto_4
    iget-object v0, v0, Lhb/i0;->p0:Lum/c;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->getPackageNames()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_c

    invoke-static {v1}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    :cond_c
    invoke-interface {v0, v5}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_5

    :cond_d
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;

    if-eqz v2, :cond_f

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v2

    iget-object v3, v0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;

    new-instance v4, Lhb/g;

    invoke-direct {v4, v6, v0}, Lhb/g;-><init>(ILhb/i0;)V

    invoke-virtual {v2, v3, v1, v4}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageUnavailable(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;Lum/c;)V

    iget-object v0, v0, Lhb/i0;->p0:Lum/c;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->getPackageNames()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_e

    invoke-static {v1}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    :cond_e
    invoke-interface {v0, v5}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_f
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    if-eqz v2, :cond_10

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v2

    iget-object v3, v0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    new-instance v4, Lhb/g;

    invoke-direct {v4, v8, v0}, Lhb/g;-><init>(ILhb/i0;)V

    invoke-virtual {v2, v3, v1, v4}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageSuspended(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;Lum/c;)V

    iget-object v0, v0, Lhb/i0;->p0:Lum/c;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->getPackageNames()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_10
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;

    if-eqz v2, :cond_11

    iget-object v2, v0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    invoke-static {v2}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->N()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v6

    const/4 v7, 0x0

    new-instance v8, Lhb/k;

    invoke-direct {v8, v0, v2, v1, v4}, Lhb/k;-><init>(Lhb/i0;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_5

    :cond_11
    invoke-virtual/range {p0 .. p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_5
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method


# virtual methods
.method public abstract A()Lcom/honeyspace/ui/common/model/AppItemCreator;
.end method

.method public final A0()V
    .locals 3

    invoke-virtual {p0}, Lhb/i0;->p0()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lhb/i0;->h0()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGridForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v2, Lhb/o;

    invoke-direct {v2, p0, v1}, Lhb/o;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lhb/i0;->h0()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v2, Lhb/q;

    invoke-direct {v2, p0, v1}, Lhb/q;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v0

    invoke-interface {v0}, Ldb/a;->getPackageUpdateEvent()Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v2, Lhb/r;

    invoke-direct {v2, p0, v1}, Lhb/r;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public B()Landroid/graphics/drawable/Drawable;
    .locals 1

    invoke-virtual {p0}, Lhb/i0;->K0()Z

    move-result v0

    iget-object p0, p0, Lhb/i0;->e:Landroid/content/Context;

    if-eqz v0, :cond_0

    const v0, 0x7f08011a

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    const v0, 0x7f080119

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public B0()V
    .locals 6

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lhb/p;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lhb/p;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public abstract C()Lcom/honeyspace/sdk/BackgroundUtils;
.end method

.method public C0(Ljava/lang/String;)V
    .locals 0

    const-string p0, "closeFolderBy"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final D()Z
    .locals 4

    iget v0, p0, Lhb/i0;->q:I

    invoke-static {v0}, Lr0/a;->f(I)D

    move-result-wide v0

    const-wide v2, 0x3fd3333340000000L    # 0.30000001192092896

    cmpg-double v0, v0, v2

    const/4 v1, 0x0

    if-gez v0, :cond_0

    iget p0, p0, Lhb/i0;->q:I

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result p0

    int-to-float p0, p0

    const v0, 0x3f19999a    # 0.6f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public D0(Z)V
    .locals 0

    return-void
.end method

.method public final E()Z
    .locals 1

    invoke-virtual {p0}, Lhb/i0;->K()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    iget p0, p0, Lhb/i0;->P:I

    if-eqz p0, :cond_0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public E0(IZ)V
    .locals 0

    return-void
.end method

.method public final F()Z
    .locals 1

    iget-object p0, p0, Lhb/i0;->Z:Ljava/lang/String;

    sget-object v0, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->CUSTOM_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public F0(Lhb/y0;)V
    .locals 0

    return-void
.end method

.method public final G(Ljava/util/Map;)Ljava/util/List;
    .locals 5

    if-nez p1, :cond_0

    iget-object p1, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p0, p1}, Lhb/i0;->i0(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0}, Lhb/i0;->P0()Z

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v2, v3, v4}, Lhb/i0;->l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v0}, Lhb/i0;->i0(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public G0(IJ)V
    .locals 0

    return-void
.end method

.method public final H()Lum/c;
    .locals 0

    iget-object p0, p0, Lhb/i0;->p0:Lum/c;

    return-object p0
.end method

.method public H0(J)V
    .locals 0

    return-void
.end method

.method public I(Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;)Landroid/content/ClipData;
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lhb/i0;->P()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_0

    check-cast p2, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p2

    const-string v0, "iconsize"

    invoke-virtual {p0, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p2, "id"

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    invoke-virtual {p0, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "className"

    invoke-virtual {p0, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "packageName"

    invoke-virtual {p0, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result p1

    const-string p2, "user"

    invoke-virtual {p0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_0
    new-instance p1, Landroid/content/ClipData;

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "text/plain"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/content/ClipData$Item;

    invoke-direct {v1, p0}, Landroid/content/ClipData$Item;-><init>(Landroid/content/Intent;)V

    invoke-direct {p1, p2, v0, v1}, Landroid/content/ClipData;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;Landroid/content/ClipData$Item;)V

    return-object p1

    :cond_1
    new-instance p0, Landroid/content/ClipData;

    const-string p1, ""

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p2

    new-instance v0, Landroid/content/ClipData$Item;

    invoke-direct {v0, p1}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;)V

    invoke-direct {p0, p1, p2, v0}, Landroid/content/ClipData;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;Landroid/content/ClipData$Item;)V

    return-object p0
.end method

.method public final I0(Z)V
    .locals 7

    iget-object v0, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcb/n;

    invoke-virtual {v0}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "invokeRemoveCallback animate: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " remainItem: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lhb/i0;->T:Lhb/a;

    if-eqz v1, :cond_5

    new-instance v2, Li1/a;

    const/16 v5, 0xf

    invoke-direct {v2, v5, p0, v0}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    check-cast v1, Leb/o0;

    invoke-virtual {v1}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "destroyIcon animate: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " item: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, v1, Leb/o0;->n:Lbb/g;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz p0, :cond_1

    invoke-virtual {p0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    if-eqz p1, :cond_2

    iget-object p0, v1, Leb/o0;->n:Lbb/g;

    if-eqz p0, :cond_3

    iget-object p0, p0, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz p0, :cond_3

    invoke-virtual {p0, v0, v2}, Lcom/honeyspace/ui/common/iconview/FolderIconView;->startDestroyAnim(Lcom/honeyspace/sdk/source/entity/IconItem;Lum/a;)V

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Li1/a;->invoke()Ljava/lang/Object;

    :cond_3
    :goto_1
    invoke-virtual {v1}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object p0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->n:I

    invoke-virtual {v1}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    iget p1, p1, Lhb/i0;->i:I

    if-ne p0, p1, :cond_4

    invoke-virtual {v1}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->c()V

    :cond_4
    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {v1}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    iget-boolean p0, p0, Lhb/i0;->j0:Z

    if-eqz p0, :cond_5

    invoke-virtual {v1}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object p0

    invoke-virtual {v1}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {v1}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->i:I

    invoke-virtual {v1}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->P0()Z

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->d(Landroid/content/Context;IZ)V

    :cond_5
    return-void
.end method

.method public abstract J()Lcom/honeyspace/ui/common/drag/ClipDataHelper;
.end method

.method public final J0(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    iget-object p0, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcb/n;

    invoke-virtual {v1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public abstract K()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
.end method

.method public final K0()Z
    .locals 1

    invoke-virtual {p0}, Lhb/i0;->C()Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/BackgroundUtils;->isDimOnly()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lhb/i0;->C()Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;->FolderSetting:Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/BackgroundUtils;->useDimForBlur(Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final L()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lhb/i0;->e:Landroid/content/Context;

    return-object p0
.end method

.method public final L0()Z
    .locals 0

    invoke-virtual {p0}, Lhb/i0;->P()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public abstract M()Lcom/honeyspace/common/utils/CoverSyncHelper;
.end method

.method public abstract N()Lkotlinx/coroutines/CoroutineDispatcher;
.end method

.method public final N0()Z
    .locals 0

    iget-object p0, p0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public abstract O()Lcom/honeyspace/sdk/source/DeviceStatusSource;
.end method

.method public O0()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public abstract P()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;
.end method

.method public final P0()Z
    .locals 1

    iget-object p0, p0, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public Q()Z
    .locals 0

    iget-boolean p0, p0, Lhb/i0;->M:Z

    return p0
.end method

.method public final Q0()Z
    .locals 2

    invoke-virtual {p0}, Lhb/i0;->X()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    const-string v0, "IsNewDex"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method public abstract R()Ldb/a;
.end method

.method public final R0()Z
    .locals 1

    invoke-virtual {p0}, Lhb/i0;->Q0()Z

    move-result v0

    if-eqz v0, :cond_1

    iget p0, p0, Lhb/i0;->P:I

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const/4 v0, 0x7

    if-ne p0, v0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public abstract S()Lcom/honeyspace/ui/common/model/FolderStyle;
.end method

.method public final S0()Z
    .locals 1

    iget p0, p0, Lhb/i0;->P:I

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public abstract T()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
.end method

.method public final T0()Ljava/lang/Boolean;
    .locals 0

    invoke-virtual {p0}, Lhb/i0;->Y()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemController;->getActivityData()Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->semIsResumed()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public abstract U()Lcom/honeyspace/sdk/HoneyActionController;
.end method

.method public U0(IZZ)V
    .locals 3

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "loadItems: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lhb/i0;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Landroidx/databinding/ObservableArrayList;->clear()V

    if-eqz p3, :cond_0

    invoke-virtual {p0}, Lhb/i0;->N()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p3

    goto :goto_0

    :cond_0
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p3

    :goto_0
    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v0

    invoke-interface {v0, p1}, Ldb/a;->get(I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v1, Lhb/u;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p0, p2, v2}, Lhb/u;-><init>(ILhb/i0;ZLkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public abstract V()Lcom/honeyspace/sdk/database/HoneyDataSource;
.end method

.method public final V0(Lcom/honeyspace/ui/common/iconview/IconView;I)V
    .locals 6

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lhb/i0;->F()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "moveItemByRank rank: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcb/n;

    invoke-virtual {v4}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v5

    if-ne v4, v5, :cond_2

    move v4, v3

    goto :goto_0

    :cond_2
    move v4, v2

    :goto_0
    if-eqz v4, :cond_1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    check-cast v1, Lcb/n;

    if-eqz v1, :cond_7

    iget-object p1, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    sub-int/2addr v0, v3

    if-le p2, v0, :cond_4

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    move-result p2

    sub-int/2addr p2, v3

    :cond_4
    invoke-virtual {v1}, Lcb/n;->e()I

    move-result v0

    if-ne p2, v0, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {p1, v1}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lhb/i0;->Y:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhb/b;

    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    new-instance v5, Lhb/t;

    invoke-direct {v5, v3, p0}, Lhb/t;-><init>(ILhb/i0;)V

    check-cast v0, Leb/j;

    invoke-virtual {v0, v4, v2, v5}, Leb/j;->b(Ljava/util/List;ZLum/a;)V

    goto :goto_2

    :cond_6
    invoke-virtual {v1, p2}, Lcb/n;->i(I)V

    invoke-virtual {p0, v1, v2}, Lhb/i0;->e(Lcb/n;Z)V

    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object p1

    iget v0, p0, Lhb/i0;->i:I

    invoke-interface {p1, v1, v0}, Ldb/a;->b(Lcb/n;I)V

    invoke-virtual {p0, p2, v2}, Lhb/i0;->m1(IZ)V

    invoke-virtual {p0, v1}, Lhb/i0;->X0(Lcb/n;)V

    const-wide/16 p1, 0x0

    const/4 v0, 0x3

    invoke-static {p0, p1, p2, v2, v0}, Lhb/i0;->v1(Lhb/i0;JZI)V

    :cond_7
    :goto_3
    return-void
.end method

.method public abstract W()Lcom/honeyspace/sdk/HoneyScreenManager;
.end method

.method public final W0(Landroid/view/DragEvent;Landroid/view/View;Z)V
    .locals 6

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dropContainer"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    sget-object v3, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lhb/i0;->q1(Landroid/view/DragEvent;)V

    :cond_1
    iget-object v0, p0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_3

    iget-object p0, p0, Lhb/i0;->S:Leb/g2;

    if-eqz p0, :cond_3

    iget-object p0, p0, Leb/g2;->a:Leb/m2;

    iget-object v3, p0, Leb/m2;->e:Lhb/i0;

    invoke-virtual {v3}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onDrop "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, p0, Leb/m2;->h:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    if-eqz v3, :cond_3

    const/4 v4, 0x2

    new-array v4, v4, [I

    invoke-virtual {p2, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result p2

    aget v2, v4, v2

    int-to-float v2, v2

    add-float/2addr p2, v2

    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result p1

    aget v1, v4, v1

    int-to-float v1, v1

    add-float/2addr p1, v1

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object p0, p0, Leb/m2;->r:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v1, v2, :cond_2

    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Leb/e2;

    :goto_1
    if-eqz p0, :cond_3

    iget-object p0, p0, Leb/e2;->e:Lbb/i;

    if-eqz p0, :cond_3

    iget-object p0, p0, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    if-eqz p0, :cond_3

    invoke-virtual {p0, v0, p2, p1, p3}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->e(Lcom/honeyspace/ui/common/drag/DragInfo;FFZ)Lmm/n;

    :cond_3
    return-void
.end method

.method public abstract X()Lcom/honeyspace/sdk/HoneySharedData;
.end method

.method public final X0(Lcb/n;)V
    .locals 3

    iget-object p0, p0, Lhb/i0;->Y:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhb/b;

    check-cast v0, Leb/j;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Leb/j;->a(Lcb/n;ZZ)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public abstract Y()Lcom/honeyspace/sdk/HoneySystemController;
.end method

.method public final Y0(Z)V
    .locals 6

    iget-object p0, p0, Lhb/i0;->Y:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhb/b;

    check-cast v0, Leb/j;

    iget v1, v0, Leb/j;->a:I

    iget-object v0, v0, Leb/j;->b:Lcom/honeyspace/common/log/LogTag;

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast v0, Leb/o0;

    invoke-virtual {v0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget-object v2, v1, Lhb/i0;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "itemChanged refreshData loading: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, v1, Lhb/i0;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Leb/i;

    invoke-direct {v2, v0, v1, p1}, Leb/i;-><init>(Leb/o0;Lhb/i0;Z)V

    iput-object v2, v1, Lhb/i0;->n:Lum/c;

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Leb/o0;->v(Z)V

    goto :goto_0

    :goto_1
    check-cast v0, Leb/m2;

    iget-object v1, v0, Leb/m2;->t:Landroid/animation/AnimatorSet;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    goto :goto_2

    :cond_1
    const/4 v2, 0x0

    :goto_2
    if-eqz v2, :cond_2

    iget-object v1, v0, Leb/m2;->e:Lhb/i0;

    invoke-virtual {v1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "icon remove anim is running "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_2
    invoke-virtual {v0}, Leb/m2;->t()V

    goto/16 :goto_0

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public abstract Z()Lhb/x0;
.end method

.method public final a0()Landroidx/databinding/ObservableArrayList;
    .locals 0

    iget-object p0, p0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    return-object p0
.end method

.method public final a1(Ljava/util/ArrayList;)V
    .locals 0

    iget-object p0, p0, Lhb/i0;->Q:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p0}, Landroidx/databinding/ObservableArrayList;->clear()V

    invoke-virtual {p0, p1}, Landroidx/databinding/ObservableArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0}, Landroidx/databinding/ObservableArrayList;->clear()V

    return-void
.end method

.method public b0()Z
    .locals 0

    invoke-virtual {p0}, Lhb/i0;->e0()Z

    move-result p0

    return p0
.end method

.method public final b1(I)V
    .locals 1

    iget-object v0, p0, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setTextColor(I)V

    :goto_0
    iget-object p0, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcb/n;

    invoke-virtual {v0}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setTextColor(I)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final c0()Z
    .locals 1

    invoke-virtual {p0}, Lhb/i0;->T()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getAPP_LOCK_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public final c1(Z)V
    .locals 5

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lhb/i0;->j1(ZZ)V

    iget-object p1, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    move-result v1

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onItemRemoved size: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    move-result p1

    const/4 v1, 0x2

    if-ge p1, v1, :cond_1

    iget-boolean p1, p0, Lhb/i0;->d0:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lhb/i0;->x0()V

    :cond_0
    invoke-virtual {p0, v0}, Lhb/i0;->I0(Z)V

    :cond_1
    return-void
.end method

.method public final d0()Ljava/lang/String;
    .locals 8

    iget v0, p0, Lhb/i0;->i:I

    iget-object v1, p0, Lhb/i0;->v:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    iget v2, p0, Lhb/i0;->q:I

    invoke-virtual {p0}, Lhb/i0;->P0()Z

    move-result v3

    iget-object v4, p0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    iget-object v5, p0, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    iget p0, p0, Lhb/i0;->P:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " [id:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "] [title:"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "] [color:"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "] [home:"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "] [size:"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "] [state:"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "] [container:"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-static {v6, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public d1(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 0

    const-string p0, "item"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final e(Lcb/n;Z)V
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Lcb/n;

    invoke-virtual {v6}, Lcb/n;->e()I

    move-result v6

    invoke-virtual {p1}, Lcb/n;->e()I

    move-result v7

    if-lt v6, v7, :cond_1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    if-eqz v5, :cond_0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcb/n;

    invoke-virtual {v3}, Lcb/n;->e()I

    move-result v4

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Lcb/n;->i(I)V

    if-eqz p2, :cond_3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v1

    iget v3, p0, Lhb/i0;->i:I

    invoke-interface {v1, v3, v0}, Ldb/a;->a(ILjava/util/ArrayList;)V

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "addItem: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_5

    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object p2

    iget p0, p0, Lhb/i0;->i:I

    invoke-interface {p2, p1, p0}, Ldb/a;->g(Lcb/n;I)V

    :cond_5
    return-void
.end method

.method public final e0()Z
    .locals 1

    invoke-virtual {p0}, Lhb/i0;->f0()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget p0, p0, Lhb/i0;->P:I

    const/4 v0, 0x7

    if-eq p0, v0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public abstract e1(ILandroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V
.end method

.method public final f(Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;)V
    .locals 24

    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getIconItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "addItemToLast: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getInsertDb()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->Q0()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->R0()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getFromPicker()Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    move v10, v3

    goto :goto_0

    :cond_1
    const/4 v10, 0x0

    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getIconItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v6

    iget-object v2, v0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v2}, Ljava/util/AbstractCollection;->size()I

    move-result v7

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->P0()Z

    move-result v8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getInsertDb()Z

    move-result v9

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->Z()Lhb/x0;

    move-result-object v5

    invoke-virtual/range {v5 .. v10}, Lhb/x0;->a(Lcom/honeyspace/sdk/source/entity/BaseItem;IZZZ)Lcb/n;

    move-result-object v5

    if-eqz v5, :cond_f

    iget-object v6, v0, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v15

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object v4, v15

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x7fff

    const/16 v23, 0x0

    invoke-static/range {v6 .. v23}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_2
    invoke-virtual/range {p0 .. p0}, Lhb/i0;->F()Z

    move-result v4

    if-nez v4, :cond_c

    iget-boolean v4, v0, Lhb/i0;->d0:Z

    if-eqz v4, :cond_c

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v5}, Lcb/n;->a()Lcb/n;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v4}, Lhb/i0;->i0(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcb/n;

    invoke-virtual {v7}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    invoke-virtual {v5}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v9

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v9

    if-ne v8, v9, :cond_4

    invoke-virtual {v7}, Lcb/n;->e()I

    move-result v7

    invoke-virtual {v5}, Lcb/n;->e()I

    move-result v8

    if-eq v7, v8, :cond_4

    move v7, v3

    goto :goto_1

    :cond_4
    const/4 v7, 0x0

    :goto_1
    if-eqz v7, :cond_3

    goto :goto_2

    :cond_5
    const/4 v6, 0x0

    :goto_2
    check-cast v6, Lcb/n;

    if-eqz v6, :cond_c

    invoke-virtual {v5}, Lcb/n;->e()I

    move-result v4

    invoke-virtual {v6}, Lcb/n;->e()I

    move-result v7

    if-ne v4, v7, :cond_6

    goto/16 :goto_7

    :cond_6
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Lcb/n;->e()I

    move-result v7

    invoke-virtual {v5, v7}, Lcb/n;->i(I)V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_7
    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lcb/n;

    invoke-virtual {v10}, Lcb/n;->e()I

    move-result v10

    invoke-virtual {v6}, Lcb/n;->e()I

    move-result v11

    if-lt v10, v11, :cond_8

    move v10, v3

    goto :goto_4

    :cond_8
    const/4 v10, 0x0

    :goto_4
    if-eqz v10, :cond_7

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_9
    new-instance v6, Lhb/a0;

    const/4 v8, 0x4

    invoke-direct {v6, v8}, Lhb/a0;-><init>(I)V

    invoke-static {v7, v6}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcb/n;

    invoke-virtual {v7}, Lcb/n;->e()I

    move-result v8

    add-int/2addr v8, v3

    invoke-virtual {v7, v8}, Lcb/n;->i(I)V

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "sortAddedItem "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_a
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v3

    if-eqz v1, :cond_c

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v1

    iget v3, v0, Lhb/i0;->i:I

    invoke-interface {v1, v3, v4}, Ldb/a;->a(ILjava/util/ArrayList;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v5}, Lcb/n;->a()Lcb/n;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v3}, Lhb/i0;->i0(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcb/n;

    new-instance v6, Lhb/c;

    invoke-virtual {v4}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    invoke-virtual {v4}, Lcb/n;->e()I

    move-result v8

    invoke-virtual {v4}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x0

    invoke-direct {v6, v4, v7, v9, v8}, Lhb/c;-><init>(Ljava/lang/String;IZI)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_b
    invoke-virtual {v0, v1}, Lhb/i0;->a1(Ljava/util/ArrayList;)V

    :cond_c
    :goto_7
    invoke-virtual {v2, v5}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    iget v1, v0, Lhb/i0;->P:I

    const/4 v2, 0x7

    if-eq v1, v2, :cond_e

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getInsertDb()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v1

    iget v2, v0, Lhb/i0;->i:I

    invoke-interface {v1, v5, v2}, Ldb/a;->g(Lcb/n;I)V

    goto :goto_8

    :cond_d
    invoke-virtual/range {p0 .. p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v1

    iget v2, v0, Lhb/i0;->i:I

    invoke-interface {v1, v5, v2}, Ldb/a;->b(Lcb/n;I)V

    :cond_e
    :goto_8
    move-object/from16 v1, p1

    invoke-virtual {v0, v5, v1}, Lhb/i0;->m(Lcb/n;Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;)V

    goto :goto_9

    :cond_f
    move-object/from16 v1, p1

    :goto_9
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getUpdateIcon()Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lhb/i0;->Y0(Z)V

    :cond_10
    return-void
.end method

.method public f0()Z
    .locals 2

    iget v0, p0, Lhb/i0;->P:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lhb/i0;->S0()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public f1()V
    .locals 0

    return-void
.end method

.method public final g(II)I
    .locals 5

    iget v0, p0, Lhb/i0;->E:I

    iget v1, p0, Lhb/i0;->F:I

    mul-int/2addr v0, v1

    iget-object p0, p0, Lhb/i0;->U:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lhb/c;

    iget v4, v4, Lhb/c;->b:I

    div-int/2addr v4, v0

    if-ne v4, p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_0

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    mul-int/2addr v0, p2

    return v0

    :cond_3
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    move-object v0, p2

    check-cast v0, Lhb/c;

    iget v0, v0, Lhb/c;->b:I

    :cond_5
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lhb/c;

    iget v2, v2, Lhb/c;->b:I

    if-ge v0, v2, :cond_6

    move-object p2, v1

    move v0, v2

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_5

    :goto_2
    check-cast p2, Lhb/c;

    iget p0, p2, Lhb/c;->b:I

    if-le p1, p0, :cond_7

    add-int/2addr p0, v3

    if-eq p1, p0, :cond_7

    return p0

    :cond_7
    return p1

    :cond_8
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public abstract g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;
.end method

.method public abstract g1(Landroid/view/View;)V
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhb/i0;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final h()V
    .locals 6

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cancelDrag: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lhb/i0;->V:Ljava/util/ArrayList;

    new-instance v1, Lk0/i;

    const/16 v2, 0x16

    invoke-direct {v1, v2}, Lk0/i;-><init>(I)V

    invoke-static {v0, v1}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcb/n;

    invoke-virtual {p0, v2, v3}, Lhb/i0;->e(Lcb/n;Z)V

    invoke-virtual {v2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "cancelDrag restore item: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p0}, Lhb/i0;->t()V

    invoke-virtual {p0, v3}, Lhb/i0;->Y0(Z)V

    invoke-virtual {p0}, Lhb/i0;->n1()V

    return-void
.end method

.method public abstract h0()Lcom/honeyspace/sdk/source/PreferenceDataSource;
.end method

.method public final h1(I)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lhb/i0;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Lhb/x;

    invoke-direct {p1, p0}, Lhb/x;-><init>(Lhb/i0;)V

    iput-object p1, p0, Lhb/i0;->v0:Lum/a;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lhb/i0;->i1()V

    :cond_1
    :goto_0
    return-void
.end method

.method public final i(Landroid/view/DragEvent;)V
    .locals 3

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cancelDragOnDrop: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lhb/i0;->k(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cancelDragOnDrop dragged not from folder: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getCancelCallback()Lum/c;

    move-result-object p0

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_0
    invoke-virtual {p0}, Lhb/i0;->h()V

    return-void
.end method

.method public final i0(Ljava/util/List;)Ljava/util/List;
    .locals 5

    const-string v0, "items"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lhb/i0;->Z:Ljava/lang/String;

    sget-object v1, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->CUSTOM_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p0, Lk0/i;

    const/16 v0, 0x1c

    invoke-direct {p0, v0}, Lk0/i;-><init>(I)V

    invoke-static {p1, p0}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcb/n;

    invoke-virtual {v1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-virtual {v1}, Lcb/n;->e()I

    move-result v4

    invoke-virtual {v1}, Lcb/n;->g()Z

    move-result v1

    invoke-virtual {p0, v4, v3, v1, v2}, Lhb/i0;->l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/honeyspace/ui/common/util/TitleComparator;->INSTANCE:Lcom/honeyspace/ui/common/util/TitleComparator;

    new-instance v1, Lma/a0;

    const/4 v3, 0x2

    invoke-direct {v1, p1, v3}, Lma/a0;-><init>(Ljava/util/Comparator;I)V

    new-instance p1, Lma/a0;

    const/4 v4, 0x3

    invoke-direct {p1, v1, v4}, Lma/a0;-><init>(Ljava/util/Comparator;I)V

    new-instance v1, Lma/z;

    invoke-direct {v1, p1, p0, v3}, Lma/z;-><init>(Ljava/util/Comparator;Ljava/lang/Object;I)V

    new-instance p0, Lma/a0;

    const/4 p1, 0x4

    invoke-direct {p0, v1, p1}, Lma/a0;-><init>(Ljava/util/Comparator;I)V

    invoke-static {v0, p0}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    add-int/lit8 v1, v2, 0x1

    if-ltz v2, :cond_3

    check-cast p1, Lcb/n;

    invoke-virtual {p1, v2}, Lcb/n;->i(I)V

    move v2, v1

    goto :goto_1

    :cond_3
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_4
    new-instance p0, Lk0/i;

    const/16 p1, 0x1d

    invoke-direct {p0, p1}, Lk0/i;-><init>(I)V

    invoke-static {v0, p0}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final i1()V
    .locals 9

    iget-object v0, p0, Lhb/i0;->r0:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object v1, p0, Lhb/i0;->s0:Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iget-object v2, p0, Lhb/i0;->q0:Lum/a;

    invoke-interface {v2}, Lum/a;->invoke()Ljava/lang/Object;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lhb/z;

    const/4 v2, 0x0

    invoke-direct {v6, p0, v2, v1, v0}, Lhb/z;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;ZZ)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final j()V
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lk0/i;

    const/16 v2, 0x17

    invoke-direct {v1, v2}, Lk0/i;-><init>(I)V

    iget-object v2, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-static {v2, v1}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    if-ltz v2, :cond_1

    check-cast v3, Lcb/n;

    invoke-virtual {v3}, Lcb/n;->e()I

    move-result v5

    if-eq v5, v2, :cond_0

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "cleanUp to "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Lcb/n;->i(I)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    move v2, v4

    goto :goto_0

    :cond_1
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v1

    iget p0, p0, Lhb/i0;->i:I

    invoke-interface {v1, p0, v0}, Ldb/a;->a(ILjava/util/ArrayList;)V

    return-void
.end method

.method public final j1(ZZ)V
    .locals 8

    iget-object v0, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    if-eqz p2, :cond_0

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result p2

    const/4 v1, 0x2

    if-ge p2, v1, :cond_0

    return-void

    :cond_0
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lhb/a0;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lhb/a0;-><init>(I)V

    invoke-static {v0, v1}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcb/n;

    invoke-virtual {v4}, Lcb/n;->e()I

    move-result v5

    if-eq v5, v3, :cond_1

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "removeEmptyCell to "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " item: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Lcb/n;->i(I)V

    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v1

    iget v3, p0, Lhb/i0;->i:I

    invoke-interface {v1, v3, p2}, Ldb/a;->a(ILjava/util/ArrayList;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v0}, Lhb/i0;->i0(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcb/n;

    new-instance v3, Lhb/c;

    invoke-virtual {v1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    invoke-virtual {v1}, Lcb/n;->e()I

    move-result v5

    invoke-virtual {v1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1, v4, p1, v5}, Lhb/c;-><init>(Ljava/lang/String;IZI)V

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-virtual {p0, p2}, Lhb/i0;->a1(Ljava/util/ArrayList;)V

    invoke-virtual {p0, v2}, Lhb/i0;->Y0(Z)V

    return-void
.end method

.method public final k(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lhb/i0;->J()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1, p1, v2}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->isInterestingData(Landroid/view/DragEvent;Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lhb/i0;->J()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createDragInfo invalid type "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    return-object v0
.end method

.method public abstract k0()Lcom/honeyspace/common/di/HoneySpaceInfo;
.end method

.method public final k1(Ljava/util/List;)V
    .locals 6

    const-string v0, "items"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-static {p1, v0}, Lhb/i0;->x(Landroidx/databinding/ObservableArrayList;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcb/n;

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "removeFromHome: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v3

    const-string v4, "RemoveFromHome"

    invoke-interface {v3, v2, v4}, Ldb/a;->c(Lcb/n;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lhb/i0;->e0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    const/4 v1, 0x1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result p1

    if-ne p1, v1, :cond_2

    move p1, v1

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    :goto_2
    if-eqz p1, :cond_3

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v1}, Lhb/i0;->v0(Lcom/honeyspace/sdk/HoneyState;Z)V

    :cond_3
    invoke-static {p0, v0}, Lhb/i0;->Z0(Lhb/i0;Ljava/util/List;)V

    :cond_4
    return-void
.end method

.method public final l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;
    .locals 7

    const-string v0, "item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lhb/i0;->Z()Lhb/x0;

    move-result-object v1

    move-object v2, p2

    move v3, p1

    move v4, p3

    move v5, p4

    move v6, p4

    invoke-virtual/range {v1 .. v6}, Lhb/x0;->a(Lcom/honeyspace/sdk/source/entity/BaseItem;IZZZ)Lcb/n;

    move-result-object p0

    return-object p0
.end method

.method public abstract l0()Lcom/honeyspace/ui/common/model/StkOperator;
.end method

.method public final l1(IZ)V
    .locals 11

    invoke-virtual {p0}, Lhb/i0;->F()Z

    move-result v0

    if-eqz v0, :cond_6

    iget v0, p0, Lhb/i0;->W:I

    if-ne v0, p1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "reorder to: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget v1, p0, Lhb/i0;->E:I

    iget v3, p0, Lhb/i0;->F:I

    mul-int/2addr v1, v3

    iget-object v3, p0, Lhb/i0;->U:Ljava/util/ArrayList;

    new-instance v4, Lhb/a0;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Lhb/a0;-><init>(I)V

    invoke-static {v3, v4}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    move v6, v4

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lhb/c;

    if-ne v6, p1, :cond_1

    add-int/lit8 v6, v6, 0x1

    :cond_1
    iget v8, v7, Lhb/c;->b:I

    if-eq v8, v6, :cond_4

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "reorder drag to "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " item: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p0, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-nez p2, :cond_3

    iget v8, v7, Lhb/c;->b:I

    div-int/2addr v8, v1

    div-int v9, v6, v1

    if-ne v8, v9, :cond_2

    move v8, v5

    goto :goto_1

    :cond_2
    move v8, v4

    :goto_1
    iput-boolean v8, v7, Lhb/c;->d:Z

    :cond_3
    iput v6, v7, Lhb/c;->b:I

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_5
    invoke-virtual {p0, v0}, Lhb/i0;->a1(Ljava/util/ArrayList;)V

    iput p1, p0, Lhb/i0;->W:I

    :cond_6
    :goto_2
    return-void
.end method

.method public final m(Lcb/n;Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;)V
    .locals 9

    iget-boolean v0, p0, Lhb/i0;->d0:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, " "

    const/4 v4, 0x0

    if-eqz v0, :cond_3

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getFromPicker()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    :cond_0
    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "doOnItemAdded opened folder: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lhb/i0;->Y:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhb/b;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getFromPicker()Z

    move-result v1

    if-ne v1, v2, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v4

    :goto_1
    check-cast v0, Leb/j;

    invoke-virtual {v0, p1, v4, v1}, Leb/j;->a(Lcb/n;ZZ)V

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v0

    if-eqz v0, :cond_6

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getByDrop()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    :cond_4
    iget-boolean v0, p0, Lhb/i0;->j0:Z

    iget-boolean v5, p0, Lhb/i0;->k0:Z

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "doOnItemAdded locked folder: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->getByDrop()Z

    move-result p2

    if-ne p2, v2, :cond_5

    goto :goto_2

    :cond_5
    move v2, v4

    :goto_2
    if-eqz v2, :cond_6

    iget-boolean p2, p0, Lhb/i0;->j0:Z

    if-eqz p2, :cond_6

    iget-boolean p2, p0, Lhb/i0;->i0:Z

    if-nez p2, :cond_6

    invoke-virtual {p0}, Lhb/i0;->c0()Z

    move-result p2

    if-eqz p2, :cond_6

    iget-object p0, p0, Lhb/i0;->l0:Lum/c;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    return-void
.end method

.method public m0()Z
    .locals 0

    invoke-virtual {p0}, Lhb/i0;->r0()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final m1(IZ)V
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcb/n;

    invoke-virtual {v4}, Lcb/n;->e()I

    move-result v4

    if-lt v4, p1, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    new-instance p1, Lhb/a0;

    const/4 v2, 0x2

    invoke-direct {p1, v2}, Lhb/a0;-><init>(I)V

    invoke-static {v1, p1}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcb/n;

    new-instance v2, Lhb/c;

    invoke-virtual {v1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    invoke-virtual {v1}, Lcb/n;->e()I

    move-result v4

    invoke-virtual {v1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1, v3, p2, v4}, Lhb/c;-><init>(Ljava/lang/String;IZI)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    invoke-virtual {p0, v0}, Lhb/i0;->a1(Ljava/util/ArrayList;)V

    return-void
.end method

.method public final n(Lcom/honeyspace/sdk/HoneyState;F)V
    .locals 2

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/sdk/OpenFolderMode;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/sdk/AddWidgetMode;

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0, p2, v1}, Lhb/i0;->u1(FZ)V

    goto :goto_2

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/sdk/SelectMode;

    if-eqz v0, :cond_4

    sget-object v0, Lcom/honeyspace/sdk/AppScreen$FolderSelect;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$FolderSelect;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lhb/i0;->C:Landroidx/lifecycle/MutableLiveData;

    if-nez v0, :cond_3

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$FolderSelect;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$FolderSelect;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    iget p0, p0, Lhb/i0;->y:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    :goto_1
    iget p0, p0, Lhb/i0;->y:F

    const p1, 0x3f6e147b    # 0.93f

    sub-float p1, p0, p1

    mul-float/2addr p1, p2

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1}, Lhb/i0;->u1(FZ)V

    :goto_2
    return-void
.end method

.method public final n0()Z
    .locals 3

    invoke-virtual {p0}, Lhb/i0;->K0()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iget-object v0, p0, Lhb/i0;->H:Lcb/h;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcb/h;->r:Z

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_1

    invoke-virtual {p0}, Lhb/i0;->e0()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    move v1, v2

    :cond_2
    return v1
.end method

.method public final n1()V
    .locals 4

    invoke-virtual {p0}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v0

    invoke-virtual {p0}, Lhb/i0;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    new-instance v3, Lhb/b0;

    invoke-direct {v3, p0}, Lhb/b0;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->runPendingPackageOperation(Ljava/lang/String;Lkotlinx/coroutines/CoroutineScope;Lbn/f;)V

    return-void
.end method

.method public final o(Z)V
    .locals 5

    iget-object v0, p0, Lhb/i0;->A:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lhb/i0;->C:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "doOnStateChangeEnd alpha: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " scale: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean p1, p0, Lhb/i0;->d0:Z

    return-void
.end method

.method public final o0()Z
    .locals 1

    invoke-virtual {p0}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getSupportColorButton()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lhb/i0;->r0()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final o1(Lcom/honeyspace/common/di/HoneySpaceInfo;)V
    .locals 2

    iget-object v0, p0, Lhb/i0;->H:Lcb/h;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcb/h;->h:Lcb/g;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcb/g;->h:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcb/g;->n:Lcb/g;

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p1, Lcb/g;->k:Lcb/g;

    goto :goto_1

    :cond_3
    sget-object p1, Lcb/g;->j:Lcb/g;

    :goto_1
    iget-object p1, p1, Lcb/g;->e:Landroid/graphics/Point;

    iget v0, p1, Landroid/graphics/Point;->x:I

    iput v0, p0, Lhb/i0;->E:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, p0, Lhb/i0;->F:I

    return-void
.end method

.method public final p(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 2

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lhb/i0;->C:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-nez v0, :cond_0

    iget v0, p0, Lhb/i0;->y:F

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    :goto_0
    iput v0, p0, Lhb/i0;->y:F

    iget-object v0, p0, Lhb/i0;->A:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-nez v0, :cond_1

    iget v0, p0, Lhb/i0;->z:F

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    :goto_1
    iput v0, p0, Lhb/i0;->z:F

    instance-of p1, p1, Lcom/honeyspace/sdk/SelectMode;

    iget-object p0, p0, Lhb/i0;->e0:Landroidx/lifecycle/MutableLiveData;

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    new-instance p1, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    invoke-direct {p1, v0, v0}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;-><init>(ZZ)V

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    new-instance p1, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    const/4 v1, 0x0

    invoke-direct {p1, v1, v0}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;-><init>(ZZ)V

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :goto_2
    return-void
.end method

.method public p0()Z
    .locals 4

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lhb/i0;->O()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lhb/i0;->M()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object p0

    invoke-static {p0, v1, v2, v3}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    move v1, v2

    :cond_1
    return v1
.end method

.method public p1(Z)V
    .locals 0

    iput-boolean p1, p0, Lhb/i0;->M:Z

    return-void
.end method

.method public abstract q(Ljava/util/ArrayList;Lum/a;)V
.end method

.method public final q0()Z
    .locals 1

    invoke-virtual {p0}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getSupportColorButton()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lhb/i0;->h0()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getFolderSetting()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;->getBgColorEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lhb/i0;->q:I

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final q1(Landroid/view/DragEvent;)V
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lhb/i0;->k(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object p1

    iput-object p1, p0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setDragInfo "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final r(ILjava/util/List;)V
    .locals 10

    const-string v0, "draggedItems"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lhb/i0;->F()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lhb/i0;->S:Leb/g2;

    if-eqz v0, :cond_1

    iget-object v0, v0, Leb/g2;->a:Leb/m2;

    iget-object v0, v0, Leb/m2;->u:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->end()V

    :cond_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/2addr p2, p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lhb/i0;->U:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lhb/c;

    iget v7, v7, Lhb/c;->b:I

    if-lt v7, p1, :cond_3

    goto :goto_1

    :cond_3
    move v5, v6

    :goto_1
    if-eqz v5, :cond_2

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    new-instance p1, Lk0/i;

    const/16 v3, 0x18

    invoke-direct {p1, v3}, Lk0/i;-><init>(I)V

    invoke-static {v2, p1}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lhb/c;

    iget v3, v2, Lhb/c;->b:I

    if-eq v3, p2, :cond_5

    iput p2, v2, Lhb/c;->b:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_6
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object p2, p0, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_7
    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcb/n;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lhb/c;

    iget v7, v7, Lhb/c;->a:I

    invoke-virtual {v2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    if-ne v7, v8, :cond_9

    move v7, v5

    goto :goto_4

    :cond_9
    move v7, v6

    :goto_4
    if-eqz v7, :cond_8

    goto :goto_5

    :cond_a
    const/4 v4, 0x0

    :goto_5
    check-cast v4, Lhb/c;

    if-eqz v4, :cond_7

    invoke-virtual {v2}, Lcb/n;->e()I

    move-result v3

    iget v7, v4, Lhb/c;->b:I

    if-eq v3, v7, :cond_7

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "commit drag backup to "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " item: "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v3, v4, Lhb/c;->b:I

    invoke-virtual {v2, v3}, Lcb/n;->i(I)V

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_b
    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object p2

    iget v2, p0, Lhb/i0;->i:I

    invoke-interface {p2, v2, p1}, Ldb/a;->a(ILjava/util/ArrayList;)V

    invoke-virtual {p0, v0}, Lhb/i0;->a1(Ljava/util/ArrayList;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public r0()Z
    .locals 1

    invoke-virtual {p0}, Lhb/i0;->S0()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lhb/i0;->f0()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget p0, p0, Lhb/i0;->P:I

    const/4 v0, 0x7

    if-eq p0, v0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public r1(Ljava/util/ArrayList;)V
    .locals 7

    invoke-virtual {p0}, Lhb/i0;->F()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lhb/i0;->W:I

    iget-object v0, p0, Lhb/i0;->U:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    if-eqz v1, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcb/n;

    new-instance v4, Lhb/c;

    invoke-virtual {v3}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    invoke-virtual {v3}, Lcb/n;->e()I

    move-result v6

    invoke-virtual {v3}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3, v5, v2, v6}, Lhb/c;-><init>(Ljava/lang/String;IZI)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {p0, v1}, Lhb/i0;->J0(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Lma/k;

    const/4 v3, 0x3

    invoke-direct {v2, v1, v3}, Lma/k;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;I)V

    new-instance v1, Lcom/honeyspace/ui/common/widget/d;

    const/16 v3, 0xa

    invoke-direct {v1, v3, v2}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_1

    :cond_4
    return-void
.end method

.method public final s(I)V
    .locals 9

    iget-object v0, p0, Lhb/i0;->U:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Lhb/a0;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, Lhb/a0;-><init>(I)V

    invoke-static {v0, v3}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v2

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lhb/c;

    iget v6, v5, Lhb/c;->b:I

    if-eq v6, v4, :cond_1

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "restore drag backup to "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " item: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput v4, v5, Lhb/c;->b:I

    new-instance v6, Lhb/c;

    iget-object v7, v5, Lhb/c;->c:Ljava/lang/String;

    iget v5, v5, Lhb/c;->a:I

    const/4 v8, 0x1

    invoke-direct {v6, v7, v5, v8, v4}, Lhb/c;-><init>(Ljava/lang/String;IZI)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v1}, Lhb/i0;->a1(Ljava/util/ArrayList;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p0, v2}, Lhb/i0;->Y0(Z)V

    :goto_1
    iget-object v0, p0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    goto :goto_2

    :cond_3
    move-object v0, v1

    :goto_2
    instance-of v2, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v2, :cond_4

    check-cast v0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    goto :goto_3

    :cond_4
    move-object v0, v1

    :goto_3
    if-eqz v0, :cond_6

    iput-object v0, p0, Lhb/i0;->g0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setRank(I)V

    iget-object p0, p0, Lhb/i0;->h0:Lum/c;

    if-eqz p0, :cond_5

    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_SHORTCUT"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "Intent(Intent.ACTION_CRE\u2026mponent(it.componentName)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_5
    const-string p0, "startConfigActivity"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    :goto_4
    return-void
.end method

.method public s0()Z
    .locals 0

    iget-boolean p0, p0, Lhb/i0;->G:Z

    return p0
.end method

.method public final s1(IZZZ)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    move v1, p1

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v1

    if-lez p1, :cond_1

    move v2, p1

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColor(I)I

    move-result v1

    :goto_1
    if-eqz p2, :cond_2

    iget p2, p0, Lhb/i0;->r:I

    or-int/lit8 p2, p2, 0x8

    goto :goto_2

    :cond_2
    iget p2, p0, Lhb/i0;->r:I

    and-int/lit8 p2, p2, -0x9

    :goto_2
    iget v2, p0, Lhb/i0;->q:I

    if-ne v2, v1, :cond_3

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    iget v2, p0, Lhb/i0;->r:I

    if-ne v2, p2, :cond_3

    return v0

    :cond_3
    iput p2, p0, Lhb/i0;->r:I

    iput v1, p0, Lhb/i0;->q:I

    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object p2

    iget v0, p0, Lhb/i0;->i:I

    iget v2, p0, Lhb/i0;->r:I

    invoke-interface {p2, v0, p1, v2}, Ldb/a;->f(III)V

    iget-object p2, p0, Lhb/i0;->s:Lum/f;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    invoke-interface {p2, v0, p3, p4}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p2

    const-string p3, "updateColor: "

    const-string p4, " "

    invoke-static {p3, p1, p4, v1, p4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public t()V
    .locals 3

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "endDrag: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lhb/i0;->Q:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Landroidx/databinding/ObservableArrayList;->clear()V

    iget-object v0, p0, Lhb/i0;->U:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, -0x1

    iput v0, p0, Lhb/i0;->W:I

    const/4 v0, 0x0

    iput-object v0, p0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lhb/i0;->o0:Z

    return-void
.end method

.method public t0()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final u(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V
    .locals 9

    const-string v0, "dropTarget"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dragInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object v0

    iget-object v1, p0, Lhb/i0;->V:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "endDrop dropTarget: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-virtual {p2, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$OpenFolder;

    invoke-virtual {p2, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    :goto_1
    if-eqz v0, :cond_2

    iget v4, p0, Lhb/i0;->i:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p2, v4}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    invoke-virtual {p0, v4}, Lhb/i0;->J0(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v2

    goto :goto_2

    :cond_2
    move v4, v3

    :goto_2
    if-eqz v0, :cond_3

    if-nez v4, :cond_3

    move v5, v2

    goto :goto_3

    :cond_3
    move v5, v3

    :goto_3
    sget-object v6, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {p0}, Lhb/i0;->c0()Z

    move-result v6

    if-eqz v6, :cond_5

    iget-boolean v6, p0, Lhb/i0;->j0:Z

    if-eqz v6, :cond_5

    if-eqz v5, :cond_5

    iget-object v5, p0, Lhb/i0;->m0:Lum/c;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v6

    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v6, v8}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_4
    invoke-interface {v5, v7}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    sget-object v5, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-virtual {p2, v5}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v5

    sget-object v6, Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;

    invoke-static {p1, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    move v6, v2

    goto :goto_5

    :cond_6
    sget-object v6, Lcom/honeyspace/ui/common/drag/DropTarget$Hotseat;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$Hotseat;

    invoke-static {p1, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    :goto_5
    if-eqz v6, :cond_7

    move v6, v2

    goto :goto_6

    :cond_7
    sget-object v6, Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;

    invoke-static {p1, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    :goto_6
    if-eqz v5, :cond_9

    if-nez v6, :cond_8

    instance-of v5, p1, Lcom/honeyspace/ui/common/drag/DropTarget$AppsDragGuide;

    if-eqz v5, :cond_9

    :cond_8
    invoke-virtual {p0}, Lhb/i0;->h()V

    return-void

    :cond_9
    invoke-virtual {p0}, Lhb/i0;->n1()V

    iget-object v5, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v5}, Ljava/util/AbstractCollection;->size()I

    move-result v6

    const/4 v7, 0x2

    if-ge v6, v7, :cond_a

    invoke-virtual {p0, v2}, Lhb/i0;->I0(Z)V

    return-void

    :cond_a
    instance-of v6, p1, Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;

    if-nez v6, :cond_c

    instance-of p1, p1, Lcom/honeyspace/ui/common/drag/DropTarget$AppsFolder;

    if-eqz p1, :cond_b

    goto :goto_7

    :cond_b
    move p1, v3

    goto :goto_8

    :cond_c
    :goto_7
    move p1, v2

    :goto_8
    if-eqz p1, :cond_e

    if-eqz v0, :cond_e

    if-eqz v4, :cond_d

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    invoke-virtual {p0, p1}, Lhb/i0;->y(Lcom/honeyspace/sdk/source/entity/BaseItem;)Lcb/n;

    move-result-object p1

    if-eqz p1, :cond_e

    iget v0, p0, Lhb/i0;->E:I

    iget v2, p0, Lhb/i0;->F:I

    mul-int/2addr v0, v2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getPageIndex()I

    move-result v2

    invoke-virtual {p1}, Lcb/n;->e()I

    move-result p1

    div-int/2addr p1, v0

    if-eq v2, p1, :cond_e

    invoke-virtual {p0, v3}, Lhb/i0;->D0(Z)V

    goto :goto_9

    :cond_d
    invoke-virtual {p0, v2}, Lhb/i0;->D0(Z)V

    :cond_e
    :goto_9
    const/4 p1, 0x0

    iput-object p1, p0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    iput-boolean v3, p0, Lhb/i0;->o0:Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_f

    return-void

    :cond_f
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcb/n;

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p2

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    return-void

    :cond_10
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_11

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcb/n;

    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v0

    const-string v1, "it"

    invoke-static {p2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v1, p0, Lhb/i0;->i:I

    invoke-interface {v0, p2, v1}, Ldb/a;->b(Lcb/n;I)V

    goto :goto_a

    :cond_11
    return-void
.end method

.method public final u0()Z
    .locals 1

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_ICON_CACHE()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lhb/i0;->R0()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean p0, p0, Lhb/i0;->u0:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final u1(FZ)V
    .locals 4

    iget-object v0, p0, Lhb/i0;->A:Landroidx/lifecycle/MutableLiveData;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lhb/i0;->C:Landroidx/lifecycle/MutableLiveData;

    iget v1, p0, Lhb/i0;->y:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v2, v1

    mul-float/2addr v3, p1

    add-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget p0, p0, Lhb/i0;->z:F

    sub-float/2addr v2, p0

    mul-float/2addr v2, p1

    add-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public final v(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/content/Context;)V
    .locals 7

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconItem"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconState;->isGrayOrDimState()Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    sget-object v6, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v5

    invoke-virtual {v6, p3, v5}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiWindow(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v5

    xor-int/2addr v5, v1

    if-eqz v5, :cond_2

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {v3, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Lhb/i0;->U()Lcom/honeyspace/sdk/HoneyActionController;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyActionController;->getStartPairActivity()Lum/f;

    move-result-object p0

    const/4 p3, 0x3

    const/4 v0, 0x0

    invoke-static {p2, v2, v2, p3, v0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->createStartIntentMessage$default(Lcom/honeyspace/sdk/source/entity/PairAppsItem;ZZILjava/lang/Object;)Landroid/os/Message;

    move-result-object p3

    invoke-interface {p0, p3, p2, p1}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_5
    new-instance p1, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;

    invoke-direct {p1}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;-><init>()V

    invoke-virtual {p1, p3, v0}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->setMessage(Landroid/content/Context;Ljava/util/List;)Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;

    move-result-object p1

    new-instance v0, Li1/a;

    const/16 v1, 0xe

    invoke-direct {v0, v1, p0, p2}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->setCallback(Lum/a;)Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;

    move-result-object p0

    check-cast p3, Landroid/app/Activity;

    invoke-virtual {p3}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public v0(Lcom/honeyspace/sdk/HoneyState;Z)V
    .locals 13

    if-nez p1, :cond_5

    iget-object p1, p0, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    instance-of p1, p1, Lcom/honeyspace/sdk/AppScreen$Normal;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p0, Lhb/i0;->H:Lcb/h;

    if-eqz p1, :cond_0

    iget-boolean p1, p1, Lcb/h;->r:Z

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    sget-object p1, Lcom/honeyspace/sdk/AppScreen$OpenPopupFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenPopupFolder;

    goto :goto_2

    :cond_1
    sget-object p1, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lhb/i0;->H:Lcb/h;

    if-eqz p1, :cond_3

    iget-boolean p1, p1, Lcb/h;->r:Z

    if-ne p1, v0, :cond_3

    goto :goto_1

    :cond_3
    move v0, v1

    :goto_1
    if-eqz v0, :cond_4

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$OpenPopupFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$OpenPopupFolder;

    goto :goto_2

    :cond_4
    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$OpenFolder;

    :cond_5
    :goto_2
    move-object v1, p1

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "goToOpenFolderState: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p2, :cond_6

    invoke-virtual {p0}, Lhb/i0;->W()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x1fe

    const/4 v12, 0x0

    invoke-static/range {v0 .. v12}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    goto :goto_3

    :cond_6
    invoke-virtual {p0}, Lhb/i0;->W()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    invoke-interface {p0, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :goto_3
    return-void
.end method

.method public final w(Ljava/util/ArrayList;)V
    .locals 8

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "exitDrag: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v3, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {p0, v0}, Lhb/i0;->J0(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcb/n;

    invoke-virtual {v6}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    if-ne v6, v7, :cond_2

    const/4 v6, 0x1

    goto :goto_1

    :cond_2
    move v6, v1

    :goto_1
    if-eqz v6, :cond_1

    move-object v2, v5

    :cond_3
    check-cast v2, Lcb/n;

    if-eqz v2, :cond_4

    iget-object v1, p0, Lhb/i0;->V:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    new-instance v1, Lma/k;

    const/4 v2, 0x2

    invoke-direct {v1, v0, v2}, Lma/k;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;I)V

    new-instance v0, Lcom/honeyspace/ui/common/widget/d;

    const/16 v2, 0x9

    invoke-direct {v0, v2, v1}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-interface {v3, v0}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_0

    :cond_5
    new-instance p1, Lk0/i;

    const/16 v0, 0x1b

    invoke-direct {p1, v0}, Lk0/i;-><init>(I)V

    invoke-static {v3, p1}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v0, v1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v0, 0x1

    if-ltz v0, :cond_6

    check-cast v3, Lcb/n;

    invoke-virtual {v3, v0}, Lcb/n;->i(I)V

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "exitDrag sort item: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move v0, v4

    goto :goto_2

    :cond_6
    invoke-static {}, Luh/a;->k0()V

    throw v2

    :cond_7
    invoke-virtual {p0, v1}, Lhb/i0;->Y0(Z)V

    invoke-virtual {p0}, Lhb/i0;->t()V

    return-void
.end method

.method public w1(Ljava/lang/String;)V
    .locals 4

    const-string v0, "label"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lhb/i0;->u:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "updateLabel: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lhb/i0;->R()Ldb/a;

    move-result-object v0

    iget p0, p0, Lhb/i0;->i:I

    invoke-interface {v0, p0, p1}, Ldb/a;->d(ILjava/lang/String;)V

    return-void
.end method

.method public x0()V
    .locals 13

    invoke-virtual {p0}, Lhb/i0;->W()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    iget-object v1, p0, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x1fe

    const/4 v12, 0x0

    invoke-static/range {v0 .. v12}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    return-void
.end method

.method public x1(Landroid/content/Context;Lcb/g;Lcom/honeyspace/ui/common/model/FolderType;)V
    .locals 10

    const-string v0, " "

    const-string v1, "updateLayoutStyle: "

    const-string v2, "skip update open folder layout "

    const-string v3, "context"

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "deviceType"

    invoke-static {p2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "folderType"

    invoke-static {p3, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    iget-object v4, p0, Lhb/i0;->H:Lcb/h;

    if-eqz v4, :cond_0

    iget v6, p0, Lhb/i0;->E:I

    iget v7, p0, Lhb/i0;->F:I

    move-object v5, p1

    move-object v8, p3

    move-object v9, p2

    invoke-virtual/range {v4 .. v9}, Lcb/h;->b(Landroid/content/Context;IILcom/honeyspace/ui/common/model/FolderType;Lcb/g;)Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :cond_1
    :try_start_1
    const-string v2, "folder updateLayoutStyle"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    new-instance v2, Lcb/h;

    iget v5, p0, Lhb/i0;->P:I

    iget v8, p0, Lhb/i0;->E:I

    iget v9, p0, Lhb/i0;->F:I

    move-object v3, v2

    move-object v4, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v3 .. v9}, Lcb/h;-><init>(Landroid/content/Context;ILcb/g;Lcom/honeyspace/ui/common/model/FolderType;II)V

    iput-object v2, p0, Lhb/i0;->H:Lcb/h;

    invoke-virtual {p0}, Lhb/i0;->k0()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v2

    invoke-virtual {p0, v2}, Lhb/i0;->o1(Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "  "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public final y(Lcom/honeyspace/sdk/source/entity/BaseItem;)Lcb/n;
    .locals 3

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p0, v0}, Lhb/i0;->i0(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcb/n;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    invoke-virtual {v1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    if-ne v2, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    check-cast v0, Lcb/n;

    return-object v0
.end method

.method public y0(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2}, Lhb/i0;->z0(Lhb/i0;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final z()V
    .locals 3

    iget-object p0, p0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v2, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v2, v0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->isDragAnimRunning()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-nez v2, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_2

    sget-object v0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-interface {p0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    :cond_2
    return-void
.end method
