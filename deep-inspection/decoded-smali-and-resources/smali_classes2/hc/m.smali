.class public final synthetic Lhc/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhc/h0;

.field public final synthetic i:Lfc/i;


# direct methods
.method public synthetic constructor <init>(Lhc/h0;Lfc/i;I)V
    .locals 0

    iput p3, p0, Lhc/m;->e:I

    iput-object p1, p0, Lhc/m;->h:Lhc/h0;

    iput-object p2, p0, Lhc/m;->i:Lfc/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    iget v1, v0, Lhc/m;->e:I

    const/4 v7, 0x1

    const-string v2, "view"

    iget-object v8, v0, Lhc/m;->i:Lfc/i;

    const-string v3, "$item"

    iget-object v9, v0, Lhc/m;->h:Lhc/h0;

    const-string v0, "this$0"

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Lhc/h0;->h()Lcom/honeyspace/common/log/SALogging;

    move-result-object v10

    iget-object v0, v9, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v11

    const-string v12, "900"

    const-string v13, "D012"

    invoke-virtual {v8}, Lfc/i;->c()I

    move-result v14

    const-string v15, "HotseatLocation"

    invoke-virtual {v8}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v16

    invoke-virtual/range {v10 .. v16}, Lcom/honeyspace/common/log/SALogging;->loggingForLaunchingIconDeX(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    iget-object v0, v9, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->v()V

    invoke-static {v6, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->w(Landroid/view/View;)V

    invoke-virtual {v8}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-virtual {v8}, Lfc/i;->c()I

    move-result v4

    const/4 v5, 0x0

    move-object v0, v9

    move-object/from16 v1, p1

    move-object v3, v8

    invoke-virtual/range {v0 .. v5}, Lhc/h0;->n(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;Lfc/i;IZ)Z

    new-instance v0, Lp8/t;

    const/16 v1, 0x9

    invoke-direct {v0, v9, v6, v1, v8}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v1, v9, Lhc/h0;->G:Lic/w;

    invoke-virtual {v1, v0}, Lic/w;->d(Lp8/t;)V

    return v7

    :goto_0
    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v9, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDragging()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "Now dragging."

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_0
    iget-object v0, v9, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->n0:Lcom/honeyspace/sdk/HoneyState;

    instance-of v3, v3, Lcom/honeyspace/sdk/OpenFolderMode;

    if-eqz v3, :cond_1

    const-string v0, "skip long click item in open folder mode"

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_1
    iget-boolean v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v3, :cond_3

    iget-object v3, v9, Lhc/h0;->E:Landroid/graphics/PointF;

    if-eqz v3, :cond_2

    iget-object v4, v9, Lhc/h0;->w:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getSearcleAvailable()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object v4, Lcom/honeyspace/common/utils/SearcleData;->Companion:Lcom/honeyspace/common/utils/SearcleData$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/common/utils/SearcleData$Companion;->getRegion()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    iget v5, v3, Landroid/graphics/PointF;->x:F

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v4, v5, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_2

    move v3, v7

    goto :goto_1

    :cond_2
    move v3, v1

    :goto_1
    if-eqz v3, :cond_3

    const-string v0, "skip to start circle to search"

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_3
    iget-boolean v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    const/4 v4, 0x0

    iget-object v5, v9, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v3, :cond_4

    const-string v3, "hotseatdnd - long click isTaskbarChild = true"

    invoke-static {v9, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v6, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lhc/v;

    invoke-direct {v13, v9, v4}, Lhc/v;-><init>(Lhc/h0;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v10, "view.context"

    invoke-static {v3, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "content://com.samsung.app.honeyspace.edge.settings.cocktailbaruicontrollerprovider"

    invoke-static {v10}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    new-instance v11, Landroid/os/Bundle;

    invoke-direct {v11}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v12, "closeCocktailPanel"

    invoke-virtual {v3, v10, v12, v4, v11}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    invoke-virtual {v9}, Lhc/h0;->h()Lcom/honeyspace/common/log/SALogging;

    move-result-object v3

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v8}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v11

    const-string v12, "Hotseat"

    const-string v13, "900"

    invoke-virtual {v3, v10, v13, v11, v12}, Lcom/honeyspace/common/log/SALogging;->loggingForLongPressTaskbarIcon(Landroid/content/Context;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;Ljava/lang/String;)V

    :cond_4
    sget-object v3, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v0, "hotseatdnd - isShowQuickOption()"

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_5
    invoke-virtual {v5}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getParent()Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    if-eqz v3, :cond_7

    instance-of v5, v3, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v5, :cond_6

    check-cast v3, Lcom/honeyspace/ui/common/entity/HoneyPot;

    goto :goto_2

    :cond_6
    move-object v3, v4

    :goto_2
    if-eqz v3, :cond_7

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->isChildPotScrolling()Z

    move-result v3

    if-ne v3, v7, :cond_7

    move v3, v7

    goto :goto_3

    :cond_7
    move v3, v1

    :goto_3
    if-eqz v3, :cond_8

    const-string v0, "hotseatdnd - workspace sibling is scrolling"

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_8
    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v3

    if-ne v3, v7, :cond_9

    goto :goto_4

    :cond_9
    move v7, v1

    :goto_4
    if-eqz v7, :cond_b

    iget-object v0, v9, Lhc/h0;->A:Lic/a;

    if-eqz v0, :cond_a

    invoke-static {v6, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v6, v1, v4}, Lic/a;->b(Landroid/view/View;ILandroid/graphics/PointF;)Z

    move-result v7

    goto :goto_6

    :cond_a
    :goto_5
    move v7, v1

    goto :goto_6

    :cond_b
    const-string v1, "hotseatdnd - else start QuickOption"

    invoke-static {v9, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v6, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->w(Landroid/view/View;)V

    invoke-virtual {v8}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-virtual {v8}, Lfc/i;->c()I

    move-result v4

    const/4 v5, 0x1

    move-object v0, v9

    move-object/from16 v1, p1

    move-object v3, v8

    invoke-virtual/range {v0 .. v5}, Lhc/h0;->n(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;Lfc/i;IZ)Z

    move-result v7

    :goto_6
    return v7

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
