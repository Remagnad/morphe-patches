.class public final Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Landroid/view/View$OnDragListener;


# static fields
.field public static final synthetic j:I


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lra/i0;

.field public i:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "DragGuide"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->e:Ljava/lang/String;

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    return-void
.end method


# virtual methods
.method public final getDragGuideDragListener()Lra/i0;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->h:Lra/i0;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 10

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v3, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v1, :cond_4

    :goto_2
    move v4, v3

    goto :goto_4

    :cond_4
    :goto_3
    move v4, v2

    :goto_4
    if-eqz v4, :cond_5

    goto/16 :goto_d

    :cond_5
    if-nez v0, :cond_6

    goto/16 :goto_6

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_9

    invoke-virtual {p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    instance-of v4, v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v4, :cond_7

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    goto :goto_5

    :cond_7
    move-object v0, p1

    :goto_5
    if-eqz v0, :cond_12

    const-string v4, "ACTION_DROP"

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v4, :cond_12

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDropCallback()Lum/e;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/ui/common/drag/DropTarget$AppsDragGuide;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$AppsDragGuide;

    invoke-interface {v4, v5, v0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/honeyspace/ui/common/iconview/IconView;

    new-array v1, v1, [I

    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v5

    aget v6, v1, v2

    int-to-float v6, v6

    add-float/2addr v5, v6

    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result p2

    aget v1, v1, v3

    int-to-float v1, v1

    add-float/2addr p2, v1

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v1

    new-instance v6, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    if-eqz v7, :cond_8

    const/4 p1, 0x7

    invoke-static {v7, v2, v2, p1}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object p1

    :cond_8
    invoke-virtual {v6, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v6, v5}, Landroid/view/View;->setX(F)V

    div-int/lit8 p1, v1, 0x2

    int-to-float p1, p1

    sub-float/2addr p2, p1

    invoke-virtual {v6, p2}, Landroid/view/View;->setY(F)V

    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p1, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v6, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const-string p2, "dragIconView.layoutParams"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget p2, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/high16 v1, -0x80000000

    invoke-static {p2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {p1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-virtual {v6, p2, p1}, Landroid/view/View;->measure(II)V

    new-instance p1, Li1/a;

    const/16 p2, 0x9

    invoke-direct {p1, p2, p0, v0}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance p2, Landroidx/dynamicanimation/animation/q;

    new-instance v0, Landroidx/dynamicanimation/animation/p;

    invoke-direct {v0}, Landroidx/dynamicanimation/animation/p;-><init>()V

    invoke-direct {p2, v0}, Landroidx/dynamicanimation/animation/q;-><init>(Landroidx/dynamicanimation/animation/p;)V

    new-instance v0, Lra/h0;

    invoke-direct {v0, v2, p0, v6}, Lra/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroidx/dynamicanimation/animation/k;->b(Landroidx/dynamicanimation/animation/i;)V

    new-instance p0, Lcom/honeyspace/ui/common/c;

    invoke-direct {p0, v6, p1, v3}, Lcom/honeyspace/ui/common/c;-><init>(Landroid/widget/ImageView;Ljava/lang/Object;I)V

    invoke-virtual {p2, p0}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    new-instance p0, Landroidx/dynamicanimation/animation/r;

    invoke-direct {p0}, Landroidx/dynamicanimation/animation/r;-><init>()V

    const/high16 p1, 0x43480000    # 200.0f

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/r;->b(F)V

    const p1, 0x3f47ae14    # 0.78f

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/r;->a(F)V

    iput-object p0, p2, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const p0, 0x3b03126f    # 0.002f

    invoke-virtual {p2, p0}, Landroidx/dynamicanimation/animation/k;->e(F)V

    const/4 p0, 0x0

    invoke-virtual {p2, p0}, Landroidx/dynamicanimation/animation/k;->g(F)V

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {p2, p0}, Landroidx/dynamicanimation/animation/q;->k(F)V

    goto :goto_d

    :cond_9
    :goto_6
    if-nez v0, :cond_a

    goto :goto_8

    :cond_a
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v4, 0x5

    if-ne v1, v4, :cond_c

    invoke-virtual {p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object p2

    instance-of v0, p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_b

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    goto :goto_7

    :cond_b
    move-object p2, p1

    :goto_7
    if-eqz p2, :cond_12

    const-string v0, "ACTION_DRAG_ENTERED"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->i:Lkotlinx/coroutines/Job;

    if-nez v0, :cond_12

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lra/j0;

    invoke-direct {v7, p0, p2, p1}, Lra/j0;-><init>(Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;Lcom/honeyspace/ui/common/drag/DragInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->i:Lkotlinx/coroutines/Job;

    goto :goto_d

    :cond_c
    :goto_8
    if-nez v0, :cond_d

    goto :goto_9

    :cond_d
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 v1, 0x6

    if-ne p2, v1, :cond_e

    goto :goto_a

    :cond_e
    :goto_9
    if-nez v0, :cond_f

    goto :goto_b

    :cond_f
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 v0, 0x4

    if-ne p2, v0, :cond_10

    :goto_a
    move p2, v3

    goto :goto_c

    :cond_10
    :goto_b
    move p2, v2

    :goto_c
    if-eqz p2, :cond_13

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->i:Lkotlinx/coroutines/Job;

    if-eqz p2, :cond_11

    invoke-static {p2, p1, v3, p1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_11
    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->i:Lkotlinx/coroutines/Job;

    :cond_12
    :goto_d
    move v2, v3

    :cond_13
    return v2
.end method

.method public final setDragGuideDragListener(Lra/i0;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->h:Lra/i0;

    return-void
.end method
