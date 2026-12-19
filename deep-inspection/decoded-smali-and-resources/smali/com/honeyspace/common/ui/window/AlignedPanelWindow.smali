.class public abstract Lcom/honeyspace/common/ui/window/AlignedPanelWindow;
.super Lcom/honeyspace/common/ui/window/PanelWindow;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;,
        Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WhenMappings;,
        Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;
    }
.end annotation


# instance fields
.field private final align:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

.field private final anchorView:Landroid/view/View;

.field private positionX:I

.field private positionY:I

.field protected windowPosition:Landroid/graphics/Point;

.field private windowPositionType:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;Z)V
    .locals 13

    move-object v11, p0

    move-object/from16 v12, p3

    const-string v0, "context"

    move-object v1, p1

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "align"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v9, 0x7e

    const/4 v10, 0x0

    move-object v0, p0

    move/from16 v8, p4

    .line 3
    invoke-direct/range {v0 .. v10}, Lcom/honeyspace/common/ui/window/PanelWindow;-><init>(Landroid/content/Context;IIIZZLandroid/view/WindowManager$LayoutParams;ZILkotlin/jvm/internal/f;)V

    move-object v0, p2

    .line 4
    iput-object v0, v11, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->anchorView:Landroid/view/View;

    .line 5
    iput-object v12, v11, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->align:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    .line 6
    sget-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->DEFAULT:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    iput-object v0, v11, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->windowPositionType:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;ZILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    .line 1
    sget-object p3, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->POINTER:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    const/4 p4, 0x1

    .line 2
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;Z)V

    return-void
.end method

.method private final adjustPositionInScreenBound(Landroid/graphics/Point;)V
    .locals 5

    iget v0, p1, Landroid/graphics/Point;->x:I

    iget v1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getXMargin()I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getDisplayWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getXMargin()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    sub-int/2addr v2, v3

    if-le v0, v2, :cond_0

    move v0, v2

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getYMargin()I

    move-result v2

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getDisplayHeight()I

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getYMargin()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    sub-int/2addr v3, p0

    if-ge v1, v2, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    if-le v1, v3, :cond_2

    move v1, v3

    :cond_2
    :goto_0
    iput v0, p1, Landroid/graphics/Point;->x:I

    iput v1, p1, Landroid/graphics/Point;->y:I

    return-void
.end method

.method private final getAnimationFromWindowPosition()I
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->windowPositionType:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    sget-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    sget p0, Lcom/honeyspace/common/R$style;->DeskPanelWindowAnimation:I

    goto :goto_0

    :cond_0
    sget p0, Lcom/honeyspace/common/R$style;->RightBottomPanelAnimation:I

    goto :goto_0

    :cond_1
    sget p0, Lcom/honeyspace/common/R$style;->RightTopPanelAnimation:I

    goto :goto_0

    :cond_2
    sget p0, Lcom/honeyspace/common/R$style;->LeftBottomPanelAnimation:I

    goto :goto_0

    :cond_3
    sget p0, Lcom/honeyspace/common/R$style;->LeftTopPanelAnimation:I

    :goto_0
    return p0
.end method

