.class public final Lfd/b;
.super Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;
.source "SourceFile"


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

.field public final i:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

.field public final j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

.field public final k:Ljava/lang/String;

.field public l:Lcd/g;

.field public final m:Ljava/util/ArrayList;

.field public n:Lcom/honeyspace/sdk/HoneyState;

.field public final o:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetSizeUtil"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;-><init>()V

    iput-object p1, p0, Lfd/b;->e:Landroid/content/Context;

    iput-object p2, p0, Lfd/b;->h:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    iput-object p3, p0, Lfd/b;->i:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iput-object p4, p0, Lfd/b;->j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    const-string p1, "StackedWidgetAdapter"

    iput-object p1, p0, Lfd/b;->k:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lfd/b;->m:Ljava/util/ArrayList;

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    iput-object p1, p0, Lfd/b;->n:Lcom/honeyspace/sdk/HoneyState;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lfd/b;->o:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Lcd/e;Lcd/g;Lfd/a;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    iget-object v4, v0, Lfd/b;->i:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWorkspaceCurrentGrid()Landroid/graphics/Point;

    move-result-object v4

    iget-object v5, v1, Lcd/e;->a:Lcd/f;

    iget v15, v5, Lcd/f;->h:I

    iget-object v6, v0, Lfd/b;->e:Landroid/content/Context;

    if-eqz p4, :cond_0

    move-object/from16 v7, p4

    goto :goto_0

    :cond_0
    new-instance v7, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;

    invoke-direct {v7, v6}, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v15, v4}, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->getLauncherAppWidgetInfo(ILandroid/graphics/Point;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v7

    :goto_0
    iget v8, v5, Lcd/f;->n:I

    sget-object v9, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v9

    const/4 v10, 0x0

    if-ne v8, v9, :cond_1

    const/4 v8, 0x1

    goto :goto_1

    :cond_1
    move v8, v10

    :goto_1
    iget-object v14, v0, Lfd/b;->j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    const/4 v9, 0x0

    if-nez v7, :cond_3

    if-nez v8, :cond_3

    iget-object v1, v0, Lfd/b;->l:Lcd/g;

    if-eqz v1, :cond_2

    iget v1, v1, Lcd/g;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", providerInfo is null"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v0, "No providerInfo"

    invoke-virtual {v14, v5, v10, v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->g(Lcd/f;ZLjava/lang/String;)Lmm/n;

    return-void

    :cond_3
    iget-object v10, v0, Lfd/b;->h:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    if-eqz v8, :cond_4

    invoke-virtual {v10, v6}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->createDummyWidget(Landroid/content/Context;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    move-result-object v5

    move-object v13, v5

    goto :goto_3

    :cond_4
    invoke-virtual {v10, v6, v15, v7}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->createWidgetView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v6

    instance-of v7, v6, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v7, :cond_6

    move-object v7, v6

    check-cast v7, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    iget v5, v5, Lcd/f;->e:I

    invoke-virtual {v7, v5}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setItemId(I)V

    iget-object v5, v0, Lfd/b;->l:Lcd/g;

    if-eqz v5, :cond_5

    iget v5, v5, Lcd/g;->a:I

    goto :goto_2

    :cond_5
    const/4 v5, -0x1

    :goto_2
    invoke-virtual {v7, v5}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setContainerItemId(I)V

    :cond_6
    move-object v13, v6

    :goto_3
    if-eqz p4, :cond_7

    iget-object v5, v3, Lfd/a;->e:Lbd/i;

    iget-object v5, v5, Lbd/i;->i:Landroid/widget/FrameLayout;

    iget-object v6, v1, Lcd/e;->b:Landroid/view/View;

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_7
    iget v5, v2, Lcd/g;->b:I

    iget v6, v4, Landroid/graphics/Point;->x:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iput v5, v2, Lcd/g;->b:I

    iget v5, v2, Lcd/g;->c:I

    iget v6, v4, Landroid/graphics/Point;->y:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v10

    iput v10, v2, Lcd/g;->c:I

    iget-object v5, v0, Lfd/b;->i:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget-object v7, v0, Lfd/b;->e:Landroid/content/Context;

    iget v8, v2, Lcd/g;->b:I

    instance-of v6, v13, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v6, :cond_8

    move-object v6, v13

    check-cast v6, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    goto :goto_4

    :cond_8
    move-object v6, v9

    :goto_4
    if-eqz v6, :cond_9

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->isSmartSuggestion()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    move-object v11, v6

    goto :goto_5

    :cond_9
    move-object v11, v9

    :goto_5
    const/4 v12, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1c0

    const/16 v19, 0x0

    move v6, v15

    move v9, v10

    move-object v10, v4

    move-object/from16 v20, v13

    move-object/from16 v13, v16

    move-object/from16 v21, v14

    move-object/from16 v14, v17

    move/from16 v22, v15

    move/from16 v15, v18

    move-object/from16 v16, v19

    invoke-static/range {v5 .. v16}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->updateWidgetSizeRanges$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;ILandroid/content/Context;IILandroid/graphics/Point;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;Landroid/graphics/Point;ILjava/lang/Object;)V

    iget v5, v2, Lcd/g;->b:I

    iget v6, v2, Lcd/g;->c:I

    move-object/from16 v7, v20

    invoke-virtual {v0, v7, v5, v6, v3}, Lfd/b;->d(Landroid/appwidget/AppWidgetHostView;IILfd/a;)V

    move-object/from16 v3, v21

    invoke-virtual {v3, v1, v7}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w(Lcd/e;Landroid/appwidget/AppWidgetHostView;)V

    iget v1, v2, Lcd/g;->b:I

    iget v3, v2, Lcd/g;->c:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "addChild Id="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v2, Lcd/g;->a:I

    const-string v6, ", appWidgetId="

    const-string v8, ", spanX="

    move/from16 v9, v22

    invoke-static {v5, v2, v6, v9, v8}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v2, ", spanY="

    const-string v6, ", grid="

    invoke-static {v5, v1, v2, v3, v6}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " view="

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final addPage(Landroidx/recyclerview/widget/t2;I)V
    .locals 1

    check-cast p1, Lfd/a;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lfd/b;->o:Ljava/util/ArrayList;

    invoke-virtual {p0, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-void
.end method

.method public final bindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 7

    check-cast p1, Lfd/a;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lfd/b;->n:Lcom/honeyspace/sdk/HoneyState;

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, p0, Lfd/b;->m:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcd/e;

    iget-object v0, p1, Lfd/a;->e:Lbd/i;

    iget-object v1, v0, Lbd/i;->i:Landroid/widget/FrameLayout;

    const-string v2, "holder.binding.widgetView"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v1

    sget-object v3, Ljc/c0;->k:Ljc/c0;

    invoke-static {v1, v3}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v1

    new-instance v3, Lcn/f;

    invoke-direct {v3, v1}, Lcn/f;-><init>(Lcn/g;)V

    :goto_0
    invoke-virtual {v3}, Lcn/f;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v3}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    iget-object v0, v0, Lbd/i;->i:Landroid/widget/FrameLayout;

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    sget-object v1, Ljc/c0;->l:Ljc/c0;

    invoke-static {v0, v1}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v0

    new-instance v1, Lcn/f;

    invoke-direct {v1, v0}, Lcn/f;-><init>(Lcn/g;)V

    :goto_1
    invoke-virtual {v1}, Lcn/f;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_1

    :cond_2
    iget-object v0, p2, Lcd/e;->b:Landroid/view/View;

    instance-of v1, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    check-cast v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v1

    iget-object v3, p2, Lcd/e;->a:Lcd/f;

    iget v4, v3, Lcd/f;->h:I

    if-ne v1, v4, :cond_4

    iget-object p2, p0, Lfd/b;->l:Lcd/g;

    if-eqz p2, :cond_3

    iget p2, p2, Lcd/g;->a:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_3
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result p2

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "widgetView already added. Id="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " appWidgetId="

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " view="

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " visibility="

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " alpha="

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/view/View;->setVisibility(I)V

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->setScale(Landroid/view/View;F)V

    iget p2, v3, Lcd/f;->j:I

    iget v1, v3, Lcd/f;->k:I

    invoke-virtual {p0, v0, p2, v1, p1}, Lfd/b;->d(Landroid/appwidget/AppWidgetHostView;IILfd/a;)V

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lfd/b;->l:Lcd/g;

    if-eqz v0, :cond_5

    invoke-virtual {p0, p2, v0, p1, v2}, Lfd/b;->a(Lcd/e;Lcd/g;Lfd/a;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public final createViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 2

    const-string p0, "parent"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    sget p2, Lbd/i;->l:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object p2

    const v0, 0x7f0d01d7

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1, p2}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/i;

    const-string p1, "inflate(\n            Lay\u2026          false\n        )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lfd/a;

    invoke-direct {p1, p0}, Lfd/a;-><init>(Lbd/i;)V

    return-object p1
.end method

.method public final d(Landroid/appwidget/AppWidgetHostView;IILfd/a;)V
    .locals 1

    instance-of v0, p1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lfd/b;->i:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-virtual {v0, p2, p3}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWidgetResizeResult(II)Lcom/honeyspace/ui/common/widget/ResizeResult;

    move-result-object p2

    iget-object p3, p4, Lfd/a;->e:Lbd/i;

    iget-object p3, p3, Lbd/i;->i:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/ResizeResult;->getWidth()I

    move-result p4

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/ResizeResult;->getHeight()I

    move-result v0

    invoke-virtual {p3, p1, p4, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    move-object p3, p1

    check-cast p3, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {p3, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setResizeScaleResult(Lcom/honeyspace/ui/common/widget/ResizeResult;)V

    sget-object p2, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ly0/n0;->c(Landroid/view/View;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->isLayoutRequested()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {p0, p1}, Lfd/b;->g(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    new-instance p2, Landroidx/appcompat/widget/o2;

    const/4 p3, 0x5

    invoke-direct {p2, p3, p0}, Landroidx/appcompat/widget/o2;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    goto :goto_0

    :cond_1
    iget-object p0, p4, Lfd/a;->e:Lbd/i;

    iget-object p0, p0, Lbd/i;->i:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_0
    return-void
.end method

.method public final f(Ljava/util/ArrayList;Lcd/g;)V
    .locals 3

    const-string v0, "itemList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p2, p0, Lfd/b;->l:Lcd/g;

    iget-object p2, p0, Lfd/b;->m:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v0, v1

    if-lez v0, :cond_1

    new-instance v1, Lan/c;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Lan/c;-><init>(II)V

    invoke-virtual {v1}, Lan/a;->u()Lan/b;

    move-result-object v0

    :goto_0
    iget-boolean v1, v0, Lan/b;->i:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lnm/t;->a()I

    move-result v1

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->notifyRemoveViewHolder(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcd/e;

    iget-object v1, v1, Lcd/e;->b:Landroid/view/View;

    if-eqz v1, :cond_2

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_2

    :cond_4
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcd/e;

    iget-object v0, p2, Lcd/e;->a:Lcd/f;

    iget-boolean v0, v0, Lcd/f;->o:Z

    if-nez v0, :cond_5

    iget-object p2, p2, Lcd/e;->b:Landroid/view/View;

    if-eqz p2, :cond_5

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_3

    :cond_6
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public final g(Landroid/view/View;)V
    .locals 1

    instance-of p0, p1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz p0, :cond_0

    check-cast p1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getLayoutDirection()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getResizeResult()Lcom/honeyspace/ui/common/widget/ResizeResult;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/ResizeResult;->getWidth()I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    int-to-float p0, p0

    goto :goto_2

    :cond_2
    const/4 p0, 0x0

    :goto_2
    invoke-virtual {p1, p0}, Landroid/view/View;->setPivotX(F)V

    :cond_3
    return-void
.end method

.method public final getItemCount()I
    .locals 0

    iget-object p0, p0, Lfd/b;->m:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lfd/b;->k:Ljava/lang/String;

    return-object p0
.end method

.method public final getViewHolder(I)Landroidx/recyclerview/widget/t2;
    .locals 1

    iget-object p0, p0, Lfd/b;->o:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lfd/a;

    :goto_0
    return-object p0
.end method

.method public final removePage(I)V
    .locals 0

    iget-object p0, p0, Lfd/b;->o:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-void
.end method
