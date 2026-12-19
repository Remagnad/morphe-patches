.class public final Lue/j1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Ljava/util/ArrayList;

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public final synthetic i:Lcom/honeyspace/ui/common/util/SplitBounds;

.field public final synthetic j:Lum/f;

.field public final synthetic k:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lue/j1;->e:Ljava/util/ArrayList;

    iput-object p2, p0, Lue/j1;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iput-object p3, p0, Lue/j1;->i:Lcom/honeyspace/ui/common/util/SplitBounds;

    iput-object p4, p0, Lue/j1;->j:Lum/f;

    iput-object p5, p0, Lue/j1;->k:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Lue/j1;

    iget-object v1, p0, Lue/j1;->e:Ljava/util/ArrayList;

    iget-object v2, p0, Lue/j1;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v3, p0, Lue/j1;->i:Lcom/honeyspace/ui/common/util/SplitBounds;

    iget-object v4, p0, Lue/j1;->j:Lum/f;

    iget-object v5, p0, Lue/j1;->k:Ljava/util/List;

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lue/j1;-><init>(Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/common/util/SplitBounds;Lum/f;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lue/j1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lue/j1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lue/j1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lue/j1;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v0, p1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->e:Landroid/content/Context;

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->r:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getIconSize()I

    move-result p1

    iget-object v1, p0, Lue/j1;->e:Ljava/util/ArrayList;

    const-string v2, "<this>"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "context"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lue/j1;->i:Lcom/honeyspace/ui/common/util/SplitBounds;

    const-string v3, "splitBounds"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    const/16 v5, 0xa

    const/4 v6, 0x0

    if-ne v3, v4, :cond_0

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lee/a;

    iget-object p1, p1, Lee/a;->b:Landroid/graphics/drawable/Drawable;

    goto/16 :goto_2

    :cond_0
    invoke-static {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isLargeDisplay(Landroid/content/Context;)Z

    move-result v3

    sget-object v7, Lre/b;->f:Lre/b;

    if-eqz v7, :cond_f

    iget v7, v7, Lre/b;->e:I

    invoke-virtual {v2, v3, v7}, Lcom/honeyspace/ui/common/util/SplitBounds;->getLayoutType(ZI)I

    move-result v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x3

    if-ge v7, v8, :cond_1

    move-object v2, v1

    goto/16 :goto_0

    :cond_1
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v7

    const/16 v9, 0x18

    invoke-static {v7, v9}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v7

    const/4 v9, 0x2

    if-eqz v7, :cond_3

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v2

    if-eqz v2, :cond_2

    new-array v2, v8, [Lee/a;

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lee/a;

    aput-object v7, v2, v6

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lee/a;

    aput-object v7, v2, v4

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v9

    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto/16 :goto_0

    :cond_2
    new-array v2, v8, [Lee/a;

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lee/a;

    aput-object v7, v2, v6

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v4

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v9

    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto/16 :goto_0

    :cond_3
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v7

    const/16 v10, 0x30

    invoke-static {v7, v10}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v2

    if-eqz v2, :cond_4

    new-array v2, v8, [Lee/a;

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lee/a;

    aput-object v7, v2, v6

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v4

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v9

    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto/16 :goto_0

    :cond_4
    new-array v2, v8, [Lee/a;

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lee/a;

    aput-object v7, v2, v6

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v4

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v9

    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto/16 :goto_0

    :cond_5
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v7

    const/16 v10, 0x48

    invoke-static {v7, v10}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v2

    if-eqz v2, :cond_6

    new-array v2, v8, [Lee/a;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lee/a;

    aput-object v7, v2, v6

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v4

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v9

    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto :goto_0

    :cond_6
    new-array v2, v8, [Lee/a;

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lee/a;

    aput-object v7, v2, v6

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lee/a;

    aput-object v7, v2, v4

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v9

    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto :goto_0

    :cond_7
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v7

    const/16 v10, 0x60

    invoke-static {v7, v10}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v2

    if-eqz v2, :cond_8

    new-array v2, v8, [Lee/a;

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lee/a;

    aput-object v7, v2, v6

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v4

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v9

    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto :goto_0

    :cond_8
    new-array v2, v8, [Lee/a;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lee/a;

    aput-object v7, v2, v6

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v4

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lee/a;

    aput-object v6, v2, v9

    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto :goto_0

    :cond_9
    invoke-static {v1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    :goto_0
    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v2, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lee/a;

    iget-object v8, v7, Lee/a;->a:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v9, Lmm/f;

    iget-object v7, v7, Lee/a;->b:Landroid/graphics/drawable/Drawable;

    invoke-direct {v9, v8, v7}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_a
    new-instance v2, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;

    invoke-direct {v2, v0, v3, v6, p1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;-><init>(Landroid/content/Context;ILjava/util/List;I)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :goto_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lee/a;

    iget-object v3, v3, Lee/a;->c:Ljava/lang/CharSequence;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/2addr v3, v4

    if-eqz v3, :cond_b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_c
    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v0, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v6, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lee/a;

    iget-object v1, v1, Lee/a;->c:Ljava/lang/CharSequence;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_d
    const-string v7, " / "

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x3e

    invoke-static/range {v6 .. v11}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lue/j1;->k:Ljava/util/List;

    invoke-static {v2, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v3, v3, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v3, v3, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_e
    iget-object p0, p0, Lue/j1;->j:Lum/f;

    invoke-interface {p0, v1, p1, v0}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_f
    const-string p0, "instance"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
