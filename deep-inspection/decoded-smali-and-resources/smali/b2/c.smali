.class public final Lb2/c;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p5, p0, Lb2/c;->e:I

    iput-object p1, p0, Lb2/c;->h:Ljava/lang/Object;

    iput-object p2, p0, Lb2/c;->i:Ljava/lang/Object;

    iput-object p3, p0, Lb2/c;->j:Ljava/lang/Object;

    iput-object p4, p0, Lb2/c;->k:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 49

    move-object/from16 v0, p0

    sget-object v1, Lmm/n;->a:Lmm/n;

    iget v2, v0, Lb2/c;->e:I

    iget-object v3, v0, Lb2/c;->k:Ljava/lang/Object;

    iget-object v4, v0, Lb2/c;->j:Ljava/lang/Object;

    iget-object v5, v0, Lb2/c;->h:Ljava/lang/Object;

    iget-object v0, v0, Lb2/c;->i:Ljava/lang/Object;

    const/4 v6, 0x0

    const/4 v7, 0x0

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    move-object/from16 v2, p1

    check-cast v2, Ljava/util/Map;

    const-string v8, "permissionResult"

    invoke-static {v2, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    if-nez v10, :cond_0

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v8, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    invoke-interface {v8}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    const-string v8, "Content"

    if-eqz v2, :cond_5

    check-cast v5, Lc9/i0;

    iget-object v2, v5, Lc9/i0;->l:Ljava/util/List;

    check-cast v4, Landroid/content/Context;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lc9/x;

    new-instance v9, Ljava/io/File;

    iget-object v10, v5, Lc9/x;->a:Ljava/lang/String;

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_3

    iget-object v9, v5, Lc9/x;->a:Ljava/lang/String;

    new-array v10, v7, [Ljava/lang/String;

    invoke-static {v9, v10}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v9

    invoke-static {v9}, Ljava/nio/file/Files;->list(Ljava/nio/file/Path;)Ljava/util/stream/Stream;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/Optional;->isPresent()Z

    move-result v9

    if-nez v9, :cond_2

    :cond_3
    iget-object v0, v5, Lc9/x;->a:Ljava/lang/String;

    const-string v2, "launchIntent: not exist "

    invoke-static {v2, v0, v8}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v5, Lc9/x;->b:Ljava/lang/String;

    invoke-static {v4, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    :cond_4
    check-cast v0, Ls9/e;

    invoke-virtual {v0}, Ls9/e;->b()V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Ls9/j0;

    check-cast v3, Landroid/content/Intent;

    invoke-direct {v10, v3, v4, v0, v6}, Ls9/j0;-><init>(Landroid/content/Intent;Landroid/content/Context;Ls9/e;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_1

    :cond_5
    check-cast v5, Lc9/i0;

    invoke-virtual {v5}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v0

    const-string v2, "launchIntent: permission denied "

    invoke-static {v2, v0, v8}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-object v1

    :pswitch_1
    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const-string v8, "selectedSet"

    if-eqz v2, :cond_7

    move-object v9, v5

    check-cast v9, Lb2/d;

    iget-object v9, v9, Lb2/d;->b:Ljava/util/HashSet;

    if-eqz v9, :cond_6

    check-cast v0, Lp2/c;

    invoke-virtual {v0}, Lp2/c;->f()Ln2/c;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_6
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_7
    move-object v9, v5

    check-cast v9, Lb2/d;

    iget-object v9, v9, Lb2/d;->b:Ljava/util/HashSet;

    if-eqz v9, :cond_e

    check-cast v0, Lp2/c;

    invoke-virtual {v0}, Lp2/c;->f()Ln2/c;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    :goto_2
    check-cast v4, Landroidx/picker/loader/select/SelectableItem;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroidx/picker/features/observable/ObservableProperty;->setValueSilence(Ljava/lang/Object;)V

    check-cast v3, Ljava/util/List;

    check-cast v5, Lb2/d;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmm/f;

    iget-object v3, v2, Lmm/f;->e:Ljava/lang/Object;

    check-cast v3, Lp2/c;

    iget-object v2, v2, Lmm/f;->h:Ljava/lang/Object;

    check-cast v2, Landroidx/picker/loader/select/SelectableItem;

    invoke-virtual {v3}, Lp2/c;->j()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-virtual {v3}, Lp2/c;->g()Z

    move-result v4

    if-nez v4, :cond_8

    :cond_9
    iget-object v4, v5, Lb2/d;->b:Ljava/util/HashSet;

    if-eqz v4, :cond_c

    invoke-virtual {v4}, Ljava/util/HashSet;->size()I

    move-result v4

    iget v9, v5, Lb2/d;->a:I

    if-lt v4, v9, :cond_a

    const/4 v4, 0x1

    goto :goto_4

    :cond_a
    move v4, v7

    :goto_4
    if-eqz v4, :cond_b

    invoke-virtual {v2}, Landroidx/picker/loader/select/SelectableItem;->isSelected()Z

    move-result v2

    if-nez v2, :cond_b

    const/4 v2, 0x1

    goto :goto_5

    :cond_b
    move v2, v7

    :goto_5
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-object v3, v3, Lp2/c;->f:Landroidx/picker/features/observable/UpdateObservableProperty;

    invoke-virtual {v3, v2}, Landroidx/picker/features/observable/ObservableProperty;->setValueSilence(Ljava/lang/Object;)V

    goto :goto_3

    :cond_c
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_d
    return-object v1

    :cond_e
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :goto_6
    move-object/from16 v2, p1

    check-cast v2, Ljava/util/List;

    const-string v8, "taskThumbnailData"

    invoke-static {v2, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcc/f;

    check-cast v0, Lfc/o;

    iget-object v8, v0, Lfc/o;->a:Ljava/util/List;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "setSceneData: tasks = "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    check-cast v4, Lkotlin/jvm/internal/z;

    iget-object v8, v5, Lcc/f;->e:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v8

    if-eqz v8, :cond_f

    invoke-virtual {v8}, Landroid/view/Display;->getRotation()I

    move-result v8

    goto :goto_7

    :cond_f
    move v8, v7

    :goto_7
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, v5, Lcc/f;->e:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v10

    iget v10, v10, Landroid/content/res/Configuration;->orientation:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    check-cast v3, Landroid/content/res/Resources;

    iget-object v11, v0, Lfc/o;->a:Ljava/util/List;

    const-string v12, "tasks"

    invoke-static {v11, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lfc/o;->b:Lcom/honeyspace/ui/common/util/SplitBounds;

    const-string v12, "splitBounds"

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v12, "res"

    invoke-static {v3, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getThumbnail(Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    invoke-static {v12, v11}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->readyToCreateSceneType(Ljava/util/List;Ljava/util/List;)Z

    move-result v12

    if-nez v12, :cond_10

    move-object/from16 v16, v1

    goto/16 :goto_16

    :cond_10
    const v6, 0x7f0705f8

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    int-to-float v6, v6

    const v12, 0x7f0705f7

    invoke-virtual {v3, v12}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    int-to-float v3, v3

    div-float v12, v6, v3

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getAppearance(Ljava/util/List;)Ljava/util/List;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->isRealSnapshot(Ljava/util/List;)Ljava/util/List;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v9}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isLargeDisplay(Landroid/content/Context;)Z

    move-result v13

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getRotation(Ljava/util/List;)Ljava/util/List;

    move-result-object v14

    invoke-interface {v14, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-static {v13, v8, v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getDeltaRotation(ZII)I

    move-result v7

    new-instance v8, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/SplitBounds;->getSceneRatio()Lcom/honeyspace/ui/common/util/PercentRatio;

    move-result-object v13

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/SplitBounds;->getDividerRatio()Lcom/honeyspace/ui/common/util/PercentRatio;

    move-result-object v14

    invoke-direct {v8, v13, v14}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;-><init>(Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;)V

    invoke-static {v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isOrthogonal(I)Z

    move-result v13

    invoke-virtual {v8, v13}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->swap(Z)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    move-result-object v8

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v13

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->getDividerRatio()Lcom/honeyspace/ui/common/util/PercentRatio;

    move-result-object v14

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v15

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v0

    move-object/from16 v16, v1

    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 p0, v4

    const-string v4, "windowingMode = "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v1

    const/4 v4, 0x0

    const/4 v13, 0x1

    if-ne v1, v13, :cond_11

    sget-object v0, Lcom/honeyspace/ui/common/taskScene/SingleType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/SingleType;

    goto/16 :goto_c

    :cond_11
    invoke-virtual {v14}, Lcom/honeyspace/ui/common/util/PercentRatio;->getVertical()F

    move-result v1

    cmpg-float v1, v1, v4

    if-nez v1, :cond_12

    const/4 v1, 0x1

    goto :goto_8

    :cond_12
    const/4 v1, 0x0

    :goto_8
    if-eqz v1, :cond_14

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/util/PercentRatio;->getHorizontal()F

    move-result v1

    cmpg-float v1, v1, v4

    if-nez v1, :cond_13

    const/4 v1, 0x1

    goto :goto_9

    :cond_13
    const/4 v1, 0x0

    :goto_9
    if-nez v1, :cond_14

    sget-object v0, Lcom/honeyspace/ui/common/taskScene/HorizontalType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/HorizontalType;

    goto :goto_c

    :cond_14
    invoke-virtual {v14}, Lcom/honeyspace/ui/common/util/PercentRatio;->getVertical()F

    move-result v1

    cmpg-float v1, v1, v4

    if-nez v1, :cond_15

    const/4 v1, 0x1

    goto :goto_a

    :cond_15
    const/4 v1, 0x0

    :goto_a
    if-nez v1, :cond_17

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/util/PercentRatio;->getHorizontal()F

    move-result v1

    cmpg-float v1, v1, v4

    if-nez v1, :cond_16

    const/4 v1, 0x1

    goto :goto_b

    :cond_16
    const/4 v1, 0x0

    :goto_b
    if-eqz v1, :cond_17

    sget-object v0, Lcom/honeyspace/ui/common/taskScene/VerticalType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/VerticalType;

    goto :goto_c

    :cond_17
    if-nez v15, :cond_18

    const/16 v1, 0x20

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v1

    if-eqz v1, :cond_18

    sget-object v0, Lcom/honeyspace/ui/common/taskScene/LeftType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/LeftType;

    goto :goto_c

    :cond_18
    if-eqz v15, :cond_19

    const/16 v1, 0x40

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v1

    if-eqz v1, :cond_19

    sget-object v0, Lcom/honeyspace/ui/common/taskScene/TopType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/TopType;

    goto :goto_c

    :cond_19
    if-nez v15, :cond_1a

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v1

    if-eqz v1, :cond_1a

    sget-object v0, Lcom/honeyspace/ui/common/taskScene/RightType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/RightType;

    goto :goto_c

    :cond_1a
    if-eqz v15, :cond_1b

    const/16 v1, 0x10

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v0

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/honeyspace/ui/common/taskScene/BottomType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/BottomType;

    goto :goto_c

    :cond_1b
    sget-object v0, Lcom/honeyspace/ui/common/taskScene/SingleType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/SingleType;

    :goto_c
    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v4}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v14, 0x0

    :goto_d
    if-ge v14, v4, :cond_1c

    sget-object v15, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    goto :goto_d

    :cond_1c
    const/4 v4, 0x1

    invoke-static {v2, v4, v1, v4, v13}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFitType(Ljava/util/List;ZIZLjava/util/List;)Ljava/util/List;

    move-result-object v1

    sget-object v13, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v13

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    invoke-static {v2, v13, v4, v10, v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFitScale(Ljava/util/List;ZZIZ)Ljava/util/List;

    move-result-object v4

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v13, "deltaRotation = "

    invoke-direct {v10, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ", sceneType = "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, " \nsceneBoundInfo = "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v10, Landroid/graphics/RectF;

    iget-object v13, v5, Lcc/f;->i:Lmm/j;

    invoke-virtual {v13}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v14}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v14

    invoke-direct {v10, v14}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v13}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v13}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v13

    invoke-static {v13}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRectF(Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object v13

    new-instance v14, Landroid/graphics/RectF;

    invoke-direct {v14}, Landroid/graphics/RectF;-><init>()V

    invoke-static {v14, v6, v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setSize(Landroid/graphics/RectF;FF)Landroid/graphics/RectF;

    move-result-object v14

    new-instance v15, Landroid/graphics/PointF;

    move/from16 p1, v12

    const/4 v12, 0x0

    invoke-direct {v15, v12, v12}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v12, Landroid/graphics/RectF;

    invoke-direct {v12}, Landroid/graphics/RectF;-><init>()V

    invoke-static {v12, v6, v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setSize(Landroid/graphics/RectF;FF)Landroid/graphics/RectF;

    move-result-object v12

    move/from16 v26, v3

    new-instance v3, Landroid/graphics/PointF;

    move/from16 v27, v6

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v6, v6}, Landroid/graphics/PointF;-><init>(FF)V

    sget-object v39, Lf9/y1;->z:Lf9/y1;

    const/4 v6, 0x0

    move-object/from16 v44, v9

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    move-object/from16 v45, v11

    new-instance v11, Lmm/f;

    invoke-direct {v11, v9, v6}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    move-object/from16 v46, v5

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getThumbnail(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    move-object/from16 v28, v6

    invoke-static {v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isOrthogonal(I)Z

    move-result v6

    invoke-static {v5, v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getBitmapSize(Ljava/util/List;Z)Ljava/util/List;

    move-result-object v5

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->hasStage(Ljava/util/List;)Z

    move-result v6

    move-object/from16 v29, v9

    invoke-static {v6, v8, v0, v10, v13}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFullSceneBoundInfo(ZLcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/taskScene/SceneType;Landroid/graphics/RectF;Landroid/graphics/RectF;)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    move-result-object v9

    invoke-static {v6, v8, v0, v10, v13}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getShrinkSceneBoundInfo(ZLcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/taskScene/SceneType;Landroid/graphics/RectF;Landroid/graphics/RectF;)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    move-result-object v8

    move-object/from16 v30, v11

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getInsets(Ljava/util/List;)Ljava/util/List;

    move-result-object v11

    invoke-static {v11, v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->rotate(Ljava/util/List;I)Ljava/util/List;

    move-result-object v11

    move/from16 v47, v7

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getScale(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    invoke-static {v11, v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scale(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    invoke-static {v10, v13}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v11

    invoke-static {v11, v8}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->splitQuarter(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;)Ljava/util/List;

    move-result-object v11

    move-object/from16 v48, v2

    invoke-static {v10, v9}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->splitQuarter(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;)Ljava/util/List;

    move-result-object v2

    move-object/from16 v31, v9

    invoke-virtual {v0, v11}, Lcom/honeyspace/ui/common/taskScene/SceneType;->getSplitRegion(Ljava/util/List;)Ljava/util/List;

    move-result-object v9

    invoke-static {v9, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaleSize(Ljava/util/List;Landroid/graphics/PointF;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Ljava/util/List;)Ljava/util/List;

    move-result-object v18

    const/16 v20, 0x0

    const/16 v21, 0x8

    const/16 v22, 0x0

    move-object/from16 v17, v7

    move-object/from16 v19, v1

    invoke-static/range {v17 .. v22}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->getSrcShrinkCropBounds$default(Ljava/util/List;Ljava/util/List;Ljava/util/List;IILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const/16 v23, 0x0

    const/16 v24, 0x40

    const/16 v25, 0x0

    move-object/from16 v17, v5

    move-object/from16 v18, v11

    move-object/from16 v19, v2

    move/from16 v20, v6

    move-object/from16 v21, v0

    move-object/from16 v22, v1

    invoke-static/range {v17 .. v25}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->getSrcFullCropBounds$default(Ljava/util/List;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/ui/common/taskScene/SceneType;Ljava/util/List;IILjava/lang/Object;)Ljava/util/List;

    move-result-object v33

    invoke-static {v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Ljava/util/List;)Ljava/util/List;

    move-result-object v20

    move-object/from16 v17, v14

    move-object/from16 v18, v8

    move-object/from16 v19, v0

    move-object/from16 v21, v1

    move-object/from16 v22, v4

    invoke-static/range {v17 .. v22}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->getDestShrinkCropBounds(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/taskScene/SceneType;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v34

    invoke-static {v10, v13}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v9

    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v17

    div-float v9, v9, v17

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v17

    div-float v7, v7, v17

    invoke-static {v13, v15}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v13

    invoke-static {v13, v9, v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scale(Landroid/graphics/RectF;FF)Landroid/graphics/RectF;

    move-result-object v7

    invoke-static {v14, v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v7

    invoke-static {v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Ljava/util/List;)Ljava/util/List;

    move-result-object v9

    invoke-static {v12}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Landroid/graphics/RectF;)F

    move-result v12

    invoke-static {v10}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Landroid/graphics/RectF;)F

    move-result v10

    div-float/2addr v12, v10

    invoke-static {v9, v12}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Ljava/util/List;F)Ljava/util/List;

    move-result-object v21

    move-object/from16 v17, v14

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v31

    move/from16 v22, v6

    move-object/from16 v23, v0

    move-object/from16 v24, v1

    move-object/from16 v25, v4

    invoke-static/range {v17 .. v25}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->getDestFullCropBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Ljava/util/List;ZLcom/honeyspace/ui/common/taskScene/SceneType;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v35

    invoke-static {v14, v8}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->splitQuarter(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/taskScene/SceneType;->getSplitRegion(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-static {v6, v11, v2, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getLaunchDestBounds(ZLjava/util/List;Ljava/util/List;Lcom/honeyspace/ui/common/taskScene/SceneType;)Ljava/util/List;

    move-result-object v2

    invoke-static {v5, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getLaunchClipInsets(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-static {v14, v8}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->splitQuarter(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/common/taskScene/SceneType;->getSplitRegion(Ljava/util/List;)Ljava/util/List;

    move-result-object v36

    move/from16 v21, v6

    move-object/from16 v22, v0

    invoke-static/range {v17 .. v22}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->getDestFullBgCropBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;ZLcom/honeyspace/ui/common/taskScene/SceneType;)Ljava/util/List;

    move-result-object v37

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    invoke-static {v6, v14, v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v38, v5

    check-cast v38, Landroid/graphics/RectF;

    new-instance v5, Li1/a;

    const/16 v7, 0x12

    move-object/from16 v8, v30

    invoke-direct {v5, v7, v0, v8}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v7, Lcc/d;

    move-object/from16 v8, v48

    invoke-direct {v7, v8}, Lcc/d;-><init>(Ljava/util/List;)V

    invoke-static {v6, v5, v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->ifElse(ZLum/a;Lum/a;)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v40, v5

    check-cast v40, Ljava/util/List;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/RectF;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v6, v7, v7}, Landroid/graphics/RectF;->inset(FF)V

    goto :goto_e

    :cond_1d
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-interface/range {v36 .. v36}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/RectF;

    invoke-virtual {v7, v5, v5}, Landroid/graphics/RectF;->inset(FF)V

    goto :goto_f

    :cond_1e
    invoke-virtual/range {v29 .. v29}, Ljava/lang/Number;->floatValue()F

    move-result v42

    invoke-virtual/range {v28 .. v28}, Ljava/lang/Number;->floatValue()F

    move-result v43

    new-instance v5, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    const/16 v41, 0x0

    move-object/from16 v28, v5

    move-object/from16 v29, v1

    move-object/from16 v30, v2

    move-object/from16 v31, v4

    move-object/from16 v32, v3

    invoke-direct/range {v28 .. v43}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFF)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sceneStateInfo = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, v46

    invoke-static {v2, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    invoke-static {v8}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getThumbnail(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getBitmapSize(Ljava/util/List;Z)Ljava/util/List;

    move-result-object v2

    move/from16 v4, v47

    invoke-static {v4, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRotateMatrix(ILjava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    invoke-static {v8}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getThumbnail(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    move-object/from16 v8, v45

    invoke-static {v8, v7}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v6, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_10
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1f

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/systemui/shared/recents/model/Task;

    iget-boolean v10, v10, Lcom/android/systemui/shared/recents/model/Task;->isLocked:Z

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_1f
    const-string v9, "<this>"

    invoke-static {v4, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v4, v7}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_11
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_22

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v11, v3, 0x1

    if-ltz v3, :cond_21

    check-cast v10, Landroid/graphics/Bitmap;

    if-eqz v10, :cond_20

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->prepareToDraw()V

    new-instance v12, Landroid/graphics/Paint;

    const/4 v13, 0x1

    invoke-direct {v12, v13}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v14, Landroid/graphics/BitmapShader;

    sget-object v15, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v10, v15, v13}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v10

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v14, v10, v13, v13}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_20

    goto :goto_12

    :cond_20
    const/4 v12, 0x0

    :goto_12
    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v3, v11

    goto :goto_11

    :cond_21
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_22
    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v8, v7}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_13
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_23

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/systemui/shared/recents/model/Task;

    iget v9, v9, Lcom/android/systemui/shared/recents/model/Task;->colorBackground:I

    const/high16 v10, -0x1000000

    or-int/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_23
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v8, v7}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v4, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_14
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_24

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/systemui/shared/recents/model/Task;

    invoke-virtual/range {v44 .. v44}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcom/honeyspace/ui/common/R$color;->task_scene_freeform_background_color:I

    const/4 v10, 0x0

    invoke-virtual {v8, v9, v10}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_24
    const/4 v7, 0x0

    invoke-virtual {v0, v3, v4}, Lcom/honeyspace/ui/common/taskScene/SceneType;->getSceneBackgroundColor(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getBackgroundPaints(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v0, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    sget v3, Lcom/honeyspace/ui/common/R$color;->split_divider_background:I

    move-object/from16 v4, v44

    invoke-virtual {v4, v3}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestStageCropBounds()Landroid/graphics/RectF;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_25

    move-object v8, v0

    goto :goto_15

    :cond_25
    move-object v8, v7

    :goto_15
    move/from16 v0, v27

    float-to-int v0, v0

    move/from16 v3, v26

    float-to-int v3, v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v3, "createBitmap(\n          \u2026onfig.ARGB_8888\n        )"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    move/from16 v4, p1

    if-eqz v8, :cond_26

    invoke-virtual {v5, v4}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getAlpha(F)I

    move-result v7

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestStageCropBounds()Landroid/graphics/RectF;

    move-result-object v10

    invoke-virtual {v5, v4}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getCornerRadius(F)F

    move-result v11

    const/4 v12, 0x0

    const/16 v13, 0x8

    const/4 v14, 0x0

    move-object v9, v3

    invoke-static/range {v8 .. v14}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->drawPath$default(Landroid/graphics/Paint;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Matrix;ILjava/lang/Object;)V

    :cond_26
    invoke-virtual {v5, v4}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestBgCropBounds(F)Ljava/util/List;

    move-result-object v8

    invoke-virtual {v5, v4}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getCornerRadius(F)F

    move-result v9

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v13, 0x0

    const/4 v12, 0x0

    move-object v7, v3

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->drawPath$default(Ljava/util/List;Landroid/graphics/Canvas;Ljava/util/List;FLandroid/graphics/Matrix;ILjava/lang/Object;)V

    invoke-virtual {v5, v4}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getPositionMatrix(F)Ljava/util/List;

    move-result-object v6

    invoke-static {v2, v6, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setLocalMatrix(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v9

    invoke-virtual {v5, v4}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestCropBounds(F)Ljava/util/List;

    move-result-object v11

    invoke-virtual {v5, v4}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getCornerRadius(F)F

    move-result v12

    const/16 v14, 0x8

    const/4 v15, 0x0

    move-object v10, v3

    invoke-static/range {v9 .. v15}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->drawPath$default(Ljava/util/List;Landroid/graphics/Canvas;Ljava/util/List;FLandroid/graphics/Matrix;ILjava/lang/Object;)V

    move-object/from16 v4, p0

    move-object v6, v0

    :goto_16
    iput-object v6, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    return-object v16

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
