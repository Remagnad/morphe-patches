.class public final Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame$Companion;

.field private static final HALF_ALPHA:I = 0x7f

.field private static final INVALID:I = -0x1


# instance fields
.field private final cellHeight:I

.field private final cellWidth:I

.field private final cellX:I

.field private final cellY:I

.field private final isRtl:Z

.field private spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

.field private final tag:Ljava/lang/String;

.field private targetItemId:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->Companion:Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIIIZ)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->cellX:I

    iput p3, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->cellY:I

    iput p4, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->cellWidth:I

    iput p5, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->cellHeight:I

    iput-boolean p6, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->isRtl:Z

    const-string p1, "WidgetFocusOutlineFrame"

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->tag:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->targetItemId:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->initViews()V

    return-void
.end method

.method private final getDefaultInset()Landroid/graphics/Rect;
    .locals 5

    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->resize_frame_background_padding:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    invoke-direct {v0, v1, v3, v4, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method private final initViews()V
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$drawable;->widget_outline_frame:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "resources.getDrawable(R.\u2026dget_outline_frame, null)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x7f

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(I)V

    return-void
.end method

.method private final setLayoutParamsForReady()V
    .locals 10

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/ui/common/widget/SpannableView;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    new-instance v9, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result v4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellVSpan()I

    move-result v5

    const/4 v6, 0x0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->getDefaultInset()Landroid/graphics/Rect;

    move-result-object v7

    const/4 v8, 0x1

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;-><init>(IIIILcom/honeyspace/ui/common/widget/ResizeResult;Landroid/graphics/Rect;Z)V

    invoke-virtual {p0, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->setupLayoutParams()V

    return-void

    :cond_0
    const-string p0, "spannableView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final setupLayoutParams()V
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_1

    iget v1, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->cellWidth:I

    iget v2, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->cellHeight:I

    iget v3, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->cellX:I

    iget-boolean v4, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->isRtl:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setup(IIIZ)V

    sget-object v2, Lmm/n;->a:Lmm/n;

    :cond_1
    if-nez v2, :cond_2

    const-string v0, "setupLayoutParams() - Not CellLayout.LayoutParams"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setTargetSpannableView$uicommon_release(Lcom/honeyspace/ui/common/widget/SpannableView;)V
    .locals 1

    const-string v0, "spannableView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    check-cast p1, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {p1}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->targetItemId:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineFrame;->setLayoutParamsForReady()V

    return-void
.end method
