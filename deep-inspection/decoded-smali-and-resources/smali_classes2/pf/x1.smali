.class public final Lpf/x1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/common/Outcome;

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/Outcome;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
    .locals 0

    iput-object p1, p0, Lpf/x1;->e:Lcom/honeyspace/ui/common/Outcome;

    iput-object p2, p0, Lpf/x1;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lpf/x1;->e:Lcom/honeyspace/ui/common/Outcome;

    check-cast v1, Lcom/honeyspace/ui/common/Outcome$PartialComplete;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$PartialComplete;->getFirstLoadingComplete()Z

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$PartialComplete;->getRank()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "page complete "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v0, v0, Lpf/x1;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X1:Z

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i0:Ljava/util/ArrayList;

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    if-eqz v3, :cond_0

    invoke-virtual {v6, v4}, Landroidx/databinding/ObservableArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_c

    :cond_0
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$PartialComplete;->getRank()I

    move-result v3

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Point;

    if-eqz v7, :cond_d

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_1
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Llf/i0;

    invoke-virtual {v12}, Llf/i0;->c()I

    move-result v12

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v13

    if-ne v12, v13, :cond_2

    const/4 v12, 0x1

    goto :goto_1

    :cond_2
    const/4 v12, 0x0

    :goto_1
    if-eqz v12, :cond_1

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    iget v10, v7, Landroid/graphics/Point;->x:I

    iget v11, v7, Landroid/graphics/Point;->y:I

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Llf/i0;

    invoke-virtual {v13}, Llf/i0;->d()I

    move-result v14

    invoke-virtual {v13}, Llf/i0;->getSpanX()I

    move-result v15

    add-int/2addr v15, v14

    invoke-static {v10, v15}, Ljava/lang/Integer;->max(II)I

    move-result v10

    invoke-virtual {v13}, Llf/i0;->e()I

    move-result v14

    invoke-virtual {v13}, Llf/i0;->getSpanY()I

    move-result v13

    add-int/2addr v13, v14

    invoke-static {v11, v13}, Ljava/lang/Integer;->max(II)I

    move-result v11

    goto :goto_2

    :cond_4
    iget v12, v7, Landroid/graphics/Point;->x:I

    if-ne v10, v12, :cond_5

    iget v13, v7, Landroid/graphics/Point;->y:I

    if-ne v11, v13, :cond_5

    goto/16 :goto_9

    :cond_5
    iget v13, v7, Landroid/graphics/Point;->y:I

    const-string v14, "handleOutsidePageItems current grid : "

    const-string v15, " x "

    const-string v8, " , item grid : "

    invoke-static {v14, v12, v15, v13, v8}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v8, Lpf/a;

    new-instance v12, Landroid/graphics/Point;

    invoke-direct {v12, v10, v11}, Landroid/graphics/Point;-><init>(II)V

    const/4 v10, 0x0

    iget-object v11, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    invoke-direct {v8, v9, v12, v11, v10}, Lpf/a;-><init>(Ljava/util/ArrayList;Landroid/graphics/Point;Lmf/b;Lum/a;)V

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    const/4 v10, 0x0

    invoke-virtual {v8, v9, v7, v10}, Lpf/a;->d(Landroid/content/Context;Landroid/graphics/Point;Z)Ljava/util/ArrayList;

    move-result-object v7

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_6
    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Llf/i0;

    invoke-virtual {v13}, Llf/i0;->c()I

    move-result v13

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v14

    if-ne v13, v14, :cond_7

    const/4 v13, 0x1

    goto :goto_4

    :cond_7
    move v13, v10

    :goto_4
    if-eqz v13, :cond_6

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Llf/i0;

    move-object v12, v11

    check-cast v12, Ljf/q;

    invoke-virtual {v12, v9}, Ljf/q;->D(Llf/i0;)V

    goto :goto_5

    :cond_9
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_a
    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_c

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Llf/i0;

    invoke-virtual {v11}, Llf/i0;->c()I

    move-result v11

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v12

    if-eq v11, v12, :cond_b

    const/4 v11, 0x1

    goto :goto_7

    :cond_b
    move v11, v10

    :goto_7
    if-eqz v11, :cond_a

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_c
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Llf/i0;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Llf/i0;->f(I)V

    goto :goto_8

    :cond_d
    :goto_9
    const/4 v10, 0x0

    :cond_e
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_f
    :goto_a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Llf/i0;

    invoke-virtual {v8}, Llf/i0;->c()I

    move-result v8

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$PartialComplete;->getRank()I

    move-result v9

    invoke-virtual {v0, v9}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v9

    if-ne v8, v9, :cond_10

    const/4 v8, 0x1

    goto :goto_b

    :cond_10
    move v8, v10

    :goto_b
    if-eqz v8, :cond_f

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_11
    invoke-virtual {v6, v3}, Landroidx/databinding/ObservableArrayList;->addAll(Ljava/util/Collection;)Z

    :goto_c
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z1:Lpf/m;

    iget-object v1, v1, Lpf/m;->b:Lmf/a;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z1:Lpf/m;

    iget-object v1, v1, Lpf/m;->b:Lmf/a;

    sget-object v3, Lmf/a;->e:Lmf/a;

    if-ne v1, v3, :cond_12

    if-eqz v2, :cond_12

    const-string v1, "load except default"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Lcom/honeyspace/ui/common/widget/a;

    const/16 v2, 0x12

    invoke-direct {v1, v2, v0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->F:Lcom/honeyspace/sdk/HoneySystemController;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneySystemController;->runTheRest(Ljava/lang/Runnable;)V

    :cond_12
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
