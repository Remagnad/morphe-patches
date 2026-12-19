.class public final Lzk/e;
.super Lw0/h;
.source "SourceFile"


# instance fields
.field public final synthetic i:Lzk/g;


# direct methods
.method public constructor <init>(Lzk/g;)V
    .locals 0

    iput-object p1, p0, Lzk/e;->i:Lzk/g;

    invoke-direct {p0, p1}, Lw0/h;-><init>(Lzk/g;)V

    return-void
.end method


# virtual methods
.method public final h(Landroid/view/MotionEvent;)I
    .locals 2

    iget-object p0, p0, Lzk/e;->i:Lzk/g;

    iget p1, p0, Lzk/g;->b:I

    const/16 v0, 0x9

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    iget-object p1, p0, Lzk/g;->g:Lzk/c;

    iget v0, p1, Lzk/b;->a:F

    iget v1, p1, Lzk/b;->b:F

    sub-float/2addr v0, v1

    iget-object p1, p1, Lzk/b;->j:Lzk/g;

    iget p1, p1, Lzk/g;->a:I

    int-to-float p1, p1

    div-float/2addr v0, p1

    iget-object p0, p0, Lzk/g;->f:Lzk/f;

    invoke-interface {p0, v0}, Lzk/f;->OnProgressRevolving(F)V

    const/4 p0, 0x1

    return p0
.end method

.method public final i(Landroid/view/MotionEvent;)I
    .locals 5

    iget-object p0, p0, Lzk/e;->i:Lzk/g;

    invoke-static {p0}, Lzk/g;->b(Lzk/g;)I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    invoke-static {p0}, Lzk/g;->d(Lzk/g;)Lzk/b;

    move-result-object v0

    invoke-virtual {v0}, Lzk/b;->e()F

    move-result v0

    invoke-static {p0}, Lzk/g;->d(Lzk/g;)Lzk/b;

    move-result-object v1

    invoke-virtual {v1}, Lzk/b;->g()F

    move-result v1

    div-float/2addr v0, v1

    iget-boolean v1, p0, Lzk/g;->i:Z

    const/4 v2, 0x2

    if-eqz v1, :cond_3

    invoke-static {p0, v0}, Lzk/g;->g(Lzk/g;F)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0}, Lzk/g;->c(Lzk/g;)Lzk/f;

    move-result-object p1

    invoke-static {p0}, Lzk/g;->a(Lzk/g;)Z

    move-result v0

    invoke-interface {p1, v0}, Lzk/f;->OnRevolving(Z)V

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lzk/g;->a(Lzk/g;)Z

    move-result p1

    invoke-static {p0, p1, v0}, Lzk/g;->f(Lzk/g;ZF)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {p0}, Lzk/g;->c(Lzk/g;)Lzk/f;

    move-result-object p1

    invoke-interface {p1}, Lzk/f;->OnRevolvingCanceled()V

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lzk/g;->c(Lzk/g;)Lzk/f;

    move-result-object p1

    invoke-static {p0}, Lzk/g;->a(Lzk/g;)Z

    move-result v0

    invoke-interface {p1, v0}, Lzk/f;->OnRevolving(Z)V

    :goto_0
    invoke-static {p0}, Lzk/g;->e(Lzk/g;)V

    return v2

    :cond_3
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v1, v1, v3

    const/4 v3, 0x1

    if-lez v1, :cond_5

    invoke-static {p0}, Lzk/g;->c(Lzk/g;)Lzk/f;

    move-result-object v1

    const/4 v4, 0x0

    cmpg-float v0, v0, v4

    if-gez v0, :cond_4

    goto :goto_1

    :cond_4
    const/4 v3, 0x0

    :goto_1
    invoke-interface {v1, v3}, Lzk/f;->OnRevolving(Z)V

    invoke-static {p0}, Lzk/g;->d(Lzk/g;)Lzk/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lzk/b;->d(Landroid/view/MotionEvent;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Edge.CocktailBarGestureDetector"

    invoke-static {v0, p1}, Lcom/samsung/android/util/SemLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lzk/g;->e(Lzk/g;)V

    return v2

    :cond_5
    invoke-static {p0}, Lzk/g;->c(Lzk/g;)Lzk/f;

    move-result-object p0

    invoke-interface {p0}, Lzk/f;->OnRevolvingCanceled()V

    return v3
.end method

.method public final n(Landroid/view/MotionEvent;)V
    .locals 0

    if-eqz p1, :cond_0

    iget-object p0, p0, Lzk/e;->i:Lzk/g;

    iget-object p0, p0, Lzk/g;->g:Lzk/c;

    invoke-virtual {p0, p1}, Lzk/c;->i(Landroid/view/MotionEvent;)V

    :cond_0
    return-void
.end method
