.class public final Lie/o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Loe/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lf/o;

.field public final synthetic c:Lqe/m;

.field public final synthetic d:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Lf/o;Lqe/m;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lie/o0;->a:I

    .line 1
    iput-object p1, p0, Lie/o0;->b:Lf/o;

    iput-object p2, p0, Lie/o0;->c:Lqe/m;

    iput-object p3, p0, Lie/o0;->d:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lqe/m;Lf/o;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lie/o0;->a:I

    .line 3
    iput-object p1, p0, Lie/o0;->c:Lqe/m;

    iput-object p2, p0, Lie/o0;->b:Lf/o;

    iput-object p3, p0, Lie/o0;->d:Landroidx/recyclerview/widget/RecyclerView;

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Landroid/view/View;)I
    .locals 0

    iget p0, p0, Lie/o0;->a:I

    packed-switch p0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    :goto_0
    sub-int/2addr p0, p1

    return p0

    :goto_1
    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Landroid/view/View;Landroid/view/View;)F
    .locals 0

    iget p0, p0, Lie/o0;->a:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 p0, 0x0

    return p0

    :goto_0
    invoke-virtual {p2}, Landroid/view/View;->getElevation()F

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getElevation()F

    move-result p1

    sub-float/2addr p0, p1

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final d(II)Z
    .locals 1

    iget p0, p0, Lie/o0;->a:I

    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    return v0

    :goto_0
    if-nez p1, :cond_0

    const/4 p0, 0x1

    if-ne p2, p0, :cond_0

    move v0, p0

    :cond_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final e(Landroid/view/View;F)V
    .locals 4

    iget v0, p0, Lie/o0;->a:I

    iget-object v1, p0, Lie/o0;->d:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, p0, Lie/o0;->b:Lf/o;

    iget-object p0, p0, Lie/o0;->c:Lqe/m;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    check-cast p0, Lqe/p;

    iget-object p0, p0, Lqe/p;->m:Landroid/graphics/Point;

    iget p0, p0, Landroid/graphics/Point;->y:I

    int-to-float p0, p0

    int-to-float v0, v0

    div-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x1

    int-to-float v0, v0

    sget-object v3, Lje/b;->g:Landroid/view/animation/AccelerateInterpolator;

    invoke-virtual {v3, p0}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p0

    sub-float/2addr v0, p0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    const p0, 0x7f7fffff    # Float.MAX_VALUE

    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationZ(F)V

    iget-object p0, v2, Lf/o;->h:Ljava/lang/Object;

    check-cast p0, Loe/b;

    check-cast p0, Lqe/k;

    invoke-virtual {p0, v1, p1, p2}, Lqe/k;->e(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;F)V

    return-void

    :goto_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p0}, Lf/o;->e(Landroid/view/View;Lqe/m;)V

    iget-object p0, v2, Lf/o;->h:Ljava/lang/Object;

    check-cast p0, Loe/b;

    check-cast p0, Lqe/k;

    invoke-virtual {p0, v1, p1, p2}, Lqe/k;->e(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;F)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final f()Z
    .locals 0

    iget p0, p0, Lie/o0;->a:I

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x1

    return p0

    :pswitch_0
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