.method private final getLayoutRTL()Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final resolveWindowPosition()V
    .locals 9

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/view/View;->measure(II)V

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    iget-object v2, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->align:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    sget-object v3, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->DEFAULT_ON_POSITION:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    if-ne v2, v3, :cond_1

    iget v2, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->positionY:I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getDisplayHeight()I

    move-result v3

    if-ge v2, v3, :cond_0

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->POINTER_APP_ICON:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->ABOVE_TASKBAR:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    :cond_1
    :goto_0
    sget-object v3, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const-string v4, "Required value was null."

    const/4 v5, 0x1

    const/4 v6, 0x2

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    iget v1, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->positionX:I

    iget v3, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->positionY:I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    sub-int v4, v1, v4

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    sub-int v5, v3, v5

    invoke-direct {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getLayoutRTL()Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    add-int/2addr v6, v1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getDisplayWidth()I

    move-result v7

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getXMargin()I

    move-result v8

    sub-int/2addr v7, v8

    if-le v6, v7, :cond_4

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getXMargin()I

    move-result v6

    if-ge v4, v6, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    move v1, v4

    :cond_4
    :goto_2
    iput v1, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    add-int/2addr v1, v3

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getDisplayHeight()I

    move-result v6

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getYMargin()I

    move-result v7

    sub-int/2addr v6, v7

    if-gt v1, v6, :cond_5

    sget-object v1, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->POINTER_APP_ICON:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    if-ne v2, v1, :cond_6

    :cond_5
    move v3, v5

    :cond_6
    iput v3, v0, Landroid/graphics/Point;->y:I

    iget v1, v0, Landroid/graphics/Point;->x:I

    if-ne v1, v4, :cond_8

    if-ne v3, v5, :cond_7

    sget-object v1, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->LEFT_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    goto :goto_3

    :cond_7
    sget-object v1, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->LEFT_BOTTOM:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    goto :goto_3

    :cond_8
    if-ne v3, v5, :cond_9

    sget-object v1, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->RIGHT_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    goto :goto_3

    :cond_9
    sget-object v1, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->RIGHT_BOTTOM:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    :goto_3
    iput-object v1, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->windowPositionType:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    goto/16 :goto_6

    :pswitch_1
    new-array v2, v6, [I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getAnchorView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_b

    invoke-virtual {v3, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v2, v2, v1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getAnchorView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v1

    :cond_a
    div-int/2addr v1, v6

    add-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    div-int/2addr v2, v6

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getDisplayHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getYMargin()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Point;->y:I

    invoke-direct {p0, v0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->adjustPositionInScreenBound(Landroid/graphics/Point;)V

    goto/16 :goto_6

    :cond_b
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_2
    new-array v2, v6, [I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getAnchorView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_e

    invoke-virtual {v3, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v3, v2, v1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getAnchorView()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_c

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    goto :goto_4

    :cond_c
    move v4, v1

    :goto_4
    div-int/2addr v4, v6

    add-int/2addr v4, v3

    aget v3, v2, v5

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v7

    div-int/2addr v7, v6

    sub-int/2addr v4, v7

    iput v4, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getYMargin()I

    move-result v4

    sub-int/2addr v3, v4

    iput v3, v0, Landroid/graphics/Point;->y:I

    invoke-direct {p0, v0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->adjustPositionInScreenBound(Landroid/graphics/Point;)V

    aget v1, v2, v1

    aget v2, v2, v5

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getAnchorView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_d

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_5

    :cond_d
    const/4 v3, 0x0

    :goto_5
    iget v4, v0, Landroid/graphics/Point;->x:I

    iget v5, v0, Landroid/graphics/Point;->y:I

    const-string v6, "PanelWindowPosition - ownerPosition("

    const-string v7, ", "

    const-string v8, " - anchorViewWidth("

    invoke-static {v6, v1, v7, v2, v8}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ") - position("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AlignedPanelWindow"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :cond_e
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_3
    new-array v2, v6, [I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getAnchorView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_f

    invoke-virtual {v3, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v1, v2, v1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getXMargin()I

    move-result v3

    sub-int/2addr v1, v3

    iput v1, v0, Landroid/graphics/Point;->x:I

    aget v1, v2, v5

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    div-int/2addr v2, v6

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getYMargin()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Point;->y:I

    goto :goto_6

    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_4
    iget v1, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->positionX:I

    iput v1, v0, Landroid/graphics/Point;->x:I

    iget v1, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->positionY:I

    iput v1, v0, Landroid/graphics/Point;->y:I

    :goto_6
    invoke-virtual {p0, v0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->setWindowPosition(Landroid/graphics/Point;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public getAnchorView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->anchorView:Landroid/view/View;

    return-object p0
.end method

.method public final getDisplayHeight()I
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    return p0
.end method

.method public final getDisplayWidth()I
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    return p0
.end method

.method public getLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 7

    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/16 v3, 0x7d8

    const v4, 0x40028

    const/4 v5, -0x3

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->align:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    sget-object v1, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0x53

    goto :goto_0

    :cond_0
    const/16 v0, 0x33

    :goto_0
    iput v0, v6, Landroid/view/WindowManager$LayoutParams;->gravity:I

    invoke-direct {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->resolveWindowPosition()V

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getWindowPosition()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    iput v0, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getWindowPosition()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    iput v0, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {v6, v1}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsIgnoringVisibility(Z)V

    invoke-direct {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getAnimationFromWindowPosition()I

    move-result p0

    iput p0, v6, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    return-object v6
.end method

.method public getWindowPosition()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->windowPosition:Landroid/graphics/Point;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "windowPosition"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getXMargin()I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/common/R$dimen;->arranged_panel_window_x_margin:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method public getYMargin()I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/common/R$dimen;->arranged_panel_window_y_margin:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method public onCreate(Landroid/view/ViewGroup;)V
    .locals 1

    const-string v0, "root"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->onCreate(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public final setPosition(II)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->positionX:I

    iput p2, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->positionY:I

    return-void
.end method

.method public setWindowPosition(Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->windowPosition:Landroid/graphics/Point;

    return-void
.end method
