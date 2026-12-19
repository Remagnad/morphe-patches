.class public final Lwa/f;
.super Lwa/c;
.source "SourceFile"


# instance fields
.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:F

.field public final i:F

.field public final j:I

.field public final k:F

.field public final l:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IIZ)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lwa/c;-><init>(Landroid/content/Context;)V

    const/16 v0, 0xd

    invoke-static {p1, v0}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->captionBar()I

    move-result v2

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v3

    or-int/2addr v2, v3

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v1

    const-string v2, "context.getSystemService\u2026displayCutout()\n        )"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v2, v2, 0xf

    const/4 v3, 0x2

    if-gt v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const v3, 0x7f0900ee

    invoke-virtual {p0, v3, p3}, Lwa/c;->l(II)I

    move-result v3

    iput v3, p0, Lwa/f;->b:I

    const v3, 0x7f090177

    invoke-virtual {p0, v3, p3}, Lwa/c;->l(II)I

    const p3, 0x7f070193

    invoke-virtual {p0, p3}, Lwa/c;->k(I)I

    move-result p3

    iput p3, p0, Lwa/f;->c:I

    const p3, 0x7f090097

    invoke-virtual {p0, p3, p2}, Lwa/c;->l(II)I

    move-result p3

    iput p3, p0, Lwa/f;->d:I

    const p3, 0x7f070b54

    invoke-virtual {p0, p3}, Lwa/c;->k(I)I

    move-result p3

    iput p3, p0, Lwa/f;->e:I

    const p3, 0x7f090094

    invoke-virtual {p0, p3, p2}, Lwa/c;->l(II)I

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p3, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout(Landroid/content/Context;)Landroid/graphics/Insets;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Insets;->bottom:I

    iput p3, p0, Lwa/f;->f:I

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p3, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout(Landroid/content/Context;)Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->top:I

    iget p3, v1, Landroid/graphics/Insets;->top:I

    add-int/2addr p1, p3

    iput p1, p0, Lwa/f;->g:I

    const p1, 0x7f070b5f

    invoke-virtual {p0, p1}, Lwa/c;->n(I)F

    move-result p1

    iput p1, p0, Lwa/f;->h:F

    const p1, 0x7f070b5c

    invoke-virtual {p0, p1}, Lwa/c;->n(I)F

    move-result p1

    iput p1, p0, Lwa/f;->i:F

    if-eqz p4, :cond_1

    if-nez v2, :cond_1

    const p1, 0x7f0702ca

    invoke-virtual {p0, p1}, Lwa/c;->k(I)I

    move-result p1

    goto :goto_1

    :cond_1
    const p1, 0x7f090241

    invoke-virtual {p0, p1, p2}, Lwa/c;->l(II)I

    move-result p1

    :goto_1
    iput p1, p0, Lwa/f;->j:I

    const p1, 0x7f070b62

    invoke-virtual {p0, p1}, Lwa/c;->n(I)F

    move-result p1

    iput p1, p0, Lwa/f;->k:F

    iget p1, v1, Landroid/graphics/Insets;->top:I

    iput p1, p0, Lwa/f;->l:I

    return-void
.end method


# virtual methods
.method public final a()F
    .locals 0

    iget p0, p0, Lwa/f;->i:F

    return p0
.end method

.method public final b()I
    .locals 0

    iget p0, p0, Lwa/f;->l:I

    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lwa/f;->c:I

    return p0
.end method

.method public final d()F
    .locals 0

    iget p0, p0, Lwa/f;->h:F

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Lwa/f;->d:I

    return p0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Lwa/f;->b:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lwa/f;->f:I

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lwa/f;->g:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Lwa/f;->j:I

    return p0
.end method

.method public final j()Ljava/lang/Float;
    .locals 0

    iget p0, p0, Lwa/f;->k:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public final m()I
    .locals 0

    iget p0, p0, Lwa/f;->e:I

    return p0
.end method
