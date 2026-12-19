.class public final Lfd/h;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"

# interfaces
.implements Lfd/d;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

.field public final j:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

.field public final k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

.field public final l:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public final m:Ljava/lang/String;

.field public n:Lcd/g;

.field public final o:Ljava/util/ArrayList;

.field public p:Lcom/honeyspace/sdk/HoneyState;

.field public q:Lfd/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;Lcom/honeyspace/ui/common/util/VibratorUtil;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parentHoney"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appWidgetHost"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetSizeUtil"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibratorUtil"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    iput-object p1, p0, Lfd/h;->e:Landroid/content/Context;

    iput-object p2, p0, Lfd/h;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p3, p0, Lfd/h;->i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    iput-object p4, p0, Lfd/h;->j:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iput-object p5, p0, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    iput-object p6, p0, Lfd/h;->l:Lcom/honeyspace/ui/common/util/VibratorUtil;

    const-string p1, "StackedWidgetEditAdapter"

    iput-object p1, p0, Lfd/h;->m:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lfd/h;->o:Ljava/util/ArrayList;

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    iput-object p1, p0, Lfd/h;->p:Lcom/honeyspace/sdk/HoneyState;

    return-void
.end method

.method public static final a(Lfd/h;Landroid/view/View;)V
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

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


# virtual methods
.method public final b(Landroid/appwidget/AppWidgetHostView;Lcd/e;ILandroid/util/Size;)Landroid/widget/FrameLayout;
    .locals 9

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lfd/h;->e:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Landroid/view/View;->setClickable(Z)V

    new-instance v8, Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-direct {v8, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v1, Landroidx/picker/features/composable/widget/b;

    const/16 v3, 0x9

    invoke-direct {v1, v3, v8}, Landroidx/picker/features/composable/widget/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v1, Lfd/e;

    move-object v3, v1

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move v7, p3

    invoke-direct/range {v3 .. v8}, Lfd/e;-><init>(Lfd/h;Landroid/appwidget/AppWidgetHostView;Lcd/e;ILandroid/graphics/PointF;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object p0, p0, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    iget-object p3, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->R:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-nez p3, :cond_0

    move-object p3, v1

    :cond_0
    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->T:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    const/16 v3, 0x11

    invoke-direct {p2, p3, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setForegroundGravity(I)V

    if-eqz p4, :cond_2

    invoke-virtual {p4}, Landroid/util/Size;->getWidth()I

    move-result p2

    invoke-virtual {p4}, Landroid/util/Size;->getHeight()I

    move-result p3

    invoke-virtual {v0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    goto :goto_1

    :cond_2
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_1
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->q()F

    move-result p0

    invoke-static {v0, p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->setScale(Landroid/view/View;F)V

    return-object v0
.end method

.method public final c(II)V
    .locals 3

    if-eq p1, p2, :cond_1

    iget-object v0, p0, Lfd/h;->o:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-eq p2, v1, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onItemChanged from="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " to="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v0, p1, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(I)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final d(Ljava/util/ArrayList;Lcd/g;)V
    .locals 11

    const-string v0, "itemList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lfd/h;->n:Lcd/g;

    iget-object p2, p0, Lfd/h;->o:Ljava/util/ArrayList;

    invoke-static {p2}, Lt5/f;->z(Ljava/util/ArrayList;)V

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance p1, Lcd/f;

    const/4 v1, -0x1

    const/4 v2, -0x1

    const-string v3, ""

    const/4 v4, -0x1

    const/4 v5, -0x1

    sget-object v6, Landroid/os/UserHandle;->SEM_CURRENT:Landroid/os/UserHandle;

    const-string v0, "SEM_CURRENT"

    invoke-static {v6, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x180

    move-object v0, p1

    invoke-direct/range {v0 .. v10}, Lcd/f;-><init>(IILjava/lang/String;IILandroid/os/UserHandle;IIZI)V

    new-instance v0, Lcd/e;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1, p1}, Lcd/e;-><init>(ILandroid/view/View;Lcd/f;)V

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void
.end method

.method public final getItemCount()I
    .locals 0

    iget-object p0, p0, Lfd/h;->o:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lfd/h;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p1

    check-cast v2, Lfd/f;

    const-string v3, "holder"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Lfd/h;->p:Lcom/honeyspace/sdk/HoneyState;

    sget-object v4, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_d

    :cond_0
    iget-object v3, v0, Lfd/h;->o:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcd/e;

    iget v4, v3, Lcd/e;->c:I

    const/4 v5, 0x1

    if-nez v4, :cond_1

    move v4, v5

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    iget-object v2, v2, Lfd/f;->e:Lbd/i;

    iget-object v6, v2, Lbd/i;->i:Landroid/widget/FrameLayout;

    const-string v7, "holder.binding.widgetView"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v6

    sget-object v8, Ljc/c0;->o:Ljc/c0;

    invoke-static {v6, v8}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v6

    new-instance v8, Lcn/f;

    invoke-direct {v8, v6}, Lcn/f;-><init>(Lcn/g;)V

    :goto_1
    invoke-virtual {v8}, Lcn/f;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v8}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    if-eqz v4, :cond_2

    const/4 v9, 0x0

    goto :goto_2

    :cond_2
    const/16 v9, 0x8

    :goto_2
    invoke-virtual {v6, v9}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_3
    iget-object v4, v2, Lbd/i;->i:Landroid/widget/FrameLayout;

    invoke-static {v4, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v6

    sget-object v7, Ljc/c0;->n:Ljc/c0;

    invoke-static {v6, v7}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v6

    new-instance v7, Lcn/f;

    invoke-direct {v7, v6}, Lcn/f;-><init>(Lcn/g;)V

    :goto_3
    invoke-virtual {v7}, Lcn/f;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v7}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_3

    :cond_4
    const/4 v6, 0x0

    iget v7, v3, Lcd/e;->c:I

    iget-object v8, v0, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    if-nez v7, :cond_13

    iget-object v7, v3, Lcd/e;->a:Lcd/f;

    iput v1, v7, Lcd/f;->m:I

    iget v9, v7, Lcd/f;->h:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v2, v10}, Lbd/i;->c(Ljava/lang/Integer;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v10, "onBindViewHolder "

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, v3, Lcd/e;->b:Landroid/view/View;

    instance-of v10, v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    const-string v11, " view="

    if-eqz v10, :cond_7

    check-cast v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v2}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v10

    if-eqz v10, :cond_7

    invoke-virtual {v2}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v10

    if-ne v10, v9, :cond_7

    iget-object v7, v0, Lfd/h;->n:Lcd/g;

    if-eqz v7, :cond_5

    iget v7, v7, Lcd/g;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    goto :goto_4

    :cond_5
    move-object v7, v6

    :goto_4
    invoke-virtual {v2}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v8

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v9

    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    move-result v10

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "widgetView already added. Id="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " appWidgetId="

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " visibility="

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " alpha="

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    invoke-virtual {v0, v2, v3, v1, v6}, Lfd/h;->b(Landroid/appwidget/AppWidgetHostView;Lcd/e;ILandroid/util/Size;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v2}, Ly0/n0;->c(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v2}, Landroid/view/View;->isLayoutRequested()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-static {v0, v2}, Lfd/h;->a(Lfd/h;Landroid/view/View;)V

    goto/16 :goto_d

    :cond_6
    new-instance v1, Lfd/g;

    invoke-direct {v1, v0, v5}, Lfd/g;-><init>(Lfd/h;I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    goto/16 :goto_d

    :cond_7
    iget-object v2, v0, Lfd/h;->n:Lcd/g;

    if-eqz v2, :cond_14

    iget-object v5, v0, Lfd/h;->j:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWorkspaceCurrentGrid()Landroid/graphics/Point;

    move-result-object v6

    iget v10, v7, Lcd/f;->h:I

    new-instance v12, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;

    iget-object v13, v0, Lfd/h;->e:Landroid/content/Context;

    invoke-direct {v12, v13}, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v10, v6}, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->getLauncherAppWidgetInfo(ILandroid/graphics/Point;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v12

    sget-object v14, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v14

    iget v15, v7, Lcd/f;->n:I

    if-ne v15, v14, :cond_8

    const/4 v14, 0x1

    goto :goto_5

    :cond_8
    const/4 v14, 0x0

    :goto_5
    if-nez v12, :cond_a

    if-nez v14, :cond_a

    iget-object v1, v0, Lfd/h;->n:Lcd/g;

    if-eqz v1, :cond_9

    iget v1, v1, Lcd/g;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_6

    :cond_9
    const/4 v1, 0x0

    :goto_6
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Id="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", providerInfo is null"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {v8, v9, v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->h(IZ)V

    goto/16 :goto_d

    :cond_a
    iget-object v9, v0, Lfd/h;->i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    if-eqz v14, :cond_b

    invoke-virtual {v9, v13}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->createDummyWidget(Landroid/content/Context;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    move-result-object v7

    goto :goto_8

    :cond_b
    invoke-virtual {v9, v13, v10, v12}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->createWidgetView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v9

    instance-of v12, v9, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v12, :cond_d

    move-object v12, v9

    check-cast v12, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    iget v7, v7, Lcd/f;->e:I

    invoke-virtual {v12, v7}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setItemId(I)V

    iget-object v7, v0, Lfd/h;->n:Lcd/g;

    if-eqz v7, :cond_c

    iget v7, v7, Lcd/g;->a:I

    goto :goto_7

    :cond_c
    const/4 v7, -0x1

    :goto_7
    invoke-virtual {v12, v7}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setContainerItemId(I)V

    :cond_d
    move-object v7, v9

    :goto_8
    iget v9, v2, Lcd/g;->b:I

    iget v12, v6, Landroid/graphics/Point;->x:I

    invoke-static {v9, v12}, Ljava/lang/Math;->min(II)I

    move-result v9

    iput v9, v2, Lcd/g;->b:I

    iget v9, v2, Lcd/g;->c:I

    iget v12, v6, Landroid/graphics/Point;->y:I

    invoke-static {v9, v12}, Ljava/lang/Math;->min(II)I

    move-result v9

    iput v9, v2, Lcd/g;->c:I

    iget-object v12, v0, Lfd/h;->j:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget-object v14, v0, Lfd/h;->e:Landroid/content/Context;

    iget v15, v2, Lcd/g;->b:I

    instance-of v13, v7, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v13, :cond_e

    move-object/from16 v16, v7

    check-cast v16, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    goto :goto_9

    :cond_e
    const/16 v16, 0x0

    :goto_9
    if-eqz v16, :cond_f

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->isSmartSuggestion()Z

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    goto :goto_a

    :cond_f
    const/16 v16, 0x0

    :goto_a
    move-object/from16 v18, v16

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1c0

    const/16 v23, 0x0

    move/from16 v24, v13

    move v13, v10

    move/from16 v16, v9

    move-object/from16 v17, v6

    invoke-static/range {v12 .. v23}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->updateWidgetSizeRanges$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;ILandroid/content/Context;IILandroid/graphics/Point;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;Landroid/graphics/Point;ILjava/lang/Object;)V

    iget v9, v2, Lcd/g;->b:I

    iget v12, v2, Lcd/g;->c:I

    invoke-virtual {v5, v9, v12}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWidgetResizeResult(II)Lcom/honeyspace/ui/common/widget/ResizeResult;

    move-result-object v5

    new-instance v9, Landroid/util/Size;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/widget/ResizeResult;->getWidth()I

    move-result v12

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/widget/ResizeResult;->getHeight()I

    move-result v13

    invoke-direct {v9, v12, v13}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v0, v7, v3, v1, v9}, Lfd/h;->b(Landroid/appwidget/AppWidgetHostView;Lcd/e;ILandroid/util/Size;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v24, :cond_10

    move-object v1, v7

    check-cast v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    goto :goto_b

    :cond_10
    const/4 v1, 0x0

    :goto_b
    if-eqz v1, :cond_11

    invoke-virtual {v1, v5}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setResizeScaleResult(Lcom/honeyspace/ui/common/widget/ResizeResult;)V

    :cond_11
    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v7}, Ly0/n0;->c(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-virtual {v7}, Landroid/view/View;->isLayoutRequested()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-static {v0, v7}, Lfd/h;->a(Lfd/h;Landroid/view/View;)V

    goto :goto_c

    :cond_12
    new-instance v1, Lfd/g;

    const/4 v4, 0x0

    invoke-direct {v1, v0, v4}, Lfd/g;-><init>(Lfd/h;I)V

    invoke-virtual {v7, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :goto_c
    iput-object v7, v3, Lcd/e;->b:Landroid/view/View;

    invoke-virtual {v8, v3, v7}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w(Lcd/e;Landroid/appwidget/AppWidgetHostView;)V

    iget v1, v2, Lcd/g;->b:I

    iget v3, v2, Lcd/g;->c:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "addChild Id="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v2, Lcd/g;->a:I

    const-string v5, ", appWidgetId="

    const-string v8, ", spanX="

    invoke-static {v4, v2, v5, v10, v8}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v2, ", spanY="

    const-string v5, ", grid="

    invoke-static {v4, v1, v2, v3, v5}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_d

    :cond_13
    iget-object v0, v0, Lfd/h;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lbd/g;->j:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v1

    const v2, 0x7f0d01d6

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-static {v0, v2, v3, v5, v1}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lbd/g;

    invoke-virtual {v0, v8}, Lbd/g;->c(Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;)V

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_14
    :goto_d
    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 3

    const-string p2, "parent"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lbd/i;->l:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    const v1, 0x7f0d01d7

    const/4 v2, 0x0

    invoke-static {p2, v1, p1, v2, v0}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lbd/i;

    const-string p2, "inflate(\n            Lay\u2026          false\n        )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lfd/h;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p1, p2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    invoke-virtual {p1, p0}, Lbd/i;->d(Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;)V

    new-instance p0, Lfd/f;

    invoke-direct {p0, p1}, Lfd/f;-><init>(Lbd/i;)V

    return-object p0
.end method
