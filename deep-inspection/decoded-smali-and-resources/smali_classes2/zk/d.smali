.class public final Lzk/d;
.super Lw0/h;
.source "SourceFile"


# instance fields
.field public final synthetic i:Lzk/g;


# direct methods
.method public constructor <init>(Lzk/g;)V
    .locals 0

    iput-object p1, p0, Lzk/d;->i:Lzk/g;

    invoke-direct {p0, p1}, Lw0/h;-><init>(Lzk/g;)V

    return-void
.end method


# virtual methods
.method public final h(Landroid/view/MotionEvent;)I
    .locals 4

    iget-object p0, p0, Lzk/d;->i:Lzk/g;

    iget v0, p0, Lzk/g;->b:I

    if-eqz v0, :cond_0

    return v0

    :cond_0
    iget-object v0, p0, Lzk/g;->g:Lzk/c;

    iget v1, v0, Lzk/c;->k:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {v0, p1}, Lzk/b;->f(Landroid/view/MotionEvent;)F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lzk/b;->a(FF)Z

    move-result v0

    goto :goto_1

    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {v0, p1}, Lzk/b;->f(Landroid/view/MotionEvent;)F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lzk/b;->a(FF)Z

    move-result v0

    :goto_1
    if-eqz v0, :cond_5

    iget-object v0, p0, Lzk/g;->g:Lzk/c;

    iget v1, v0, Lzk/b;->f:F

    const/4 v2, 0x1

    int-to-float v3, v2

    mul-float/2addr v1, v3

    iget v0, v0, Lzk/b;->g:F

    cmpg-float v0, v1, v0

    const/4 v1, 0x0

    if-gez v0, :cond_1

    move v0, v2

    goto :goto_2

    :cond_1
    move v0, v1

    :goto_2
    if-nez v0, :cond_4

    iget-object v0, p0, Lzk/g;->d:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v3

    iget v3, v3, Lwk/j;->e:I

    if-ne v3, v2, :cond_2

    move v1, v2

    :cond_2
    if-nez v1, :cond_3

    iget-object v1, p0, Lzk/g;->g:Lzk/c;

    invoke-virtual {v1}, Lzk/c;->h()Z

    move-result v1

    if-nez v1, :cond_3

    const/4 p1, 0x6

    iput p1, p0, Lzk/g;->b:I

    return p1

    :cond_3
    iput v2, p0, Lzk/g;->b:I

    new-instance v1, Lzk/e;

    invoke-direct {v1, p0}, Lzk/e;-><init>(Lzk/g;)V

    iput-object v1, p0, Lzk/g;->c:Lw0/h;

    invoke-virtual {v1, p1}, Lzk/e;->n(Landroid/view/MotionEvent;)V

    invoke-static {v0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object p1

    invoke-virtual {p1, v2}, Lwk/j;->g(Z)V

    goto :goto_3

    :cond_4
    const-string p1, "Edge.CocktailBarGestureDetector"

    const-string v0, "GestureStateActionIdle swipeDetector Revolving Block By Scroll"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_3
    iget p0, p0, Lzk/g;->b:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final i(Landroid/view/MotionEvent;)I
    .locals 8

    iget-object p0, p0, Lzk/d;->i:Lzk/g;

    iget v0, p0, Lzk/g;->b:I

    if-eqz v0, :cond_0

    return v0

    :cond_0
    iget-object v0, p0, Lzk/g;->g:Lzk/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    sget v1, Lzk/g;->l:I

    goto :goto_0

    :cond_1
    sget v1, Lzk/g;->k:I

    :goto_0
    int-to-float v1, v1

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    iget v0, v0, Lzk/b;->f:F

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    const/4 v1, 0x0

    const/4 v3, 0x1

    if-lez v0, :cond_2

    move v0, v3

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    const-string v4, "Edge.CocktailBarGestureDetector"

    if-eqz v0, :cond_8

    iget-object v0, p0, Lzk/g;->g:Lzk/c;

    iget v5, v0, Lzk/b;->e:F

    iget-object v0, v0, Lzk/b;->j:Lzk/g;

    iget-object v0, v0, Lzk/g;->d:Landroid/content/Context;

    sget-object v6, Lhk/y;->a:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " device height : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "  naviHeight : 0"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Edge.ResourceUtils"

    invoke-static {v7, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    int-to-float v0, v0

    cmpl-float v0, v5, v0

    if-lez v0, :cond_3

    move v0, v3

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    if-eqz v0, :cond_4

    const-string p0, "GestureStateActionIdle Moving Block By Navigation Bar"

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0xa

    return p0

    :cond_4
    iget-object p0, p0, Lzk/g;->g:Lzk/c;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    if-ne p1, v2, :cond_5

    goto :goto_3

    :cond_5
    const/4 v2, 0x3

    :goto_3
    iget p1, p0, Lzk/b;->f:F

    int-to-float v0, v2

    mul-float/2addr p1, v0

    iget p0, p0, Lzk/b;->g:F

    cmpg-float p0, p1, p0

    if-gez p0, :cond_6

    move v1, v3

    :cond_6
    if-eqz v1, :cond_7

    const-string p0, "GestureStateActionIdle Moving Block By Scroll"

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x4

    return p0

    :cond_7
    const/4 p0, 0x5

    return p0

    :cond_8
    const-string p0, "GestureStateActionIdle swipeDetector none gesture"

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method
