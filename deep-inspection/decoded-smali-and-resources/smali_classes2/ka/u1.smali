.class public final Lka/u1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lka/y1;

.field public final synthetic h:I

.field public final synthetic i:I

.field public final synthetic j:I


# direct methods
.method public constructor <init>(Lka/y1;III)V
    .locals 0

    iput-object p1, p0, Lka/u1;->e:Lka/y1;

    iput p2, p0, Lka/u1;->h:I

    iput p3, p0, Lka/u1;->i:I

    iput p4, p0, Lka/u1;->j:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lka/u1;->e:Lka/y1;

    invoke-virtual {v1}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget-boolean v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->B0:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "changeGrid "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v0, Lka/u1;->h:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " x "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lka/u1;->i:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->B0:Z

    const/4 v7, 0x0

    if-nez v3, :cond_0

    goto/16 :goto_a

    :cond_0
    iput v5, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    iput v6, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz v3, :cond_1

    iget-object v8, v3, Lha/q;->l:Landroid/graphics/Point;

    invoke-virtual {v8, v5, v6}, Landroid/graphics/Point;->set(II)V

    invoke-virtual {v3}, Lha/q;->d()V

    iget-object v3, v3, Lha/q;->r:Lcom/honeyspace/sdk/source/entity/IconStyle;

    iget-object v8, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getIconView()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v8

    invoke-interface {v8}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    invoke-virtual {v3, v8, v7}, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyHomeUpSetting(Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;Z)V

    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v8, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->y0:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    const/4 v10, 0x1

    xor-int/2addr v9, v10

    if-eqz v9, :cond_4

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lha/e;

    invoke-virtual {v11}, Lha/e;->d()I

    move-result v11

    :cond_2
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lha/e;

    invoke-virtual {v12}, Lha/e;->d()I

    move-result v12

    if-ge v11, v12, :cond_2

    move v11, v12

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_4
    move v11, v7

    :cond_5
    new-instance v9, Lan/c;

    invoke-direct {v9, v7, v11}, Lan/c;-><init>(II)V

    invoke-virtual {v9}, Lan/a;->u()Lan/b;

    move-result-object v9

    move v11, v7

    move v12, v11

    :goto_1
    iget-boolean v13, v9, Lan/b;->i:Z

    if-eqz v13, :cond_18

    invoke-virtual {v9}, Lnm/t;->a()I

    move-result v13

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_8

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v17, v4

    check-cast v17, Lha/e;

    invoke-virtual/range {v17 .. v17}, Lha/e;->d()I

    move-result v7

    if-ne v7, v13, :cond_6

    move v7, v10

    goto :goto_3

    :cond_6
    const/4 v7, 0x0

    :goto_3
    if-eqz v7, :cond_7

    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    const/4 v7, 0x0

    goto :goto_2

    :cond_8
    iget v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    iget v7, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    mul-int/2addr v4, v7

    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lha/e;

    invoke-virtual {v13}, Lha/e;->a()Lha/e;

    move-result-object v15

    invoke-virtual {v13}, Lha/e;->e()I

    move-result v17

    add-int v17, v17, v12

    rem-int v10, v17, v4

    invoke-virtual {v15, v10}, Lha/e;->h(I)V

    invoke-virtual {v13}, Lha/e;->e()I

    move-result v10

    add-int/2addr v10, v12

    div-int/2addr v10, v4

    add-int/2addr v10, v11

    invoke-virtual {v15, v10}, Lha/e;->g(I)V

    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v10, 0x1

    goto :goto_4

    :cond_9
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    const/4 v7, 0x1

    xor-int/2addr v4, v7

    if-eqz v4, :cond_17

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/2addr v4, v12

    mul-int v7, v5, v6

    if-le v4, v7, :cond_13

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_12

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lha/e;

    invoke-virtual {v7}, Lha/e;->d()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    :cond_a
    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lha/e;

    invoke-virtual {v10}, Lha/e;->d()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v11

    if-gez v11, :cond_a

    move-object v7, v10

    goto :goto_5

    :cond_b
    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v11

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_c
    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v12, v10

    check-cast v12, Lha/e;

    invoke-virtual {v12}, Lha/e;->d()I

    move-result v12

    if-ne v12, v11, :cond_d

    const/4 v12, 0x1

    goto :goto_7

    :cond_d
    const/4 v12, 0x0

    :goto_7
    if-eqz v12, :cond_c

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_e
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lha/e;

    invoke-virtual {v7}, Lha/e;->e()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    :cond_f
    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_10

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lha/e;

    invoke-virtual {v10}, Lha/e;->e()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v12

    if-gez v12, :cond_f

    move-object v7, v10

    goto :goto_8

    :cond_10
    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v4

    const/4 v7, 0x1

    add-int/lit8 v12, v4, 0x1

    move v10, v7

    const/4 v7, 0x0

    goto/16 :goto_1

    :cond_11
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_12
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_13
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_16

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lha/e;

    invoke-virtual {v7}, Lha/e;->d()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    :cond_14
    :goto_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_15

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lha/e;

    invoke-virtual {v10}, Lha/e;->d()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v11

    if-gez v11, :cond_14

    move-object v7, v10

    goto :goto_9

    :cond_15
    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v4

    const/4 v7, 0x1

    add-int/lit8 v11, v4, 0x1

    move v10, v7

    const/4 v7, 0x0

    const/4 v12, 0x0

    goto/16 :goto_1

    :cond_16
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_17
    const/4 v7, 0x0

    const/4 v10, 0x1

    goto/16 :goto_1

    :cond_18
    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v4}, Landroidx/databinding/ObservableArrayList;->clear()V

    const-string v5, "changeGrid, clear items"

    invoke-static {v2, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Landroidx/databinding/ObservableArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->B()Z

    move-result v3

    if-eqz v3, :cond_19

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D0(Z)V

    :cond_19
    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C0:Z

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D0:Lma/j;

    if-eqz v3, :cond_1a

    invoke-virtual {v3}, Lma/j;->invoke()Ljava/lang/Object;

    :cond_1a
    const/4 v3, 0x0

    iput-object v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D0:Lma/j;

    const-string v3, "changeGrid done"

    invoke-static {v2, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_a
    iget-object v1, v1, Lka/y1;->v:Lga/c;

    if-eqz v1, :cond_1b

    iget-object v1, v1, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    iget v0, v0, Lka/u1;->j:I

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(II)V

    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0

    :cond_1b
    const-string v0, "applistContainerBinding"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method
