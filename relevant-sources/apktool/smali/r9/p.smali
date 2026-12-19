.class public final Lr9/p;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/view/View$DragShadowBuilder;Ljava/util/ArrayList;Lic/t;)V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, Lr9/p;->e:I

    .line 1
    iput-object p1, p0, Lr9/p;->i:Ljava/lang/Object;

    iput-object p2, p0, Lr9/p;->h:Ljava/lang/Object;

    iput-object p3, p0, Lr9/p;->j:Ljava/lang/Object;

    iput-object p4, p0, Lr9/p;->k:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p5, p0, Lr9/p;->e:I

    iput-object p1, p0, Lr9/p;->h:Ljava/lang/Object;

    iput-object p2, p0, Lr9/p;->i:Ljava/lang/Object;

    iput-object p3, p0, Lr9/p;->j:Ljava/lang/Object;

    iput-object p4, p0, Lr9/p;->k:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lr9/p;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lr9/p;->invoke()V

    return-object v0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lr9/p;->invoke()V

    return-object v0

    .line 3
    :pswitch_2
    invoke-virtual {p0}, Lr9/p;->invoke()V

    return-object v0

    .line 4
    :pswitch_3
    invoke-virtual {p0}, Lr9/p;->invoke()V

    return-object v0

    .line 5
    :pswitch_4
    invoke-virtual {p0}, Lr9/p;->invoke()V

    return-object v0

    .line 6
    :pswitch_5
    invoke-virtual {p0}, Lr9/p;->invoke()V

    return-object v0

    .line 7
    :pswitch_6
    invoke-virtual {p0}, Lr9/p;->invoke()V

    return-object v0

    .line 8
    :pswitch_7
    iget-object v0, p0, Lr9/p;->h:Ljava/lang/Object;

    check-cast v0, Lr9/q;

    iget-object v1, p0, Lr9/p;->i:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "v.context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-virtual {v0, v1}, Lr9/q;->f(Landroid/content/Context;)V

    .line 10
    iget-object v1, p0, Lr9/p;->j:Ljava/lang/Object;

    check-cast v1, Ld9/z0;

    .line 11
    iget-object v0, v0, Lr9/q;->k:Landroid/graphics/Insets;

    .line 12
    invoke-virtual {v1, v0}, Ld9/z0;->c(Landroid/graphics/Insets;)V

    .line 13
    iget-object p0, p0, Lr9/p;->k:Ljava/lang/Object;

    check-cast p0, Landroid/view/WindowInsets;

    return-object p0

    .line 14
    :goto_0
    invoke-virtual {p0}, Lr9/p;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 17

    move-object/from16 v0, p0

    iget v1, v0, Lr9/p;->e:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget-object v5, v0, Lr9/p;->k:Ljava/lang/Object;

    iget-object v6, v0, Lr9/p;->j:Ljava/lang/Object;

    iget-object v7, v0, Lr9/p;->i:Ljava/lang/Object;

    iget-object v0, v0, Lr9/p;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_9

    .line 15
    :pswitch_0
    check-cast v0, Leb/w0;

    const-string v1, "onBackPressed"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 16
    check-cast v7, Leb/w2;

    check-cast v6, Landroid/content/Context;

    check-cast v5, Lcom/honeyspace/common/utils/AccessibilityUtils;

    .line 17
    invoke-virtual {v7, v6, v5, v4}, Leb/w2;->e(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)V

    return-void

    .line 18
    :pswitch_1
    check-cast v0, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    check-cast v7, Landroid/graphics/Bitmap;

    check-cast v6, Ljava/util/List;

    check-cast v5, Leb/o0;

    invoke-virtual {v5}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/model/FolderStyle;->getIconSize()I

    move-result v1

    invoke-virtual {v0, v7, v6, v1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->updateIconWithBg(Landroid/graphics/Bitmap;Ljava/util/List;I)V

    return-void

    .line 19
    :pswitch_2
    move-object v8, v0

    check-cast v8, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    check-cast v7, Lcom/honeyspace/sdk/source/entity/FolderItem;

    check-cast v6, Lha/e;

    .line 20
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v0

    .line 22
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 23
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 24
    new-instance v7, Lha/c;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    const-string v9, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v3, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v9, -0x1

    invoke-direct {v7, v3, v9, v9}, Lha/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;II)V

    .line 25
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 26
    :cond_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    move v2, v4

    goto/16 :goto_6

    .line 27
    :cond_1
    invoke-virtual {v8}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->B()Z

    move-result v0

    iget-object v3, v8, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    if-nez v0, :cond_9

    .line 28
    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v4

    if-eqz v0, :cond_9

    .line 29
    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 30
    :cond_2
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lha/e;

    .line 31
    invoke-virtual {v7}, Lha/e;->d()I

    move-result v7

    invoke-virtual {v6}, Lha/e;->d()I

    move-result v9

    if-ne v7, v9, :cond_4

    move v7, v4

    goto :goto_1

    :cond_4
    move v7, v2

    :goto_1
    if-eqz v7, :cond_3

    move v4, v2

    :cond_5
    :goto_2
    if-eqz v4, :cond_9

    .line 32
    invoke-virtual {v6}, Lha/e;->d()I

    move-result v0

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lha/e;

    invoke-virtual {v7}, Lha/e;->d()I

    move-result v7

    :cond_6
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lha/e;

    invoke-virtual {v9}, Lha/e;->d()I

    move-result v9

    if-ge v7, v9, :cond_6

    move v7, v9

    goto :goto_3

    :cond_7
    if-le v0, v7, :cond_9

    .line 33
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lha/c;

    invoke-virtual {v6}, Lha/e;->d()I

    move-result v4

    .line 34
    iput v4, v0, Lha/c;->h:I

    .line 35
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lha/c;

    .line 36
    iput v2, v0, Lha/c;->i:I

    goto :goto_4

    .line 37
    :cond_8
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    .line 38
    :cond_9
    :goto_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lha/c;

    .line 39
    invoke-virtual {v8, v3, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->m(Ljava/util/ArrayList;Lha/e;)V

    goto :goto_5

    :cond_a
    :goto_6
    if-eqz v2, :cond_b

    goto :goto_7

    .line 40
    :cond_b
    invoke-virtual {v8}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n0()V

    .line 41
    sget-object v9, Lnm/o;->e:Lnm/o;

    .line 42
    iget-object v10, v8, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x70

    .line 43
    invoke-static/range {v8 .. v14}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->d0(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Ljava/util/List;ZZZI)V

    .line 44
    check-cast v5, Lum/a;

    if-eqz v5, :cond_c

    invoke-interface {v5}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_c
    :goto_7
    return-void

    .line 45
    :pswitch_3
    check-cast v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const-string v1, "dropToExistFolder notifyFolderItemsChanged doOnEnd"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 46
    check-cast v7, Ljava/util/List;

    check-cast v6, Ljava/util/List;

    invoke-static {v0, v7, v6}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->c(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Ljava/util/List;Ljava/util/List;)V

    .line 47
    check-cast v5, Lcom/honeyspace/ui/common/iconview/IconView;

    instance-of v0, v5, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v0, :cond_d

    move-object v3, v5

    check-cast v3, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    :cond_d
    if-eqz v3, :cond_e

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/FolderIconView;->doOnIconDropEnd()V

    :cond_e
    return-void

    .line 48
    :pswitch_4
    check-cast v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const-string v1, "dropToCreateFolder notifyFolderItemsChanged doOnEnd"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 49
    check-cast v7, Ljava/util/List;

    check-cast v6, Ljava/util/List;

    invoke-static {v0, v7, v6}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->c(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Ljava/util/List;Ljava/util/List;)V

    .line 50
    check-cast v5, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v5, :cond_10

    .line 51
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 52
    new-instance v0, Lka/s;

    invoke-direct {v0, v5, v2}, Lka/s;-><init>(Lcom/honeyspace/ui/common/iconview/FolderIconView;I)V

    invoke-virtual {v5, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_8

    .line 53
    :cond_f
    new-instance v0, Lka/s;

    invoke-direct {v0, v5, v4}, Lka/s;-><init>(Lcom/honeyspace/ui/common/iconview/FolderIconView;I)V

    const-wide/16 v1, 0x64

    invoke-virtual {v5, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_10
    :goto_8
    return-void

    .line 54
    :pswitch_5
    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    const-string v1, "playIconRemoveAnimation: finished!"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 55
    check-cast v7, Lka/q;

    check-cast v6, Lha/e;

    .line 56
    invoke-virtual {v7, v6}, Lka/q;->q(Lha/e;)Lmm/n;

    .line 57
    check-cast v5, Lcom/honeyspace/sdk/Honey;

    const/4 v0, 0x2

    iget-object v1, v7, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {v1, v5, v2, v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    return-void

    .line 58
    :pswitch_6
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    new-instance v1, Ls9/u;

    move-object v12, v0

    check-cast v12, Lu9/c;

    move-object v13, v7

    check-cast v13, Ls9/i0;

    move-object v14, v6

    check-cast v14, Landroid/content/Context;

    move-object v15, v5

    check-cast v15, Lc9/i0;

    const/16 v16, 0x0

    move-object v11, v1

    invoke-direct/range {v11 .. v16}, Ls9/u;-><init>(Lu9/c;Ls9/i0;Landroid/content/Context;Lc9/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    .line 59
    :goto_9
    check-cast v7, Landroid/view/View;

    check-cast v0, Landroid/view/View$DragShadowBuilder;

    invoke-virtual {v7, v0}, Landroid/view/View;->updateDragShadow(Landroid/view/View$DragShadowBuilder;)V

    const/4 v0, 0x4

    .line 60
    invoke-virtual {v7, v0}, Landroid/view/View;->setVisibility(I)V

    .line 61
    check-cast v6, Ljava/util/List;

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 63
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 64
    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    .line 65
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 66
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 67
    :cond_12
    check-cast v5, Lic/t;

    .line 68
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 69
    iget-object v2, v5, Lic/t;->C:Lcom/honeyspace/ui/common/entity/HoneyPot;

    .line 70
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_17

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/honeyspace/sdk/Honey;

    instance-of v8, v7, Lcom/honeyspace/sdk/Honey;

    if-eqz v8, :cond_15

    goto :goto_c

    :cond_15
    move-object v7, v3

    :goto_c
    if-eqz v7, :cond_16

    invoke-interface {v7}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v7

    goto :goto_d

    :cond_16
    move-object v7, v3

    :goto_d
    invoke-static {v7, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_14

    goto :goto_e

    :cond_17
    move-object v6, v3

    :goto_e
    check-cast v6, Lcom/honeyspace/sdk/Honey;

    if-eqz v6, :cond_13

    .line 71
    iget-object v1, v5, Lic/t;->C:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v1, v6, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney(Lcom/honeyspace/sdk/Honey;Z)Z

    goto :goto_b

    :cond_18
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
