.class public final Lr1/d;
.super Landroid/widget/RelativeLayout$LayoutParams;
.source "SourceFile"

# interfaces
.implements Lr1/b;


# instance fields
.field public e:Lr1/a;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, -0x1

    .line 38
    invoke-direct {p0, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 2
    sget-object v0, Lq1/a;->a:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/16 p2, 0x9

    const/4 v0, 0x1

    const/high16 v1, -0x40800000    # -1.0f

    .line 3
    invoke-virtual {p1, p2, v0, v0, v1}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result p2

    cmpl-float v2, p2, v1

    if-eqz v2, :cond_0

    .line 4
    new-instance v2, Lr1/a;

    invoke-direct {v2}, Lr1/a;-><init>()V

    .line 5
    iput p2, v2, Lr1/a;->a:F

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 6
    :goto_0
    invoke-virtual {p1, v0, v0, v0, v1}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result p2

    cmpl-float v3, p2, v1

    if-eqz v3, :cond_2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 7
    :cond_1
    new-instance v2, Lr1/a;

    invoke-direct {v2}, Lr1/a;-><init>()V

    .line 8
    :goto_1
    iput p2, v2, Lr1/a;->b:F

    :cond_2
    const/4 p2, 0x5

    .line 9
    invoke-virtual {p1, p2, v0, v0, v1}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result p2

    cmpl-float v3, p2, v1

    if-eqz v3, :cond_4

    if-eqz v2, :cond_3

    goto :goto_2

    .line 10
    :cond_3
    new-instance v2, Lr1/a;

    invoke-direct {v2}, Lr1/a;-><init>()V

    .line 11
    :goto_2
    iput p2, v2, Lr1/a;->c:F

    .line 12
    iput p2, v2, Lr1/a;->d:F

    .line 13
    iput p2, v2, Lr1/a;->e:F

    .line 14
    iput p2, v2, Lr1/a;->f:F

    :cond_4
    const/4 p2, 0x4

    .line 15
    invoke-virtual {p1, p2, v0, v0, v1}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result p2

    cmpl-float v3, p2, v1

    if-eqz v3, :cond_6

    if-eqz v2, :cond_5

    goto :goto_3

    .line 16
    :cond_5
    new-instance v2, Lr1/a;

    invoke-direct {v2}, Lr1/a;-><init>()V

    .line 17
    :goto_3
    iput p2, v2, Lr1/a;->c:F

    :cond_6
    const/16 p2, 0x8

    .line 18
    invoke-virtual {p1, p2, v0, v0, v1}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result p2

    cmpl-float v3, p2, v1

    if-eqz v3, :cond_8

    if-eqz v2, :cond_7

    goto :goto_4

    .line 19
    :cond_7
    new-instance v2, Lr1/a;

    invoke-direct {v2}, Lr1/a;-><init>()V

    .line 20
    :goto_4
    iput p2, v2, Lr1/a;->d:F

    :cond_8
    const/4 p2, 0x6

    .line 21
    invoke-virtual {p1, p2, v0, v0, v1}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result p2

    cmpl-float v3, p2, v1

    if-eqz v3, :cond_a

    if-eqz v2, :cond_9

    goto :goto_5

    .line 22
    :cond_9
    new-instance v2, Lr1/a;

    invoke-direct {v2}, Lr1/a;-><init>()V

    .line 23
    :goto_5
    iput p2, v2, Lr1/a;->e:F

    :cond_a
    const/4 p2, 0x2

    .line 24
    invoke-virtual {p1, p2, v0, v0, v1}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result p2

    cmpl-float v3, p2, v1

    if-eqz v3, :cond_c

    if-eqz v2, :cond_b

    goto :goto_6

    .line 25
    :cond_b
    new-instance v2, Lr1/a;

    invoke-direct {v2}, Lr1/a;-><init>()V

    .line 26
    :goto_6
    iput p2, v2, Lr1/a;->f:F

    :cond_c
    const/4 p2, 0x7

    .line 27
    invoke-virtual {p1, p2, v0, v0, v1}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result p2

    cmpl-float v3, p2, v1

    if-eqz v3, :cond_e

    if-eqz v2, :cond_d

    goto :goto_7

    .line 28
    :cond_d
    new-instance v2, Lr1/a;

    invoke-direct {v2}, Lr1/a;-><init>()V

    .line 29
    :goto_7
    iput p2, v2, Lr1/a;->g:F

    :cond_e
    const/4 p2, 0x3

    .line 30
    invoke-virtual {p1, p2, v0, v0, v1}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result p2

    cmpl-float v3, p2, v1

    if-eqz v3, :cond_10

    if-eqz v2, :cond_f

    goto :goto_8

    .line 31
    :cond_f
    new-instance v2, Lr1/a;

    invoke-direct {v2}, Lr1/a;-><init>()V

    .line 32
    :goto_8
    iput p2, v2, Lr1/a;->h:F

    :cond_10
    const/4 p2, 0x0

    .line 33
    invoke-virtual {p1, p2, v0, v0, v1}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result p2

    cmpl-float v0, p2, v1

    if-eqz v0, :cond_12

    if-eqz v2, :cond_11

    goto :goto_9

    .line 34
    :cond_11
    new-instance v0, Lr1/a;

    invoke-direct {v0}, Lr1/a;-><init>()V

    move-object v2, v0

    .line 35
    :goto_9
    iput p2, v2, Lr1/a;->i:F

    .line 36
    :cond_12
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 37
    iput-object v2, p0, Lr1/d;->e:Lr1/a;

    return-void
.end method


# virtual methods
.method public final setBaseAttributes(Landroid/content/res/TypedArray;II)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getLayoutDimension(II)I

    move-result p2

    iput p2, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p1, p3, v0}, Landroid/content/res/TypedArray;->getLayoutDimension(II)I

    move-result p1

    iput p1, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-void
.end method
