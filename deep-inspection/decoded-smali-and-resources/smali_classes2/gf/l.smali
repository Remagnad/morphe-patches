.class public final Lgf/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/util/List;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/util/List;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p6, p0, Lgf/l;->e:I

    iput-object p1, p0, Lgf/l;->j:Ljava/lang/Object;

    iput-object p2, p0, Lgf/l;->h:Ljava/util/List;

    iput-object p3, p0, Lgf/l;->i:Ljava/lang/Object;

    iput-object p4, p0, Lgf/l;->k:Ljava/lang/Object;

    iput-object p5, p0, Lgf/l;->l:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;Lef/i;Lgf/f;Lum/a;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lgf/l;->e:I

    .line 2
    iput-object p1, p0, Lgf/l;->h:Ljava/util/List;

    iput-object p2, p0, Lgf/l;->i:Ljava/lang/Object;

    iput-object p3, p0, Lgf/l;->j:Ljava/lang/Object;

    iput-object p4, p0, Lgf/l;->k:Ljava/lang/Object;

    iput-object p5, p0, Lgf/l;->l:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lmm/f;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lmm/n;->a:Lmm/n;

    iget v3, v0, Lgf/l;->e:I

    iget-object v4, v0, Lgf/l;->l:Ljava/lang/Object;

    iget-object v5, v0, Lgf/l;->k:Ljava/lang/Object;

    iget-object v6, v0, Lgf/l;->i:Ljava/lang/Object;

    iget-object v7, v0, Lgf/l;->h:Ljava/util/List;

    const/4 v8, 0x1

    const/4 v9, 0x0

    iget-object v0, v0, Lgf/l;->j:Ljava/lang/Object;

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    iget-object v3, v1, Lmm/f;->e:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    iget-object v1, v1, Lmm/f;->h:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/drawable/Drawable;

    check-cast v0, Lef/i;

    iget-object v10, v0, Lef/i;->i:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz v10, :cond_2

    iget-boolean v11, v10, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->p:Z

    if-eqz v11, :cond_1

    iget-object v11, v10, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    if-eqz v11, :cond_0

    iget-boolean v11, v11, Lff/d;->h:Z

    if-nez v11, :cond_0

    move v11, v8

    goto :goto_0

    :cond_0
    move v11, v9

    :goto_0
    if-eqz v11, :cond_1

    iget-object v10, v10, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    instance-of v10, v10, Lcom/honeyspace/sdk/AddWidgetMode;

    if-nez v10, :cond_1

    move v10, v8

    goto :goto_1

    :cond_1
    move v10, v9

    :goto_1
    if-ne v10, v8, :cond_2

    move v10, v8

    goto :goto_2

    :cond_2
    move v10, v9

    :goto_2
    if-eqz v10, :cond_3

    iget-object v10, v0, Lef/i;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    goto :goto_3

    :cond_3
    div-int/lit8 v10, v3, 0x3

    move v9, v8

    :goto_3
    check-cast v7, Ljava/util/ArrayList;

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/honeyspace/ui/common/widget/ShortcutData;

    invoke-virtual {v11, v1}, Lcom/honeyspace/ui/common/widget/BaseData;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    check-cast v6, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    invoke-static {v6, v10}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->a(Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;I)Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;

    move-result-object v11

    move-object v13, v5

    check-cast v13, Lgf/f;

    move-object v14, v4

    check-cast v14, Lum/a;

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/ShortcutData;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/ShortcutData;->getActivityInfo()Landroid/content/pm/LauncherActivityInfo;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "bindShortcut "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v9, :cond_4

    rem-int/lit8 v1, v3, 0x3

    add-int/2addr v1, v8

    int-to-float v1, v1

    goto :goto_4

    :cond_4
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_4
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "shortcutData[index]"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v1

    check-cast v12, Lcom/honeyspace/ui/common/widget/ShortcutData;

    iget-object v15, v0, Lef/i;->i:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    iget-object v0, v0, Lef/i;->h:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    move-object/from16 v16, v0

    invoke-virtual/range {v11 .. v16}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;->a(Lcom/honeyspace/ui/common/widget/ShortcutData;Lgf/f;Lum/a;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;)V

    return-object v2

    :goto_5
    iget-object v3, v1, Lmm/f;->e:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    check-cast v7, Ljava/util/ArrayList;

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/ui/common/widget/WidgetData;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/widget/BaseData;->getSpan()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-interface {v10, v9}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ltm/a;->u(C)I

    move-result v10

    const/4 v11, 0x2

    if-ge v10, v11, :cond_5

    move-object v10, v6

    check-cast v10, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    invoke-static {v10}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->b(Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;)I

    move-result v10

    goto :goto_6

    :cond_5
    move-object v10, v0

    check-cast v10, Lef/i;

    iget-object v10, v10, Lef/i;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    :goto_6
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/honeyspace/ui/common/widget/WidgetData;

    iget-object v1, v1, Lmm/f;->h:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v11, v1}, Lcom/honeyspace/ui/common/widget/BaseData;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    check-cast v6, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    invoke-static {v6, v10}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->a(Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;I)Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;

    move-result-object v1

    check-cast v5, Lgf/f;

    check-cast v4, Lum/a;

    check-cast v0, Lef/i;

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/ui/common/widget/WidgetData;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/widget/WidgetData;->getProviderInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "bindWidget "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getWeightSum()F

    move-result v6

    const/4 v10, 0x0

    cmpl-float v6, v6, v10

    if-lez v6, :cond_6

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getWeightSum()F

    move-result v6

    int-to-float v8, v8

    add-float/2addr v6, v8

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    :cond_6
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v6, "widgetData[index]"

    invoke-static {v3, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/common/widget/WidgetData;

    iget-object v6, v0, Lef/i;->i:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    iget-object v0, v0, Lef/i;->h:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    const-string v7, "bindingPool"

    invoke-static {v5, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "addButtonSupplier"

    invoke-static {v4, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v7, v1, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;->e:I

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/widget/BaseData;->getSpan()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8, v9}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ltm/a;->u(C)I

    move-result v8

    add-int/2addr v8, v7

    iput v8, v1, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;->e:I

    invoke-virtual {v1, v5}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;->b(Lgf/f;)Lef/k;

    move-result-object v1

    invoke-virtual {v1, v6}, Lef/k;->f(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    invoke-virtual {v1, v0}, Lef/k;->e(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;)V

    invoke-virtual {v1, v3}, Lef/k;->d(Lcom/honeyspace/ui/common/widget/BaseData;)V

    iget-object v1, v1, Lef/k;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;

    invoke-virtual {v1, v4}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->setAddButtonSupplier(Lum/a;)V

    invoke-virtual {v1, v3, v9}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->a(Lcom/honeyspace/ui/common/widget/BaseData;Z)V

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/widget/BaseData;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-nez v4, :cond_9

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    const/4 v4, 0x0

    if-eqz v1, :cond_8

    iget-object v5, v1, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-nez v5, :cond_7

    new-instance v5, Lgf/j;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "context"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v5, v6}, Lgf/j;-><init>(Landroid/content/Context;)V

    iput-object v5, v1, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    :cond_7
    iget-object v5, v1, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-eqz v5, :cond_9

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/widget/WidgetData;->getProviderInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v6

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/widget/WidgetData;->getProviderInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v7

    iget v7, v7, Landroid/appwidget/AppWidgetProviderInfo;->previewLayout:I

    iput v7, v6, Landroid/appwidget/AppWidgetProviderInfo;->initialLayout:I

    const/4 v6, -0x1

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/widget/WidgetData;->getProviderInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v3

    invoke-virtual {v5, v6, v3}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V

    invoke-virtual {v5, v4}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->updateAppWidget(Landroid/widget/RemoteViews;)V

    invoke-virtual {v5, v9}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v5, v9}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v0, :cond_9

    invoke-virtual {v1, v5, v0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->b(Landroid/view/View;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;)V

    goto :goto_7

    :cond_8
    const-string v0, "preview"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_9
    :goto_7
    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    iget v0, p0, Lgf/l;->e:I

    sget-object v1, Lmm/n;->a:Lmm/n;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Lmm/f;

    invoke-virtual {p0, p1, p2}, Lgf/l;->a(Lmm/f;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v1

    :pswitch_1
    check-cast p1, Lmm/f;

    invoke-virtual {p0, p1, p2}, Lgf/l;->a(Lmm/f;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v1

    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object p2, p0, Lgf/l;->j:Ljava/lang/Object;

    check-cast p2, Lxf/p;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "composed drawn = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " postLoadingScreen="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lgf/l;->h:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_2

    iget-object p1, p0, Lgf/l;->k:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lgf/l;->l:Ljava/lang/Object;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    sget v5, Lxf/p;->n:F

    const/4 v5, 0x0

    invoke-virtual {p2, v0, v3, v4, v5}, Lxf/p;->b(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Landroid/os/Bundle;Z)Lcom/honeyspace/sdk/Honey;

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lgf/l;->i:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    const/4 p1, 0x1

    invoke-static {p0, v4, p1, v4}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_2
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
