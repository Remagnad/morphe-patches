.class public final Lqk/b;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:[Ljava/lang/String;

.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final i:Landroidx/lifecycle/MutableLiveData;

.field public final j:Landroidx/lifecycle/MutableLiveData;

.field public final k:Landroidx/lifecycle/MutableLiveData;

.field public final l:Landroidx/lifecycle/MutableLiveData;

.field public final m:Lqk/j;

.field public final n:Ljava/lang/String;

.field public o:Lqk/d;

.field public p:Ljava/util/List;

.field public final q:Ljava/util/ArrayList;

.field public r:Ljava/util/List;

.field public final s:Ljava/util/ArrayList;

.field public t:Ljava/util/List;

.field public final u:Ljava/util/ArrayList;

.field public v:Ljava/util/List;

.field public final w:Ljava/util/ArrayList;

.field public final x:Ljava/util/ArrayList;

.field public y:Z

.field public z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/HoneyPot;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Lqk/j;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pot"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconStyle"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemLayout"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "thumbnailLayout"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchText"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyAction"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    iput-object p1, p0, Lqk/b;->e:Landroid/content/Context;

    iput-object p2, p0, Lqk/b;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p3, p0, Lqk/b;->i:Landroidx/lifecycle/MutableLiveData;

    iput-object p4, p0, Lqk/b;->j:Landroidx/lifecycle/MutableLiveData;

    iput-object p5, p0, Lqk/b;->k:Landroidx/lifecycle/MutableLiveData;

    iput-object p6, p0, Lqk/b;->l:Landroidx/lifecycle/MutableLiveData;

    iput-object p7, p0, Lqk/b;->m:Lqk/j;

    const-string p2, "FromRecent.Adapter"

    iput-object p2, p0, Lqk/b;->n:Ljava/lang/String;

    sget-object p2, Lnm/o;->e:Lnm/o;

    iput-object p2, p0, Lqk/b;->p:Ljava/util/List;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lqk/b;->q:Ljava/util/ArrayList;

    iput-object p2, p0, Lqk/b;->r:Ljava/util/List;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lqk/b;->s:Ljava/util/ArrayList;

    iput-object p2, p0, Lqk/b;->t:Ljava/util/List;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lqk/b;->u:Ljava/util/ArrayList;

    iput-object p2, p0, Lqk/b;->v:Ljava/util/List;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lqk/b;->w:Ljava/util/ArrayList;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lqk/b;->x:Ljava/util/ArrayList;

    const/4 p2, 0x4

    iput p2, p0, Lqk/b;->z:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f03000f

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    const-string p2, "context.resources.getStr\u2026mponent_check_allow_list)"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lqk/b;->A:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(ILjava/util/ArrayList;)V
    .locals 6

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    if-ltz v2, :cond_2

    check-cast v3, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    invoke-virtual {p0, p1, v3}, Lqk/b;->g(ILcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->copy(Z)Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    invoke-virtual {v5}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v3, v1}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->copy(Z)Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_1
    move v2, v4

    goto :goto_0

    :cond_2
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_3
    return-void
.end method

.method public final b(IILjava/util/ArrayList;)Ljava/util/List;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    invoke-virtual {p0, p1, v2}, Lqk/b;->g(ILcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-static {v0, p2}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final c(Ljava/util/ArrayList;)Ljava/util/List;
    .locals 2

    iget-object v0, p0, Lqk/b;->q:Ljava/util/ArrayList;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    const/16 v1, 0x8

    invoke-virtual {p0, v0, v1, p1}, Lqk/b;->b(IILjava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lqk/b;->s:Ljava/util/ArrayList;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1, p1}, Lqk/b;->b(IILjava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lqk/b;->u:Ljava/util/ArrayList;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1}, Lqk/b;->a(ILjava/util/ArrayList;)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lqk/b;->w:Ljava/util/ArrayList;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x7

    invoke-virtual {p0, v0, p1}, Lqk/b;->a(ILjava/util/ArrayList;)V

    goto :goto_0

    :cond_3
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    const-string p0, "emptyList()"

    invoke-static {p1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    return-object p1
.end method

.method public final d()Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/GridLayoutManagerWrapper;
    .locals 3

    new-instance v0, Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/GridLayoutManagerWrapper;

    iget-object v1, p0, Lqk/b;->e:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/GridLayoutManagerWrapper;-><init>(Landroid/content/Context;)V

    new-instance v1, Lhc/h2;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lhc/h2;-><init>(Landroidx/recyclerview/widget/k1;I)V

    iput-object v1, v0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    return-object v0
.end method

.method public final e(Ljava/util/List;)I
    .locals 2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lqk/b;->z:I

    div-int/2addr v0, v1

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget v1, p0, Lqk/b;->z:I

    rem-int/2addr p1, v1

    if-eqz p1, :cond_2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    :cond_2
    iget p0, p0, Lqk/b;->z:I

    mul-int/2addr v0, p0

    return v0
.end method

.method public final f(I)I
    .locals 2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x7

    if-eq p1, v0, :cond_0

    iget-object p1, p0, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p0, p1}, Lqk/b;->e(Ljava/util/List;)I

    move-result p1

    iget-object v0, p0, Lqk/b;->r:Ljava/util/List;

    invoke-virtual {p0, v0}, Lqk/b;->e(Ljava/util/List;)I

    move-result p0

    add-int/2addr p0, p1

    add-int/lit8 v0, p0, 0x3

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p0, p1}, Lqk/b;->e(Ljava/util/List;)I

    move-result p0

    add-int/lit8 v0, p0, 0x2

    :cond_2
    :goto_0
    return v0
.end method

.method public final g(ILcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;)Z
    .locals 7

    iget-object v0, p0, Lqk/b;->x:Ljava/util/ArrayList;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_3

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getTaskId()I

    move-result p0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmm/f;

    const/4 v3, -0x1

    if-le p0, v3, :cond_1

    iget-object v4, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-le v4, v3, :cond_1

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne v0, p0, :cond_0

    return v2

    :cond_1
    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-static {v0, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    :cond_2
    return v1

    :cond_3
    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmm/f;

    sget-object v3, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    iget-object v5, p0, Lqk/b;->e:Landroid/content/Context;

    invoke-virtual {v3, v5, v4}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isMultiInstanceComponent(Landroid/content/Context;Landroid/content/ComponentName;)Z

    move-result v3

    if-eqz v3, :cond_5

    return v1

    :cond_5
    iget-object v3, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v5

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/honeyspace/common/utils/EncryptionUtils;->stringToHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Lqk/b;->A:[Ljava/lang/String;

    invoke-static {v4, v6}, Lnm/j;->b1(Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    return v2

    :cond_6
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "com.samsung.knox.securefolder"

    invoke-static {v3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v0

    if-ne v5, v0, :cond_4

    :cond_7
    return v2

    :cond_8
    return v1
.end method

.method public final getItemCount()I
    .locals 2

    iget-boolean v0, p0, Lqk/b;->y:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lqk/b;->v:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lqk/b;->v:Ljava/util/List;

    invoke-virtual {p0, v0}, Lqk/b;->e(Ljava/util/List;)I

    move-result p0

    add-int/2addr v1, p0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p0, v0}, Lqk/b;->e(Ljava/util/List;)I

    move-result v0

    iget-object v1, p0, Lqk/b;->r:Ljava/util/List;

    invoke-virtual {p0, v1}, Lqk/b;->e(Ljava/util/List;)I

    move-result v1

    add-int/2addr v1, v0

    iget-object v0, p0, Lqk/b;->t:Ljava/util/List;

    invoke-virtual {p0, v0}, Lqk/b;->e(Ljava/util/List;)I

    move-result p0

    add-int/2addr p0, v1

    add-int/lit8 v1, p0, 0x4

    :goto_0
    return v1
.end method

.method public final getItemViewType(I)I
    .locals 9

    iget-boolean v0, p0, Lqk/b;->y:Z

    const/16 v1, 0x9

    const/16 v2, 0x8

    if-eqz v0, :cond_2

    iget-object v0, p0, Lqk/b;->v:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lqk/b;->v:Ljava/util/List;

    invoke-virtual {p0, v0}, Lqk/b;->e(Ljava/util/List;)I

    move-result p0

    if-ne p1, p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x7

    :goto_0
    return v1

    :cond_2
    const/4 v0, 0x0

    if-nez p1, :cond_3

    return v0

    :cond_3
    const/4 v3, 0x1

    if-gt v3, p1, :cond_4

    iget-object v4, p0, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p0, v4}, Lqk/b;->e(Ljava/util/List;)I

    move-result v4

    if-gt p1, v4, :cond_4

    move v4, v3

    goto :goto_1

    :cond_4
    move v4, v0

    :goto_1
    const/4 v5, 0x2

    if-eqz v4, :cond_7

    iget-object p0, p0, Lqk/b;->p:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_2

    :cond_5
    sget-boolean p0, Lki/d;->a:Z

    sget-boolean p0, Lki/d;->i:Z

    if-eqz p0, :cond_6

    move v2, v5

    goto :goto_2

    :cond_6
    move v2, v3

    :goto_2
    return v2

    :cond_7
    iget-object v4, p0, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p0, v4}, Lqk/b;->e(Ljava/util/List;)I

    move-result v4

    add-int/2addr v4, v3

    const/4 v6, 0x3

    if-ne p1, v4, :cond_8

    return v6

    :cond_8
    iget-object v4, p0, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p0, v4}, Lqk/b;->e(Ljava/util/List;)I

    move-result v4

    add-int/2addr v4, v5

    iget-object v7, p0, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p0, v7}, Lqk/b;->e(Ljava/util/List;)I

    move-result v7

    iget-object v8, p0, Lqk/b;->r:Ljava/util/List;

    invoke-virtual {p0, v8}, Lqk/b;->e(Ljava/util/List;)I

    move-result v8

    add-int/2addr v8, v7

    add-int/2addr v8, v3

    if-gt p1, v8, :cond_9

    if-gt v4, p1, :cond_9

    move v0, v3

    :cond_9
    if-eqz v0, :cond_b

    iget-object p0, p0, Lqk/b;->r:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_a

    goto :goto_3

    :cond_a
    const/4 v2, 0x4

    :goto_3
    return v2

    :cond_b
    iget-object v0, p0, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p0, v0}, Lqk/b;->e(Ljava/util/List;)I

    move-result v0

    iget-object v2, p0, Lqk/b;->r:Ljava/util/List;

    invoke-virtual {p0, v2}, Lqk/b;->e(Ljava/util/List;)I

    move-result v2

    add-int/2addr v2, v0

    add-int/2addr v2, v5

    if-ne p1, v2, :cond_c

    const/4 p0, 0x5

    return p0

    :cond_c
    iget-object v0, p0, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p0, v0}, Lqk/b;->e(Ljava/util/List;)I

    move-result v0

    iget-object v2, p0, Lqk/b;->r:Ljava/util/List;

    invoke-virtual {p0, v2}, Lqk/b;->e(Ljava/util/List;)I

    move-result v2

    add-int/2addr v2, v0

    iget-object v0, p0, Lqk/b;->t:Ljava/util/List;

    invoke-virtual {p0, v0}, Lqk/b;->e(Ljava/util/List;)I

    move-result p0

    add-int/2addr p0, v2

    add-int/2addr p0, v6

    if-ne p1, p0, :cond_d

    return v1

    :cond_d
    const/4 p0, 0x6

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lqk/b;->n:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Lqk/d;)V
    .locals 0

    iput-object p1, p0, Lqk/b;->o:Lqk/d;

    return-void
