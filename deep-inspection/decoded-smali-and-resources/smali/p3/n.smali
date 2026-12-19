.class public abstract Lp3/n;
.super Landroid/view/ViewGroup;
.source "SourceFile"

# interfaces
.implements Ly0/v;
.implements Ly0/u;
.implements Ly0/r;
.implements Ly0/s;


# static fields
.field public static final Q:Landroid/view/animation/PathInterpolator;

.field public static final R:Z

.field public static final S:[I


# instance fields
.field public A:Z

.field public B:Lp3/a;

.field public C:I

.field public D:F

.field public E:F

.field public final F:I

.field public final G:I

.field public H:I

.field public I:Lp3/f;

.field public J:Lp3/h;

.field public K:Lp3/h;

.field public L:Lp3/i;

.field public M:Z

.field public N:I

.field public O:Z

.field public final P:Lp3/g;

.field public e:Landroid/view/View;

.field public h:Lp3/k;

.field public i:Z

.field public final j:I

.field public k:F

.field public l:F

.field public final m:Ly0/w;

.field public final n:Ly0/t;

.field public final o:[I

.field public final p:[I

.field public final q:[I

.field public r:Z

.field public s:Z

.field public final t:I

.field public u:I

.field public v:F

.field public w:F

.field public x:Z

.field public y:I

.field public final z:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3e2e147b    # 0.17f

    const v3, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v2, v2, v3, v1}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lp3/n;->Q:Landroid/view/animation/PathInterpolator;

    const/4 v0, 0x1

    sput-boolean v0, Lp3/n;->R:Z

    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x101000e

    aput v2, v0, v1

    sput-object v0, Lp3/n;->S:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lp3/n;->i:Z

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lp3/n;->k:F

    const/4 v1, 0x2

    new-array v2, v1, [I

    iput-object v2, p0, Lp3/n;->o:[I

    new-array v2, v1, [I

    iput-object v2, p0, Lp3/n;->p:[I

    new-array v2, v1, [I

    iput-object v2, p0, Lp3/n;->q:[I

    iput-boolean v0, p0, Lp3/n;->s:Z

    const/4 v2, -0x1

    iput v2, p0, Lp3/n;->y:I

    const/4 v3, 0x1

    iput-boolean v3, p0, Lp3/n;->z:Z

    iput v2, p0, Lp3/n;->C:I

    new-instance v2, Lp3/g;

    invoke-direct {v2, p0, v0}, Lp3/g;-><init>(Landroid/view/KeyEvent$Callback;I)V

    iput-object v2, p0, Lp3/n;->P:Lp3/g;

    new-instance v2, Lp3/h;

    invoke-direct {v2, p0, v1}, Lp3/h;-><init>(Lp3/n;I)V

    new-instance v1, Lp3/h;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, Lp3/h;-><init>(Lp3/n;I)V

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lp3/n;->j:I

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x10e0001

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, p0, Lp3/n;->t:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setWillNotDraw(Z)V

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v2, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x42200000    # 40.0f

    mul-float/2addr v2, v4

    float-to-int v2, v2

    iput v2, p0, Lp3/n;->N:I

    new-instance v2, Lp3/a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Lp3/a;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lp3/n;->B:Lp3/a;

    new-instance v2, Lp3/f;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Lp3/f;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lp3/n;->I:Lp3/f;

    iget v4, v2, Lp3/f;->i:F

    const/high16 v5, 0x40100000    # 2.25f

    mul-float/2addr v5, v4

    iget-object v6, v2, Lp3/f;->e:Lp3/e;

    iput v5, v6, Lp3/e;->i:F

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v4, v5

    iput v4, v6, Lp3/e;->h:F

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    iget-object v2, p0, Lp3/n;->B:Lp3/a;

    iget-object v4, p0, Lp3/n;->I:Lp3/f;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lp3/n;->B:Lp3/a;

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->setChildrenDrawingOrderEnabled(Z)V

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x42940000    # 74.0f

    mul-float/2addr v2, v1

    float-to-int v2, v2

    iput v2, p0, Lp3/n;->G:I

    const/high16 v4, 0x41d00000    # 26.0f

    mul-float/2addr v1, v4

    float-to-int v1, v1

    add-int/2addr v2, v1

    int-to-float v1, v2

    iput v1, p0, Lp3/n;->k:F

    new-instance v1, Ly0/w;

    invoke-direct {v1, v0}, Ly0/w;-><init>(I)V

    iput-object v1, p0, Lp3/n;->m:Ly0/w;

    new-instance v1, Ly0/t;

    invoke-direct {v1, p0}, Ly0/t;-><init>(Landroid/view/View;)V

    iput-object v1, p0, Lp3/n;->n:Ly0/t;

    invoke-virtual {p0, v3}, Lp3/n;->setNestedScrollingEnabled(Z)V

    iget v1, p0, Lp3/n;->N:I

    neg-int v1, v1

    iput v1, p0, Lp3/n;->u:I

    iput v1, p0, Lp3/n;->F:I

    sub-int/2addr v1, v0

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    add-int/2addr v1, v0

    iget-object v2, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lp3/n;->setTargetOffsetTopAndBottom(I)V

    sget-object v1, Lp3/n;->S:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    invoke-virtual {p0, p2}, Lp3/n;->setEnabled(Z)V

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private setColorViewAlpha(I)V
    .locals 1

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iget-object p0, p0, Lp3/n;->I:Lp3/f;

    invoke-virtual {p0, p1}, Lp3/f;->setAlpha(I)V

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 2

    iget-object p0, p0, Lp3/n;->e:Landroid/view/View;

    instance-of v0, p0, Landroid/widget/ListView;

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/ListView;

    invoke-static {p0, v1}, Lc1/h;->a(Landroid/widget/ListView;I)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0, v1}, Landroid/view/View;->canScrollVertically(I)Z

    move-result p0

    return p0
.end method

.method public final b(ILandroid/view/View;)V
    .locals 0

    if-nez p1, :cond_0

    invoke-virtual {p0, p2}, Lp3/n;->onStopNestedScroll(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public final c(Landroid/view/View;IIIII[I)V
    .locals 11

    move-object v0, p0

    if-eqz p6, :cond_0

    return-void

    :cond_0
    const/4 v9, 0x1

    aget v10, p7, v9

    iget-object v6, v0, Lp3/n;->p:[I

    if-nez p6, :cond_1

    iget-object v1, v0, Lp3/n;->n:Ly0/t;

    move v2, p2

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    invoke-virtual/range {v1 .. v8}, Ly0/t;->d(IIII[II[I)V

    :cond_1
    aget v1, p7, v9

    sub-int/2addr v1, v10

    sub-int v1, p5, v1

    if-nez v1, :cond_2

    iget-object v2, v0, Lp3/n;->p:[I

    aget v2, v2, v9

    add-int v2, p5, v2

    goto :goto_0

    :cond_2
    move v2, v1

    :goto_0
    if-gez v2, :cond_3

    invoke-virtual {p0}, Lp3/n;->a()Z

    move-result v3

    if-nez v3, :cond_3

    iget-boolean v3, v0, Lp3/n;->A:Z

    if-eqz v3, :cond_3

    iget v3, v0, Lp3/n;->l:F

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v3, v2

    iput v3, v0, Lp3/n;->l:F

    invoke-virtual {p0, v3}, Lp3/n;->i(F)V

    aget v0, p7, v9

    add-int/2addr v0, v1

    aput v0, p7, v9

    :cond_3
    return-void
.end method

.method public final d(Landroid/view/View;IIIII)V
    .locals 8

    iget-object v7, p0, Lp3/n;->q:[I

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v7}, Lp3/n;->c(Landroid/view/View;IIIII[I)V

    return-void
.end method

.method public final dispatchNestedFling(FFZ)Z
    .locals 0

    iget-object p0, p0, Lp3/n;->n:Ly0/t;

    invoke-virtual {p0, p1, p2, p3}, Ly0/t;->a(FFZ)Z

    move-result p0

    return p0
.end method

.method public final dispatchNestedPreFling(FF)Z
    .locals 0

    iget-object p0, p0, Lp3/n;->n:Ly0/t;

    invoke-virtual {p0, p1, p2}, Ly0/t;->b(FF)Z

    move-result p0

    return p0
.end method

.method public final dispatchNestedPreScroll(II[I[I)Z
    .locals 6

    iget-object v0, p0, Lp3/n;->n:Ly0/t;

    const/4 v5, 0x0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Ly0/t;->c(II[I[II)Z

    move-result p0

    return p0
.end method

.method public final dispatchNestedScroll(IIII[I)Z
    .locals 8

    iget-object v0, p0, Lp3/n;->n:Ly0/t;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v7}, Ly0/t;->e(IIII[II[I)Z

    move-result p0

    return p0
.end method

.method public final e(Landroid/view/View;Landroid/view/View;II)Z
    .locals 0

    if-nez p4, :cond_0

    invoke-virtual {p0, p1, p2, p3}, Lp3/n;->onStartNestedScroll(Landroid/view/View;Landroid/view/View;I)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final f(Landroid/view/View;Landroid/view/View;II)V
    .locals 0

    if-nez p4, :cond_0

    invoke-virtual {p0, p1, p2, p3}, Lp3/n;->onNestedScrollAccepted(Landroid/view/View;Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public final g(Landroid/view/View;II[II)V
    .locals 0

    if-nez p5, :cond_0

    invoke-virtual {p0, p1, p2, p3, p4}, Lp3/n;->onNestedPreScroll(Landroid/view/View;II[I)V

    :cond_0
    return-void
.end method

.method public final getChildDrawingOrder(II)I
    .locals 0

    iget p0, p0, Lp3/n;->C:I

    if-gez p0, :cond_0

    return p2

    :cond_0
    add-int/lit8 p1, p1, -0x1

    if-ne p2, p1, :cond_1

    return p0

    :cond_1
    if-lt p2, p0, :cond_2

    add-int/lit8 p2, p2, 0x1

    :cond_2
    return p2
.end method

.method public getNestedScrollAxes()I
    .locals 1

    iget-object p0, p0, Lp3/n;->m:Ly0/w;

    iget v0, p0, Ly0/w;->a:I

    iget p0, p0, Ly0/w;->b:I

    or-int/2addr p0, v0

    return p0
.end method

.method public getProgressCircleDiameter()I
    .locals 0

    iget p0, p0, Lp3/n;->N:I

    return p0
.end method

.method public getProgressViewEndOffset()I
    .locals 0

    iget p0, p0, Lp3/n;->G:I

    return p0
.end method

.method public getProgressViewStartOffset()I
    .locals 0

    iget p0, p0, Lp3/n;->F:I

    return p0
.end method

.method public final h()V
    .locals 3

    iget-object v0, p0, Lp3/n;->e:Landroid/view/View;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v1, p0, Lp3/n;->e:Landroid/view/View;

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public final hasNestedScrollingParent()Z
    .locals 1

    const/4 v0, 0x0

    iget-object p0, p0, Lp3/n;->n:Ly0/t;

    invoke-virtual {p0, v0}, Ly0/t;->g(I)Z

    move-result p0

    return p0
.end method

.method public final i(F)V
    .locals 9

    iget v0, p0, Lp3/n;->k:F

    div-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-double v2, v0

    const-wide v4, 0x3fd999999999999aL    # 0.4

    sub-double/2addr v2, v4

    const-wide/16 v4, 0x0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lp3/n;->k:F

    sub-float/2addr v0, v2

    iget v2, p0, Lp3/n;->H:I

    iget v3, p0, Lp3/n;->G:I

    if-lez v2, :cond_0

    int-to-float v2, v2

    goto :goto_0

    :cond_0
    int-to-float v2, v3

    :goto_0
    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v2

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    div-float/2addr v0, v2

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v4, 0x40800000    # 4.0f

    div-float/2addr v0, v4

    float-to-double v5, v0

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->pow(DD)D

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    iget-boolean v0, p0, Lp3/n;->z:Z

    if-nez v0, :cond_2

    iget-object v6, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v6, v1}, Landroid/view/View;->setScaleX(F)V

    iget-object v6, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v6, v1}, Landroid/view/View;->setScaleY(F)V

    :cond_2
    if-eqz v0, :cond_3

    const v0, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, p1

    iget v6, p0, Lp3/n;->k:F

    div-float/2addr v6, v4

    div-float/2addr v0, v6

    const v6, 0x3e4ccccd    # 0.2f

    add-float/2addr v0, v6

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p0, v0}, Lp3/n;->setAnimationProgress(F)V

    iget-object v0, p0, Lp3/n;->I:Lp3/f;

    iget v6, p0, Lp3/n;->k:F

    div-float/2addr v6, v4

    div-float v6, p1, v6

    invoke-static {v1, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float/2addr v6, v7

    float-to-int v6, v6

    invoke-virtual {v0, v6}, Lp3/f;->setAlpha(I)V

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget v6, p0, Lp3/n;->k:F

    div-float/2addr v6, v4

    div-float v6, p1, v6

    invoke-static {v1, v6}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, v7

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_3
    iget v0, p0, Lp3/n;->k:F

    cmpg-float v0, p1, v0

    if-gez v0, :cond_4

    iput-boolean v5, p0, Lp3/n;->s:Z

    goto :goto_1

    :cond_4
    sget-boolean v0, Lp3/n;->R:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lp3/n;->s:Z

    if-nez v0, :cond_5

    const/16 v0, 0x6c

    invoke-static {v0}, Ltm/a;->n0(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lp3/n;->s:Z

    iget-object v1, p0, Lp3/n;->I:Lp3/f;

    iget-object v1, v1, Lp3/f;->e:Lp3/e;

    iget v1, v1, Lp3/e;->j:I

    const/16 v6, 0xff

    if-ge v1, v6, :cond_7

    iget-object v1, p0, Lp3/n;->L:Lp3/i;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Landroid/view/animation/Animation;->hasStarted()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {v1}, Landroid/view/animation/Animation;->hasEnded()Z

    move-result v1

    if-nez v1, :cond_6

    move v5, v0

    :cond_6
    if-nez v5, :cond_7

    iget-object v0, p0, Lp3/n;->I:Lp3/f;

    iget-object v0, v0, Lp3/f;->e:Lp3/e;

    iget v0, v0, Lp3/e;->j:I

    new-instance v1, Lp3/i;

    invoke-direct {v1, p0, v0}, Lp3/i;-><init>(Lp3/n;I)V

    const-wide/16 v5, 0x12c

    invoke-virtual {v1, v5, v6}, Landroid/view/animation/Animation;->setDuration(J)V

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    const/4 v5, 0x0

    iput-object v5, v0, Lp3/a;->e:Landroid/view/animation/Animation$AnimationListener;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    iput-object v1, p0, Lp3/n;->L:Lp3/i;

    :cond_7
    :goto_1
    iget v0, p0, Lp3/n;->k:F

    div-float v1, v0, v4

    sub-float/2addr p1, v1

    cmpl-float v1, p1, v2

    if-lez v1, :cond_8

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v0, v1

    div-float/2addr v0, v4

    div-float/2addr p1, v0

    iget-object v0, p0, Lp3/n;->I:Lp3/f;

    invoke-virtual {v0, p1}, Lp3/f;->a(F)V

    goto :goto_2

    :cond_8
    iget-object p1, p0, Lp3/n;->I:Lp3/f;

    invoke-virtual {p1, v2}, Lp3/f;->a(F)V

    :goto_2
    iget p1, p0, Lp3/n;->u:I

    sub-int/2addr v3, p1

    invoke-virtual {p0, v3}, Lp3/n;->setTargetOffsetTopAndBottom(I)V

    return-void
.end method

.method public final isNestedScrollingEnabled()Z
    .locals 0

    iget-object p0, p0, Lp3/n;->n:Ly0/t;

    iget-boolean p0, p0, Ly0/t;->d:Z

    return p0
.end method

.method public final j()V
    .locals 2

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    iget-object v0, p0, Lp3/n;->I:Lp3/f;

    invoke-virtual {v0}, Lp3/f;->stop()V

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const/16 v0, 0xff

    invoke-direct {p0, v0}, Lp3/n;->setColorViewAlpha(I)V

    iget-boolean v0, p0, Lp3/n;->z:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lp3/n;->setAnimationProgress(F)V

    goto :goto_0

    :cond_0
    iget v0, p0, Lp3/n;->F:I

    iget v1, p0, Lp3/n;->u:I

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lp3/n;->setTargetOffsetTopAndBottom(I)V

    :goto_0
    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iput v0, p0, Lp3/n;->u:I

    return-void
.end method

.method public final k(ZZ)V
    .locals 1

    iget-boolean v0, p0, Lp3/n;->i:Z

    if-eq v0, p1, :cond_3

    iput-boolean p2, p0, Lp3/n;->M:Z

    invoke-virtual {p0}, Lp3/n;->h()V

    iput-boolean p1, p0, Lp3/n;->i:Z

    if-eqz p1, :cond_2

    if-eqz p1, :cond_1

    iget-object p1, p0, Lp3/n;->I:Lp3/f;

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Lp3/f;->setAlpha(I)V

    iget-object p1, p0, Lp3/n;->I:Lp3/f;

    invoke-virtual {p1}, Lp3/f;->start()V

    iget-boolean p1, p0, Lp3/n;->M:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lp3/n;->h:Lp3/k;

    if-eqz p1, :cond_0

    check-cast p1, Lcl/k;

    invoke-virtual {p1}, Lcl/k;->a()V

    :cond_0
    iget-object p1, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    iput p1, p0, Lp3/n;->u:I

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lp3/n;->j()V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lp3/n;->P:Lp3/g;

    invoke-virtual {p0, p1}, Lp3/n;->m(Lp3/g;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public final l(F)V
    .locals 3

    iget v0, p0, Lp3/n;->w:F

    sub-float/2addr p1, v0

    iget v1, p0, Lp3/n;->j:I

    int-to-float v2, v1

    cmpl-float p1, p1, v2

    if-lez p1, :cond_0

    iget-boolean p1, p0, Lp3/n;->x:Z

    if-nez p1, :cond_0

    int-to-float p1, v1

    add-float/2addr v0, p1

    iput v0, p0, Lp3/n;->v:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lp3/n;->x:Z

    iget-object p1, p0, Lp3/n;->B:Lp3/a;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    iget-object p0, p0, Lp3/n;->I:Lp3/f;

    const/16 p1, 0x33

    invoke-virtual {p0, p1}, Lp3/f;->setAlpha(I)V

    :cond_0
    return-void
.end method

.method public final m(Lp3/g;)V
    .locals 3

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0}, Landroid/view/View;->getScaleX()F

    move-result v0

    iput v0, p0, Lp3/n;->D:F

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    iput v0, p0, Lp3/n;->E:F

    new-instance v0, Lp3/h;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lp3/h;-><init>(Lp3/n;I)V

    iput-object v0, p0, Lp3/n;->K:Lp3/h;

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    iget-object v0, p0, Lp3/n;->K:Lp3/h;

    sget-object v1, Lp3/n;->Q:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    iput-object p1, v0, Lp3/a;->e:Landroid/view/animation/Animation$AnimationListener;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    iget-object p1, p0, Lp3/n;->B:Lp3/a;

    iget-object p0, p0, Lp3/n;->K:Lp3/h;

    invoke-virtual {p1, p0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 0

    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    invoke-virtual {p0}, Lp3/n;->j()V

    return-void
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    invoke-virtual {p0}, Lp3/n;->h()V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    iget-boolean v1, p0, Lp3/n;->A:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    const-string v5, "n"

    if-eqz v1, :cond_1

    if-eq v0, v2, :cond_0

    if-ne v0, v4, :cond_1

    invoke-virtual {p0}, Lp3/n;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const-string v1, "onInterceptTouchEvent() refresh cancelled by list scrolling or touch release, mActionDown = false"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iput-boolean v3, p0, Lp3/n;->A:Z

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {p0}, Lp3/n;->a()Z

    move-result v1

    if-nez v1, :cond_d

    iget-boolean v1, p0, Lp3/n;->i:Z

    if-nez v1, :cond_d

    iget-boolean v1, p0, Lp3/n;->r:Z

    if-eqz v1, :cond_2

    goto/16 :goto_2

    :cond_2
    if-eqz v0, :cond_a

    const/4 v1, -0x1

    if-eq v0, v2, :cond_9

    if-eq v0, v4, :cond_5

    const/4 v4, 0x3

    if-eq v0, v4, :cond_9

    const/4 v1, 0x6

    if-eq v0, v1, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iget v4, p0, Lp3/n;->y:I

    if-ne v1, v4, :cond_c

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    move v2, v3

    :goto_0
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lp3/n;->y:I

    goto :goto_1

    :cond_5
    iget v0, p0, Lp3/n;->y:I

    if-ne v0, v1, :cond_6

    const-string p0, "Got ACTION_MOVE event but don\'t have an active pointer id."

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_6
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-gez v0, :cond_7

    return v3

    :cond_7
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iget-boolean v0, p0, Lp3/n;->A:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0, p1}, Lp3/n;->l(F)V

    goto :goto_1

    :cond_8
    iput-boolean v3, p0, Lp3/n;->x:Z

    return v3

    :cond_9
    iput-boolean v3, p0, Lp3/n;->x:Z

    iput v1, p0, Lp3/n;->y:I

    const-string p1, "onInterceptTouchEvent() ACTION_UP_CANCEL!"

    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iput-boolean v3, p0, Lp3/n;->A:Z

    goto :goto_1

    :cond_a
    const-string v0, "onInterceptTouchEvent() ACTION_DOWN!"

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iput-boolean v2, p0, Lp3/n;->A:Z

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iget v1, p0, Lp3/n;->F:I

    sub-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lp3/n;->setTargetOffsetTopAndBottom(I)V

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lp3/n;->y:I

    iput-boolean v3, p0, Lp3/n;->x:Z

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-gez v0, :cond_b

    return v3

    :cond_b
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lp3/n;->w:F

    :cond_c
    :goto_1
    iget-boolean p0, p0, Lp3/n;->x:Z

    return p0

    :cond_d
    :goto_2
    return v3
.end method

.method public final onLayout(ZIIII)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p3

    if-nez p3, :cond_0

    return-void

    :cond_0
    iget-object p3, p0, Lp3/n;->e:Landroid/view/View;

    if-nez p3, :cond_1

    invoke-virtual {p0}, Lp3/n;->h()V

    :cond_1
    iget-object p3, p0, Lp3/n;->e:Landroid/view/View;

    if-nez p3, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    sub-int v0, p1, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    sub-int/2addr p2, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    sub-int/2addr p2, v1

    add-int/2addr v0, p4

    add-int/2addr p2, p5

    invoke-virtual {p3, p4, p5, v0, p2}, Landroid/view/View;->layout(IIII)V

    iget-object p2, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    iget-object p3, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    iget-object p4, p0, Lp3/n;->B:Lp3/a;

    div-int/lit8 p1, p1, 0x2

    div-int/lit8 p2, p2, 0x2

    sub-int p5, p1, p2

    iget p0, p0, Lp3/n;->u:I

    add-int/2addr p1, p2

    add-int/2addr p3, p0

    invoke-virtual {p4, p5, p0, p1, p3}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method public final onMeasure(II)V
    .locals 3

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    iget-object p1, p0, Lp3/n;->e:Landroid/view/View;

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lp3/n;->h()V

    :cond_0
    iget-object p1, p0, Lp3/n;->e:Landroid/view/View;

    if-nez p1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    sub-int/2addr p2, v0

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    invoke-virtual {p1, p2, v1}, Landroid/view/View;->measure(II)V

    iget-object p1, p0, Lp3/n;->B:Lp3/a;

    iget p2, p0, Lp3/n;->N:I

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    iget v1, p0, Lp3/n;->N:I

    invoke-static {v1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/view/View;->measure(II)V

    const/4 p1, -0x1

    iput p1, p0, Lp3/n;->C:I

    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    if-ge p1, p2, :cond_3

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    if-ne p2, v0, :cond_2

    iput p1, p0, Lp3/n;->C:I

    goto :goto_1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public final onNestedFling(Landroid/view/View;FFZ)Z
    .locals 0

    invoke-virtual {p0, p2, p3, p4}, Lp3/n;->dispatchNestedFling(FFZ)Z

    move-result p0

    return p0
.end method

.method public final onNestedPreFling(Landroid/view/View;FF)Z
    .locals 0

    invoke-virtual {p0, p2, p3}, Lp3/n;->dispatchNestedPreFling(FF)Z

    move-result p0

    return p0
.end method

.method public final onNestedPreScroll(Landroid/view/View;II[I)V
    .locals 4

    const/4 p1, 0x1

    if-lez p3, :cond_1

    iget v0, p0, Lp3/n;->l:F

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-lez v2, :cond_1

    iget-boolean v2, p0, Lp3/n;->A:Z

    if-eqz v2, :cond_1

    int-to-float v2, p3

    cmpl-float v3, v2, v0

    if-lez v3, :cond_0

    float-to-int v0, v0

    aput v0, p4, p1

    iput v1, p0, Lp3/n;->l:F

    goto :goto_0

    :cond_0
    sub-float/2addr v0, v2

    iput v0, p0, Lp3/n;->l:F

    aput p3, p4, p1

    :goto_0
    iget v0, p0, Lp3/n;->l:F

    invoke-virtual {p0, v0}, Lp3/n;->i(F)V

    :cond_1
    const/4 v0, 0x0

    aget v1, p4, v0

    sub-int/2addr p2, v1

    aget v1, p4, p1

    sub-int/2addr p3, v1

    const/4 v1, 0x0

    iget-object v2, p0, Lp3/n;->o:[I

    invoke-virtual {p0, p2, p3, v2, v1}, Lp3/n;->dispatchNestedPreScroll(II[I[I)Z

    move-result p0

    if-eqz p0, :cond_2

    aget p0, p4, v0

    aget p2, v2, v0

    add-int/2addr p0, p2

    aput p0, p4, v0

    aget p0, p4, p1

    aget p2, v2, p1

    add-int/2addr p0, p2

    aput p0, p4, p1

    :cond_2
    return-void
.end method

.method public final onNestedScroll(Landroid/view/View;IIII)V
    .locals 8

    const/4 v6, 0x0

    iget-object v7, p0, Lp3/n;->q:[I

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v7}, Lp3/n;->c(Landroid/view/View;IIIII[I)V

    return-void
.end method

.method public final onNestedScrollAccepted(Landroid/view/View;Landroid/view/View;I)V
    .locals 0

    iget-object p1, p0, Lp3/n;->m:Ly0/w;

    iput p3, p1, Ly0/w;->a:I

    and-int/lit8 p1, p3, 0x2

    invoke-virtual {p0, p1}, Lp3/n;->startNestedScroll(I)Z

    const/4 p1, 0x0

    iput p1, p0, Lp3/n;->l:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lp3/n;->r:Z

    invoke-virtual {p0}, Lp3/n;->a()Z

    move-result p2

    if-nez p2, :cond_0

    iput-boolean p1, p0, Lp3/n;->A:Z

    :cond_0
    return-void
.end method

.method public final onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    check-cast p1, Lp3/m;

    invoke-virtual {p1}, Landroid/view/AbsSavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    iget-boolean p1, p1, Lp3/m;->e:Z

    invoke-virtual {p0, p1}, Lp3/n;->setRefreshing(Z)V

    return-void
.end method

.method public final onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    new-instance v1, Lp3/m;

    iget-boolean p0, p0, Lp3/n;->i:Z

    invoke-direct {v1, v0, p0}, Lp3/m;-><init>(Landroid/os/Parcelable;Z)V

    return-object v1
.end method

.method public final onStartNestedScroll(Landroid/view/View;Landroid/view/View;I)Z
    .locals 0

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-boolean p0, p0, Lp3/n;->i:Z

    if-nez p0, :cond_0

    and-int/lit8 p0, p3, 0x2

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final onStopNestedScroll(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lp3/n;->m:Ly0/w;

    const/4 v0, 0x0

    iput v0, p1, Ly0/w;->a:I

    iput-boolean v0, p0, Lp3/n;->r:Z

    iput-boolean v0, p0, Lp3/n;->A:Z

    iget p1, p0, Lp3/n;->l:F

    const/4 v1, 0x0

    cmpl-float v2, p1, v1

    if-lez v2, :cond_1

    iget v2, p0, Lp3/n;->k:F

    cmpl-float p1, p1, v2

    if-lez p1, :cond_0

    const/4 p1, 0x1

    invoke-virtual {p0, p1, p1}, Lp3/n;->k(ZZ)V

    goto :goto_0

    :cond_0
    iput-boolean v0, p0, Lp3/n;->i:Z

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lp3/n;->m(Lp3/g;)V

    invoke-virtual {p0}, Lp3/n;->j()V

    :goto_0
    iput v1, p0, Lp3/n;->l:F

    :cond_1
    invoke-virtual {p0}, Lp3/n;->stopNestedScroll()V

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    invoke-virtual {p0}, Lp3/n;->a()Z

    move-result v1

    if-nez v1, :cond_10

    iget-boolean v1, p0, Lp3/n;->i:Z

    if-nez v1, :cond_10

    iget-boolean v1, p0, Lp3/n;->r:Z

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v1, 0x1

    if-eqz v0, :cond_e

    const/high16 v3, 0x3f000000    # 0.5f

    const-string v4, "n"

    if-eq v0, v1, :cond_a

    const/4 v5, 0x2

    if-eq v0, v5, :cond_6

    const/4 v3, 0x3

    if-eq v0, v3, :cond_5

    const/4 v3, 0x5

    if-eq v0, v3, :cond_3

    const/4 v3, 0x6

    if-eq v0, v3, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    iget v4, p0, Lp3/n;->y:I

    if-ne v3, v4, :cond_f

    if-nez v0, :cond_2

    move v2, v1

    :cond_2
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lp3/n;->y:I

    goto/16 :goto_1

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    if-gez v0, :cond_4

    const-string p0, "Got ACTION_POINTER_DOWN event but have an invalid action index."

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_4
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lp3/n;->y:I

    goto/16 :goto_1

    :cond_5
    const-string p1, "onTouchEvent() ACTION_CANCEL XXXXXXX"

    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iput-boolean v2, p0, Lp3/n;->A:Z

    return v2

    :cond_6
    iget v0, p0, Lp3/n;->y:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-gez v0, :cond_7

    const-string p0, "Got ACTION_MOVE event but have an invalid active pointer id."

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_7
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iget-boolean v0, p0, Lp3/n;->A:Z

    if-eqz v0, :cond_9

    invoke-virtual {p0, p1}, Lp3/n;->l(F)V

    iget-boolean v0, p0, Lp3/n;->x:Z

    if-eqz v0, :cond_f

    iget v0, p0, Lp3/n;->v:F

    sub-float/2addr p1, v0

    mul-float/2addr p1, v3

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    invoke-virtual {p0, p1}, Lp3/n;->i(F)V

    goto :goto_1

    :cond_8
    iget-object p1, p0, Lp3/n;->I:Lp3/f;

    invoke-virtual {p1, v2}, Lp3/f;->setAlpha(I)V

    iget-object p0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return v2

    :cond_9
    iput-boolean v2, p0, Lp3/n;->x:Z

    return v2

    :cond_a
    iget v0, p0, Lp3/n;->y:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    const-string v5, "onTouchEvent() ACTION_UP!"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iput-boolean v2, p0, Lp3/n;->A:Z

    if-gez v0, :cond_b

    const-string p0, "Got ACTION_UP event but don\'t have an active pointer id."

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_b
    iget-boolean v4, p0, Lp3/n;->x:Z

    if-eqz v4, :cond_d

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iget v0, p0, Lp3/n;->v:F

    sub-float/2addr p1, v0

    mul-float/2addr p1, v3

    iput-boolean v2, p0, Lp3/n;->x:Z

    iget v0, p0, Lp3/n;->k:F

    cmpl-float p1, p1, v0

    if-lez p1, :cond_c

    invoke-virtual {p0, v1, v1}, Lp3/n;->k(ZZ)V

    goto :goto_0

    :cond_c
    iput-boolean v2, p0, Lp3/n;->i:Z

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lp3/n;->m(Lp3/g;)V

    invoke-virtual {p0}, Lp3/n;->j()V

    :cond_d
    :goto_0
    const/4 p1, -0x1

    iput p1, p0, Lp3/n;->y:I

    return v2

    :cond_e
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lp3/n;->y:I

    iput-boolean v2, p0, Lp3/n;->x:Z

    :cond_f
    :goto_1
    return v1

    :cond_10
    :goto_2
    return v2
.end method

.method public final requestDisallowInterceptTouchEvent(Z)V
    .locals 2

    iget-object v0, p0, Lp3/n;->e:Landroid/view/View;

    if-eqz v0, :cond_1

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ly0/q0;->p(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lp3/n;->O:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-interface {p0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    :cond_1
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->requestDisallowInterceptTouchEvent(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setAnimationProgress(F)V
    .locals 1

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleX(F)V

    iget-object p0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

.method public varargs setColorScheme([I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lp3/n;->setColorSchemeResources([I)V

    return-void
.end method

.method public varargs setColorSchemeColors([I)V
    .locals 1

    invoke-virtual {p0}, Lp3/n;->h()V

    iget-object p0, p0, Lp3/n;->I:Lp3/f;

    iget-object v0, p0, Lp3/f;->e:Lp3/e;

    iput-object p1, v0, Lp3/e;->f:[I

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public varargs setColorSchemeResources([I)V
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    array-length v1, p1

    new-array v1, v1, [I

    const/4 v2, 0x0

    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_0

    aget v3, p1, v2

    sget-object v4, Ln0/g;->a:Ljava/lang/Object;

    invoke-static {v0, v3}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Lp3/n;->setColorSchemeColors([I)V

    return-void
.end method

.method public setDistanceToTriggerSync(I)V
    .locals 0

    int-to-float p1, p1

    iput p1, p0, Lp3/n;->k:F

    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lp3/n;->j()V

    :cond_0
    return-void
.end method

.method public setLegacyRequestDisallowInterceptTouchEventEnabled(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iput-boolean p1, p0, Lp3/n;->O:Z

    return-void
.end method

.method public setNestedScrollingEnabled(Z)V
    .locals 1

    iget-object p0, p0, Lp3/n;->n:Ly0/t;

    iget-boolean v0, p0, Ly0/t;->d:Z

    if-eqz v0, :cond_0

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    iget-object v0, p0, Ly0/t;->c:Landroid/view/View;

    invoke-static {v0}, Ly0/q0;->z(Landroid/view/View;)V

    :cond_0
    iput-boolean p1, p0, Ly0/t;->d:Z

    return-void
.end method

.method public setOnChildScrollUpCallback(Lp3/j;)V
    .locals 0

    return-void
.end method

.method public setOnRefreshListener(Lp3/k;)V
    .locals 0

    iput-object p1, p0, Lp3/n;->h:Lp3/k;

    return-void
.end method

.method public setProgressBackgroundColor(I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Lp3/n;->setProgressBackgroundColorSchemeResource(I)V

    return-void
.end method

.method public setProgressBackgroundColorSchemeColor(I)V
    .locals 0

    iget-object p0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p0, p1}, Lp3/a;->setBackgroundColor(I)V

    return-void
.end method

.method public setProgressBackgroundColorSchemeResource(I)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ln0/g;->a:Ljava/lang/Object;

    invoke-static {v0, p1}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lp3/n;->setProgressBackgroundColorSchemeColor(I)V

    return-void
.end method

.method public setRefreshing(Z)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-boolean v1, p0, Lp3/n;->i:Z

    if-eq v1, p1, :cond_1

    iput-boolean p1, p0, Lp3/n;->i:Z

    iget p1, p0, Lp3/n;->G:I

    iget v1, p0, Lp3/n;->F:I

    add-int/2addr p1, v1

    iget v1, p0, Lp3/n;->u:I

    sub-int/2addr p1, v1

    invoke-virtual {p0, p1}, Lp3/n;->setTargetOffsetTopAndBottom(I)V

    iput-boolean v0, p0, Lp3/n;->M:Z

    iget-object p1, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lp3/n;->I:Lp3/f;

    const/16 v1, 0xff

    invoke-virtual {p1, v1}, Lp3/f;->setAlpha(I)V

    new-instance p1, Lp3/h;

    invoke-direct {p1, p0, v0}, Lp3/h;-><init>(Lp3/n;I)V

    iput-object p1, p0, Lp3/n;->J:Lp3/h;

    iget v0, p0, Lp3/n;->t:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    iget-object p1, p0, Lp3/n;->P:Lp3/g;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    iput-object p1, v0, Lp3/a;->e:Landroid/view/animation/Animation$AnimationListener;

    :cond_0
    iget-object p1, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p1}, Landroid/view/View;->clearAnimation()V

    iget-object p1, p0, Lp3/n;->B:Lp3/a;

    iget-object p0, p0, Lp3/n;->J:Lp3/h;

    invoke-virtual {p1, p0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1, v0}, Lp3/n;->k(ZZ)V

    :goto_0
    return-void
.end method

.method public setSize(I)V
    .locals 4

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    if-nez p1, :cond_1

    const/high16 v1, 0x42600000    # 56.0f

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lp3/n;->N:I

    goto :goto_0

    :cond_1
    const/high16 v1, 0x42200000    # 40.0f

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lp3/n;->N:I

    :goto_0
    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lp3/n;->I:Lp3/f;

    iget-object v1, v0, Lp3/f;->e:Lp3/e;

    const/high16 v2, 0x40100000    # 2.25f

    iget v3, v0, Lp3/f;->i:F

    if-nez p1, :cond_2

    mul-float/2addr v2, v3

    iput v2, v1, Lp3/e;->i:F

    const/high16 p1, 0x41a00000    # 20.0f

    mul-float/2addr v3, p1

    iput v3, v1, Lp3/e;->h:F

    goto :goto_1

    :cond_2
    mul-float/2addr v2, v3

    iput v2, v1, Lp3/e;->i:F

    const/high16 p1, 0x41600000    # 14.0f

    mul-float/2addr v3, p1

    iput v3, v1, Lp3/e;->h:F

    :goto_1
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    iget-object p1, p0, Lp3/n;->B:Lp3/a;

    iget-object p0, p0, Lp3/n;->I:Lp3/f;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setSlingshotDistance(I)V
    .locals 0

    iput p1, p0, Lp3/n;->H:I

    return-void
.end method

.method public setTargetOffsetTopAndBottom(I)V
    .locals 2

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    iget-object v0, p0, Lp3/n;->B:Lp3/a;

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Landroid/view/View;->offsetTopAndBottom(I)V

    iget-object p1, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    iput p1, p0, Lp3/n;->u:I

    return-void
.end method

.method public final startNestedScroll(I)Z
    .locals 1

    const/4 v0, 0x0

    iget-object p0, p0, Lp3/n;->n:Ly0/t;

    invoke-virtual {p0, p1, v0}, Ly0/t;->h(II)Z

    move-result p0

    return p0
.end method

.method public final stopNestedScroll()V
    .locals 1

    const/4 v0, 0x0

    .line 2
    iget-object p0, p0, Lp3/n;->n:Ly0/t;

    invoke-virtual {p0, v0}, Ly0/t;->i(I)V

    return-void
.end method

.method public final stopNestedScroll(I)V
    .locals 0

    .line 1
    return-void
.end method
