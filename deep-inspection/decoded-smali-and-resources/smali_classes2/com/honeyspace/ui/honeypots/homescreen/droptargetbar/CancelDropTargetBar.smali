.class public Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;


# static fields
.field public static final synthetic m:I


# instance fields
.field public final e:Lmm/j;

.field public final h:Lmm/j;

.field public i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

.field public j:Z

.field public k:Landroid/view/ViewPropertyAnimator;

.field public final l:Lcom/honeyspace/ui/common/widget/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p2, 0x14

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->e:Lmm/j;

    const/16 p2, 0x13

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->h:Lmm/j;

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    new-instance p1, Lcom/honeyspace/ui/common/widget/a;

    const/4 p2, 0x5

    invoke-direct {p1, p2, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->l:Lcom/honeyspace/ui/common/widget/a;

    return-void
.end method

.method public static final synthetic a(Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->setDropTargetVisibility(Z)V

    return-void
.end method

.method private final getDeviceStatusSource()Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    return-object p0
.end method

.method private final getVisibleButtons()I
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    const/16 v0, 0x8

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const-string p0, "dropTarget"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method private final setDropTargetVisibility(Z)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    const/4 v1, 0x0

    const-string v2, "dropTarget"

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getCancelVisible()Z

    move-result v0

    if-eq v0, p1, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->setCancelVisible(Z)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    :goto_1
    return-void

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public final b()V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    const-string v1, "dropTarget"

    const/4 v2, 0x0

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v3, 0x0

    const/16 v4, 0x8

    const/4 v5, 0x1

    if-eq v0, v4, :cond_0

    iput-boolean v5, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->j:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    invoke-direct {p0, v5}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->setDropTargetVisibility(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v6, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v6

    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sget-object v6, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v7

    if-nez v7, :cond_3

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getDeviceStatusSource()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v7

    invoke-static {v7, v3, v5, v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isMainState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Point;->y:I

    const v8, 0x7f0900a7

    invoke-virtual {v6, v8, v7, v5}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v6

    float-to-int v6, v6

    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Insets;->left:I

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Insets;->right:I

    invoke-virtual {p0, v6, v3, v7, v3}, Landroid/view/View;->setPadding(IIII)V

    goto/16 :goto_3

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Point;->y:I

    const v8, 0x7f09009e

    invoke-virtual {v6, v8, v7, v5}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v6

    float-to-int v6, v6

    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Insets;->left:I

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Insets;->right:I

    invoke-virtual {p0, v6, v3, v7, v3}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_3

    :cond_3
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f070198

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v7

    float-to-int v7, v7

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->top:I

    goto :goto_1

    :cond_4
    move v8, v3

    :goto_1
    add-int/2addr v7, v8

    iput v7, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f07019c

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v7

    float-to-int v7, v7

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Rect;->top:I

    goto :goto_2

    :cond_5
    move v6, v3

    :goto_2
    add-int/2addr v7, v6

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Insets;->left:I

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Insets;->right:I

    invoke-virtual {p0, v6, v7, v8, v3}, Landroid/view/View;->setPadding(IIII)V

    :goto_3
    const/16 v3, 0x31

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getVisibleButtons()I

    move-result v3

    if-ne v3, v5, :cond_8

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->h()V

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz v3, :cond_6

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-virtual {v3, v0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->g(I)V

    goto :goto_4

    :cond_6
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_7
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_8
    :goto_4
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, v4, :cond_b

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getCancelVisible()Z

    move-result v0

    if-eqz v0, :cond_b

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->c()V

    goto :goto_5

    :cond_9
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_a
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_b
    :goto_5
    return-void

    :cond_c
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_d
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 4

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "dragEvent"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    const-string v1, "dropTarget"

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz p0, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e:Z

    if-eqz p1, :cond_9

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->b(Z)V

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->d(Z)V

    iput-boolean v2, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e:Z

    goto/16 :goto_3

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_1
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz p0, :cond_5

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->j:Ltb/b;

    if-nez p1, :cond_1

    new-instance p1, Ltb/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result v1

    invoke-direct {p1, p2, v0, v1}, Ltb/b;-><init>(Landroid/content/Context;II)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->j:Ltb/b;

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;

    if-eqz p2, :cond_1

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_1
    iget-boolean p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->h:Z

    const/4 p2, 0x4

    if-eqz p1, :cond_3

    iput-boolean v3, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e:Z

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->j:Ltb/b;

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->b(Z)V

    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->d(Z)V

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->j:Ltb/b;

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    invoke-virtual {p0, p2}, Landroid/view/View;->sendAccessibilityEvent(I)V

    goto :goto_3

    :cond_5
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_2
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz p0, :cond_6

    iput-boolean v2, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e:Z

    iput-boolean v2, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->h:Z

    iget-boolean p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->k:Z

    if-nez p1, :cond_9

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->p:Lum/a;

    if-eqz p0, :cond_9

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_3

    :cond_6
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_3
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz p0, :cond_7

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->f(Landroid/view/DragEvent;)V

    goto :goto_3

    :cond_7
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_4
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz p0, :cond_a

    iget-boolean p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->h:Z

    if-eqz p1, :cond_8

    goto :goto_2

    :cond_8
    const/16 v2, 0x8

    :goto_2
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    :goto_3
    :pswitch_5
    move v2, v3

    goto :goto_4

    :cond_a
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :goto_4
    return v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_5
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onFinishInflate()V
    .locals 3

    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTarget"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->setDropTargetBar(Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;)V

    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->getVisibleButtons()I

    return-void
.end method