.end method

.method public final i(Landroidx/recyclerview/widget/t2;)V
    .locals 1

    iget-object p0, p0, Lqk/b;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    return-void

    :cond_0
    instance-of p0, p1, Lrk/b;

    if-eqz p0, :cond_2

    check-cast p1, Lrk/b;

    iget-object p0, p1, Lrk/b;->m:Lcom/honeyspace/sdk/Honey;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_0

    :cond_2
    iget-object p0, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    :goto_0
    if-eqz p0, :cond_3

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_3
    return-void
.end method

.method public final j(Ljava/util/List;)V
    .locals 3

    const-string v0, "list"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lqk/b;->x:Ljava/util/ArrayList;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateShowingComponents before="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", after="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p1, p0, Lqk/b;->q:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lqk/b;->c(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lqk/b;->p:Ljava/util/List;

    iget-object p1, p0, Lqk/b;->s:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lqk/b;->c(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lqk/b;->r:Ljava/util/List;

    iget-object p1, p0, Lqk/b;->u:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lqk/b;->c(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lqk/b;->t:Ljava/util/List;

    iget-object p1, p0, Lqk/b;->w:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lqk/b;->c(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lqk/b;->v:Ljava/util/List;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const-string v3, "holder"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v3, v1, Lrk/d;

    const v4, 0x3fa66666    # 1.3f

    const-string v5, "textView"

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v3, :cond_2

    move-object v0, v1

    check-cast v0, Lrk/d;

    iget-object v1, v0, Lrk/d;->h:Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentTextView;

    if-eqz v1, :cond_1

    iget-object v0, v0, Lrk/d;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070701

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v3, v0, v4

    if-lez v3, :cond_0

    goto :goto_0

    :cond_0
    move v4, v0

    :goto_0
    mul-float/2addr v2, v4

    invoke-virtual {v1, v6, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    goto/16 :goto_8

    :cond_1
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_2
    instance-of v3, v1, Lrk/c;

    if-eqz v3, :cond_7

    check-cast v1, Lrk/c;

    iget-boolean v0, v0, Lqk/b;->y:Z

    iget-object v2, v1, Lrk/c;->h:Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentTextView;

    if-eqz v2, :cond_6

    iget-object v3, v1, Lrk/c;->e:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    if-eqz v0, :cond_3

    const v0, 0x7f1301b7

    goto :goto_1

    :cond_3
    const v0, 0x7f1301b3

    :goto_1
    invoke-virtual {v8, v0}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lrk/c;->h:Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentTextView;

    if-eqz v0, :cond_5

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0704eb

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v3, v2, v4

    if-lez v3, :cond_4

    goto :goto_2

    :cond_4
    move v4, v2

    :goto_2
    mul-float/2addr v1, v4

    invoke-virtual {v0, v6, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    goto/16 :goto_8

    :cond_5
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_6
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_7
    instance-of v3, v1, Lrk/f;

    const/4 v4, 0x1

    const/4 v8, 0x4

    const/high16 v9, 0x3f800000    # 1.0f

    const-string v10, "fromRecentItem"

    if-eqz v3, :cond_16

    sub-int/2addr v2, v4

    iget-object v3, v0, Lqk/b;->p:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_15

    iget-object v3, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    move-object v3, v1

    check-cast v3, Lrk/f;

    invoke-virtual {v3}, Lrk/f;->q()V

    iget-object v4, v0, Lqk/b;->p:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    invoke-static {v4, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    if-nez v8, :cond_8

    goto/16 :goto_4

    :cond_8
    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents()Z

    move-result v8

    const-string v10, "securedContentsView"

    const/16 v11, 0x8

    const-string v12, "thumbnailImage"

    if-eqz v8, :cond_b

    iget-object v8, v3, Lrk/f;->n:Landroid/widget/FrameLayout;

    if-eqz v8, :cond_a

    invoke-virtual {v8, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v6, v3, Lrk/f;->m:Landroid/widget/ImageView;

    if-eqz v6, :cond_9

    invoke-virtual {v6, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3

    :cond_9
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_a
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_b
    iget-object v8, v3, Lrk/f;->n:Landroid/widget/FrameLayout;

    if-eqz v8, :cond_14

    invoke-virtual {v8, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v8, v3, Lrk/f;->m:Landroid/widget/ImageView;

    if-eqz v8, :cond_13

    invoke-virtual {v8, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getThumbnail()Landroid/graphics/Bitmap;

    move-result-object v6

    if-nez v6, :cond_d

    iget-object v6, v3, Lrk/f;->m:Landroid/widget/ImageView;

    if-eqz v6, :cond_c

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getColorBackground()I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_3

    :cond_c
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_d
    iget-object v8, v3, Lrk/f;->m:Landroid/widget/ImageView;

    if-eqz v8, :cond_12

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getThumbnail()Landroid/graphics/Bitmap;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v8, v3, Lrk/f;->m:Landroid/widget/ImageView;

    if-eqz v8, :cond_11

    invoke-virtual {v8}, Landroid/widget/ImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object v8

    iget-object v10, v3, Lrk/f;->i:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lni/b;

    if-eqz v11, :cond_e

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lni/b;

    if-eqz v10, :cond_e

    iget v9, v11, Lni/b;->a:I

    int-to-float v9, v9

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v9, v11

    iget v10, v10, Lni/b;->b:I

    int-to-float v10, v10

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v10, v6

    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v9

    :cond_e
    invoke-virtual {v8, v9, v9}, Landroid/graphics/Matrix;->setScale(FF)V

    iget-object v6, v3, Lrk/f;->m:Landroid/widget/ImageView;

    if-eqz v6, :cond_10

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    :goto_3
    iget-object v6, v3, Lrk/f;->o:Landroid/widget/TextView;

    if-eqz v6, :cond_f

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getLabel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v5, Lrk/e;

    invoke-direct {v5, v3, v4, v2}, Lrk/e;-><init>(Lrk/f;Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;I)V

    iget-object v3, v3, Lrk/f;->h:Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_4
    if-nez v2, :cond_23

    invoke-virtual/range {p0 .. p1}, Lqk/b;->i(Landroidx/recyclerview/widget/t2;)V

    goto/16 :goto_8

    :cond_f
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_10
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_11
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_12
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_13
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_14
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_15
    iget-object v0, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_8

    :cond_16
    instance-of v3, v1, Lrk/b;

    if-eqz v3, :cond_23

    invoke-virtual {v0, v2}, Lqk/b;->getItemViewType(I)I

    move-result v3

    const/4 v5, 0x2

    if-eq v3, v4, :cond_19

    if-eq v3, v5, :cond_19

    if-eq v3, v8, :cond_18

    const/4 v11, 0x7

    if-eq v3, v11, :cond_17

    iget-object v11, v0, Lqk/b;->t:Ljava/util/List;

    goto :goto_5

    :cond_17
    iget-object v11, v0, Lqk/b;->v:Ljava/util/List;

    goto :goto_5

    :cond_18
    iget-object v11, v0, Lqk/b;->r:Ljava/util/List;

    goto :goto_5

    :cond_19
    iget-object v11, v0, Lqk/b;->p:Ljava/util/List;

    :goto_5
    invoke-virtual {v0, v3}, Lqk/b;->f(I)I

    move-result v12

    sub-int/2addr v2, v12

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-ge v2, v12, :cond_22

    iget-object v12, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v12, v6}, Landroid/view/View;->setVisibility(I)V

    move-object v12, v1

    check-cast v12, Lrk/b;

    invoke-virtual {v12}, Lrk/b;->q()V

    invoke-interface {v11, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    invoke-static {v11, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v10

    if-nez v10, :cond_1a

    goto/16 :goto_7

    :cond_1a
    new-array v5, v5, [Ljava/lang/Object;

    sget-object v10, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v5, v6

    invoke-virtual {v11}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v10

    if-eqz v10, :cond_1b

    iget-object v7, v12, Lrk/b;->h:Landroidx/lifecycle/MutableLiveData;

    invoke-interface {v10, v7}, Lcom/honeyspace/sdk/source/entity/IconItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    new-instance v7, Landroidx/lifecycle/MutableLiveData;

    iget-object v13, v12, Lrk/b;->j:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    invoke-direct {v7, v13}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-interface {v10, v7}, Lcom/honeyspace/sdk/source/entity/IconItem;->setContrastWord(Landroidx/lifecycle/MutableLiveData;)V

    move-object v7, v10

    :cond_1b
    aput-object v7, v5, v4

    invoke-static {v5}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v15

    new-instance v5, Lcom/honeyspace/sdk/HoneyData;

    const/4 v14, -0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x8

    const/16 v19, 0x0

    move-object v13, v5

    invoke-direct/range {v13 .. v19}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    iget-object v7, v12, Lrk/b;->m:Lcom/honeyspace/sdk/Honey;

    if-eqz v7, :cond_1c

    invoke-interface {v7, v5}, Lcom/honeyspace/sdk/Honey;->updateData(Lcom/honeyspace/sdk/HoneyData;)V

    :cond_1c
    iget-object v5, v12, Lrk/b;->m:Lcom/honeyspace/sdk/Honey;

    if-eqz v5, :cond_1e

    invoke-interface {v5}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_1e

    invoke-virtual {v5, v11}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v7, Lrk/a;

    invoke-direct {v7, v12, v3, v2}, Lrk/a;-><init>(Lrk/b;II)V

    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v11}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected()Z

    move-result v7

    if-eqz v7, :cond_1d

    const v7, 0x3e99999a    # 0.3f

    invoke-virtual {v5, v7}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setLongClickable(Z)V

    invoke-virtual {v5, v4}, Landroid/view/View;->setFocusable(I)V

    goto :goto_6

    :cond_1d
    invoke-virtual {v5, v9}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v5, v4}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v5, v4}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v5, v4}, Landroid/view/View;->setLongClickable(Z)V

    :goto_6
    sget-object v6, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v11}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    const-string v9, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v7, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Lcom/honeyspace/sdk/source/entity/AppItem;

    move-object v9, v5

    check-cast v9, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v6, v7, v9}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->attach(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;)V

    new-instance v6, Leb/t1;

    invoke-direct {v6, v4, v12}, Leb/t1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_1e
    :goto_7
    if-nez v2, :cond_23

    if-eq v3, v4, :cond_21

    if-eq v3, v8, :cond_20

    const/4 v2, 0x6

    if-eq v3, v2, :cond_1f

    goto :goto_8

    :cond_1f
    iget-object v2, v0, Lqk/b;->p:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_23

    iget-object v2, v0, Lqk/b;->r:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-virtual/range {p0 .. p1}, Lqk/b;->i(Landroidx/recyclerview/widget/t2;)V

    goto :goto_8

    :cond_20
    iget-object v2, v0, Lqk/b;->p:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-virtual/range {p0 .. p1}, Lqk/b;->i(Landroidx/recyclerview/widget/t2;)V

    goto :goto_8

    :cond_21
    invoke-virtual/range {p0 .. p1}, Lqk/b;->i(Landroidx/recyclerview/widget/t2;)V

    goto :goto_8

    :cond_22
    iget-object v0, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_23
    :goto_8
    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 10

    const-string v0, "parent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    iget-object v1, p0, Lqk/b;->e:Landroid/content/Context;

    if-eqz p2, :cond_3

    const/4 v2, 0x5

    if-eq p2, v2, :cond_3

    const/4 v2, 0x2

    if-eq p2, v2, :cond_2

    const/4 v2, 0x3

    if-eq p2, v2, :cond_3

    const/16 v2, 0x8

    if-eq p2, v2, :cond_1

    const/16 v2, 0x9

    if-eq p2, v2, :cond_0

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0d006a

    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    const-string p1, "from(context)\n          \u2026pp_layout, parent, false)"

    invoke-static {v3, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lrk/b;

    iget-object v4, p0, Lqk/b;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object v5, p0, Lqk/b;->i:Landroidx/lifecycle/MutableLiveData;

    iget-object v6, p0, Lqk/b;->j:Landroidx/lifecycle/MutableLiveData;

    iget-object v7, p0, Lqk/b;->l:Landroidx/lifecycle/MutableLiveData;

    iget-object v8, p0, Lqk/b;->o:Lqk/d;

    iget-object v9, p0, Lqk/b;->m:Lqk/j;

    move-object v2, p1

    invoke-direct/range {v2 .. v9}, Lrk/b;-><init>(Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Lqk/d;Lqk/j;)V

    invoke-virtual {p1}, Lrk/b;->q()V

    goto :goto_0

    :cond_0
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const p2, 0x7f0d006b

    invoke-virtual {p0, p2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    const-string p1, "from(context)\n          \u2026ce_layout, parent, false)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lqk/a;

    invoke-direct {p1, p0}, Lqk/a;-><init>(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const p2, 0x7f0d006e

    invoke-virtual {p0, p2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    const-string p1, "from(context)\n          \u2026em_layout, parent, false)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lrk/c;

    invoke-direct {p1, v1, p0}, Lrk/c;-><init>(Landroid/content/Context;Landroid/view/View;)V

    goto :goto_0

    :cond_2
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0d0070

    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    const-string p1, "from(context)\n          \u2026il_layout, parent, false)"

    invoke-static {v4, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lrk/f;

    iget-object v3, p0, Lqk/b;->e:Landroid/content/Context;

    iget-object v5, p0, Lqk/b;->k:Landroidx/lifecycle/MutableLiveData;

    iget-object v6, p0, Lqk/b;->o:Lqk/d;

    iget-object v7, p0, Lqk/b;->m:Lqk/j;

    move-object v2, p1

    invoke-direct/range {v2 .. v7}, Lrk/f;-><init>(Landroid/content/Context;Landroid/view/View;Landroidx/lifecycle/MutableLiveData;Lqk/d;Lqk/j;)V

    invoke-virtual {p1}, Lrk/f;->q()V

    goto :goto_0

    :cond_3
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const v2, 0x7f0d006f

    invoke-virtual {p0, v2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    const-string p1, "from(context)\n          \u2026on_layout, parent, false)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lrk/d;

    invoke-direct {p1, v1, p0, p2}, Lrk/d;-><init>(Landroid/content/Context;Landroid/view/View;I)V

    :goto_0
    return-object p1
.end method
