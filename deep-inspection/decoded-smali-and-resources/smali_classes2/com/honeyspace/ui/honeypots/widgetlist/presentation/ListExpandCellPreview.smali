.class public final Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lgf/j;

.field public i:Landroid/widget/ImageView;

.field public j:Z

.field public k:I

.field public l:I

.field public m:F

.field public n:I

.field public o:Landroid/graphics/Point;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "ListExpandCellPreview"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->e:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->k:I

    iput p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->l:I

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->m:F

    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->o:Landroid/graphics/Point;

    return-void
.end method


# virtual methods
.method public final a(Lef/k;Lcom/honeyspace/ui/common/widget/BaseData;Z)V
    .locals 6

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/BaseData;->getSpan()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ltm/a;->u(C)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->k:I

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/BaseData;->getSpan()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v2, 0x2

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ltm/a;->u(C)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->l:I

    iput-boolean p3, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->j:Z

    iget-object v0, p1, Lef/k;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lff/d;->k:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Point;

    if-eqz v0, :cond_0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->o:Landroid/graphics/Point;

    :cond_0
    iget-object v0, p1, Lef/k;->i:Landroid/widget/ImageView;

    if-eqz p3, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f070b8c

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    const v1, 0x7f07020c

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    const v3, 0x7f07020b

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, p1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    sub-int/2addr v1, p3

    div-int/2addr v1, v2

    sub-int/2addr p1, p3

    div-int/2addr p1, v2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/BaseData;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_1

    add-int v2, p3, v1

    add-int/2addr p3, p1

    invoke-virtual {p2, v1, p1, v2, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    const-string p1, "result"

    invoke-static {v3, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_2

    :cond_2
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/BaseData;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/BaseData;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p2

    if-eqz p3, :cond_5

    sget-object v3, Lcom/honeyspace/ui/common/widget/RoundedCornerEnforcement;->Companion:Lcom/honeyspace/ui/common/widget/RoundedCornerEnforcement$Companion;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "context"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/widget/RoundedCornerEnforcement$Companion;->computeEnforcedRadius(Landroid/content/Context;)F

    move-result v3

    const/16 v4, 0x8

    new-array v4, v4, [F

    aput v3, v4, v1

    const/4 v1, 0x1

    aput v3, v4, v1

    aput v3, v4, v2

    const/4 v1, 0x3

    aput v3, v4, v1

    invoke-virtual {p2}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_3

    move v1, v3

    goto :goto_0

    :cond_3
    move v1, v2

    :goto_0
    const/4 v5, 0x4

    aput v1, v4, v5

    invoke-virtual {p2}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result p2

    if-nez p2, :cond_4

    move v2, v3

    :cond_4
    const/4 p2, 0x5

    aput v2, v4, p2

    const/4 p2, 0x6

    aput v3, v4, p2

    const/4 p2, 0x7

    aput v3, v4, p2

    new-instance p2, Lcom/honeyspace/ui/common/widget/RoundDrawableWrapper;

    invoke-direct {p2, p3, v4}, Lcom/honeyspace/ui/common/widget/RoundDrawableWrapper;-><init>(Landroid/graphics/drawable/Drawable;[F)V

    goto :goto_1

    :cond_5
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1}, Lef/k;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->b(Landroid/view/View;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;)V

    :cond_6
    :goto_2
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->i:Landroid/widget/ImageView;

    return-void
.end method

.method public final b(Landroid/view/View;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;)V
    .locals 7

    iget v2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->k:I

    iget v3, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->l:I

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->o:Landroid/graphics/Point;

    const-string v0, "workspaceSize"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Lhf/a;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p2

    invoke-direct/range {v0 .. v5}, Lhf/a;-><init>(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;IILandroid/graphics/Point;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    if-eqz p2, :cond_0

    new-instance v0, Lgf/k;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lgf/k;-><init>(Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    invoke-static {p2, v0}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public final getHostView()Lgf/j;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    return-object p0
.end method

.method public final getImage()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->i:Landroid/widget/ImageView;

    return-object p0
.end method

.method public final getSpanX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->k:I

    return p0
.end method

.method public final getSpanY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->l:I

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onMeasure(II)V
    .locals 12

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->i:Landroid/widget/ImageView;

    :goto_0
    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_26

    instance-of v4, v0, Landroid/appwidget/AppWidgetHostView;

    const/4 v5, 0x1

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v4, :cond_18

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-eqz v4, :cond_26

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_26

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    iget v8, v8, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v8, v1, :cond_f

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v4, v1, :cond_f

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ne v4, v5, :cond_1

    move v4, v5

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    if-nez v4, :cond_2

    goto/16 :goto_5

    :cond_2
    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-eqz v4, :cond_3

    const v8, 0x3fffffff    # 1.9999999f

    invoke-static {v8, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    invoke-static {v8, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    invoke-virtual {v4, v9, v8}, Landroid/view/View;->measure(II)V

    :cond_3
    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-eqz v4, :cond_4

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    goto :goto_2

    :cond_4
    move-object v4, v2

    :goto_2
    if-nez v4, :cond_5

    goto :goto_5

    :cond_5
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I

    move-result v8

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v9

    if-eqz v8, :cond_c

    if-nez v9, :cond_6

    goto :goto_5

    :cond_6
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    if-eqz v10, :cond_7

    iget v11, v10, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v11, v6, :cond_7

    move v11, v5

    goto :goto_3

    :cond_7
    move v11, v3

    :goto_3
    if-eqz v11, :cond_8

    iput v8, v10, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_8
    if-eqz v10, :cond_9

    iget v11, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v11, v6, :cond_9

    goto :goto_4

    :cond_9
    move v5, v3

    :goto_4
    if-eqz v5, :cond_a

    iput v9, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_a
    invoke-virtual {v4, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type android.widget.LinearLayout"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type android.view.View"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    sub-int/2addr p2, v4

    int-to-float p2, p2

    int-to-float v4, v8

    div-float/2addr p2, v4

    int-to-float v0, v0

    int-to-float v4, v9

    div-float/2addr v0, v4

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->m:F

    cmpl-float v0, p2, v7

    if-lez v0, :cond_b

    goto :goto_5

    :cond_b
    move v7, p2

    :cond_c
    :goto_5
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-nez p2, :cond_d

    goto :goto_6

    :cond_d
    invoke-virtual {p2, v7}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setScaleX(F)V

    :goto_6
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-nez p2, :cond_e

    goto/16 :goto_12

    :cond_e
    invoke-virtual {p2, v7}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setScaleY(F)V

    goto/16 :goto_12

    :cond_f
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-eqz p2, :cond_26

    invoke-virtual {p2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_26

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    if-ltz v0, :cond_26

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    if-gez v0, :cond_10

    goto/16 :goto_12

    :cond_10
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    if-le v0, v4, :cond_11

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    int-to-float v4, v4

    int-to-float v0, v0

    div-float/2addr v4, v0

    move v0, v5

    goto :goto_7

    :cond_11
    move v0, v3

    move v4, v7

    :goto_7
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    if-le p2, v6, :cond_12

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    int-to-float p2, p2

    div-float/2addr v0, p2

    goto :goto_8

    :cond_12
    move v5, v0

    move v0, v7

    :goto_8
    if-eqz v5, :cond_15

    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->m:F

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-nez v0, :cond_13

    goto :goto_9

    :cond_13
    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setScaleX(F)V

    :goto_9
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-nez p2, :cond_14

    goto/16 :goto_12

    :cond_14
    iget v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->m:F

    invoke-virtual {p2, v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setScaleY(F)V

    goto/16 :goto_12

    :cond_15
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-nez p2, :cond_16

    goto :goto_a

    :cond_16
    invoke-virtual {p2, v7}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setScaleX(F)V

    :goto_a
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-nez p2, :cond_17

    goto/16 :goto_12

    :cond_17
    invoke-virtual {p2, v7}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setScaleY(F)V

    goto/16 :goto_12

    :cond_18
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-boolean v4, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->j:Z

    if-eqz v4, :cond_19

    iput v6, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v6, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto/16 :goto_12

    :cond_19
    iget v4, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v6, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float p2, p2

    int-to-float v4, v4

    div-float/2addr p2, v4

    cmpl-float v8, p2, v7

    if-lez v8, :cond_1a

    move p2, v7

    :cond_1a
    iput p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->m:F

    mul-float/2addr v4, p2

    float-to-int v4, v4

    iput v4, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v4, v6

    mul-float/2addr v4, p2

    float-to-int p2, v4

    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->i:Landroid/widget/ImageView;

    if-eqz v4, :cond_26

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    if-eqz v6, :cond_1b

    invoke-interface {v6}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    goto :goto_b

    :cond_1b
    move-object v6, v2

    :goto_b
    instance-of v8, v6, Landroid/view/View;

    if-eqz v8, :cond_1c

    check-cast v6, Landroid/view/View;

    goto :goto_c

    :cond_1c
    move-object v6, v2

    :goto_c
    if-eqz v6, :cond_1d

    invoke-virtual {v6}, Landroid/view/View;->getPaddingLeft()I

    move-result v6

    goto :goto_d

    :cond_1d
    move v6, v3

    :goto_d
    sub-int/2addr p2, v6

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    if-eqz v6, :cond_1e

    invoke-interface {v6}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    goto :goto_e

    :cond_1e
    move-object v6, v2

    :goto_e
    instance-of v8, v6, Landroid/view/View;

    if-eqz v8, :cond_1f

    check-cast v6, Landroid/view/View;

    goto :goto_f

    :cond_1f
    move-object v6, v2

    :goto_f
    if-eqz v6, :cond_20

    invoke-virtual {v6}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    goto :goto_10

    :cond_20
    move v6, v3

    :goto_10
    sub-int/2addr p2, v6

    int-to-float p2, p2

    if-ltz v0, :cond_26

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gez v0, :cond_21

    goto :goto_12

    :cond_21
    invoke-virtual {v4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p2, v0

    cmpl-float v0, p2, v7

    if-lez v0, :cond_22

    move p2, v7

    :cond_22
    iput p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->m:F

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    if-nez p2, :cond_23

    goto :goto_12

    :cond_23
    iget v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->l:I

    if-le v0, v5, :cond_25

    iget v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->n:I

    int-to-float v0, v0

    invoke-virtual {v4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v0, v5

    cmpl-float v5, v0, v7

    if-lez v5, :cond_24

    goto :goto_11

    :cond_24
    move v7, v0

    :goto_11
    iget v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->m:F

    invoke-static {v0, v7}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->m:F

    :cond_25
    invoke-virtual {v4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    int-to-float v0, v0

    iget v5, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->m:F

    mul-float/2addr v0, v5

    float-to-int v0, v0

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    iget v5, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->m:F

    mul-float/2addr v0, v5

    float-to-int v0, v0

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v4, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_26
    :goto_12
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-eqz p2, :cond_29

    invoke-virtual {p2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_29

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    if-eqz p2, :cond_29

    iget p2, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq p2, v1, :cond_29

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    :cond_27
    if-nez v2, :cond_28

    goto :goto_13

    :cond_28
    iput p2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_29
    :goto_13
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-eqz p2, :cond_2b

    invoke-virtual {p2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2a

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    :cond_2a
    int-to-float p2, v3

    iget v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->m:F

    mul-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    goto :goto_14

    :cond_2b
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->i:Landroid/widget/ImageView;

    if-eqz p2, :cond_2c

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    :cond_2c
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :goto_14
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    if-lez p2, :cond_2d

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    :cond_2d
    return-void
.end method

.method public final setHostView(Lgf/j;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    return-void
.end method

.method public final setImage(Landroid/widget/ImageView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->i:Landroid/widget/ImageView;

    return-void
.end method

.method public final setShortcut(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->j:Z

    return-void
.end method

.method public final setSpanX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->k:I

    return-void
.end method

.method public final setSpanY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->l:I

    return-void
.end method
