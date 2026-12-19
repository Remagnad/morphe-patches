.class public Lwa/e;
.super Lwa/c;
.source "SourceFile"


# instance fields
.field public final b:Lmm/j;

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:F

.field public final j:F

.field public final k:I

.field public final l:F

.field public final m:Ljava/util/Map;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lwa/c;-><init>(Landroid/content/Context;)V

    const/16 v0, 0xc

    invoke-static {p1, v0}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lwa/e;->b:Lmm/j;

    const v1, 0x7f0900ed

    invoke-virtual {p0, v1, p3}, Lwa/c;->l(II)I

    move-result v1

    iput v1, p0, Lwa/e;->c:I

    const v1, 0x7f090177

    invoke-virtual {p0, v1, p3}, Lwa/c;->l(II)I

    const p3, 0x7f070193

    invoke-virtual {p0, p3}, Lwa/c;->k(I)I

    move-result p3

    iput p3, p0, Lwa/e;->d:I

    const p3, 0x7f090095

    invoke-virtual {p0, p3, p2}, Lwa/c;->l(II)I

    move-result p3

    iput p3, p0, Lwa/e;->e:I

    const p3, 0x7f070b53

    invoke-virtual {p0, p3}, Lwa/c;->k(I)I

    move-result p3

    iput p3, p0, Lwa/e;->f:I

    const p3, 0x7f090092

    invoke-virtual {p0, p3, p2}, Lwa/c;->l(II)I

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p2, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout(Landroid/content/Context;)Landroid/graphics/Insets;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Insets;->bottom:I

    iput p2, p0, Lwa/e;->g:I

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p2, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout(Landroid/content/Context;)Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->top:I

    iput p1, p0, Lwa/e;->h:I

    const p1, 0x7f070b5d

    invoke-virtual {p0, p1}, Lwa/c;->n(I)F

    move-result p1

    iput p1, p0, Lwa/e;->i:F

    const p1, 0x7f070b5a

    invoke-virtual {p0, p1}, Lwa/c;->n(I)F

    move-result p1

    iput p1, p0, Lwa/e;->j:F

    const/4 p1, -0x1

    iput p1, p0, Lwa/e;->k:I

    const p1, 0x7f070b60

    invoke-virtual {p0, p1}, Lwa/c;->n(I)F

    move-result p1

    iput p1, p0, Lwa/e;->l:F

    const/4 p1, 0x5

    new-array p1, p1, [Lmm/f;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-instance v0, Lwa/a;

    invoke-direct {v0}, Lwa/a;-><init>()V

    new-instance v1, Lmm/f;

    invoke-direct {v1, p3, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, p1, p2

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-instance v0, Lwa/a;

    invoke-direct {v0}, Lwa/a;-><init>()V

    new-instance v1, Lmm/f;

    invoke-direct {v1, p3, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, p1, p2

    const/4 p3, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lwa/a;

    invoke-direct {v1}, Lwa/a;-><init>()V

    new-instance v2, Lmm/f;

    invoke-direct {v2, v0, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v2, p1, p3

    const/4 p3, 0x3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lwa/a;

    invoke-direct {v1}, Lwa/a;-><init>()V

    new-instance v2, Lmm/f;

    invoke-direct {v2, v0, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v2, p1, p3

    const/4 p3, 0x4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lwa/a;

    invoke-direct {v1}, Lwa/a;-><init>()V

    new-instance v2, Lmm/f;

    invoke-direct {v2, v0, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v2, p1, p3

    invoke-static {p1}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lwa/e;->m:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast p0, Lwa/a;

    return-void
.end method


# virtual methods
.method public a()F
    .locals 0

    iget p0, p0, Lwa/e;->j:F

    return p0
.end method

.method public b()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public c()I
    .locals 0

    iget p0, p0, Lwa/e;->d:I

    return p0
.end method

.method public d()F
    .locals 0

    iget p0, p0, Lwa/e;->i:F

    return p0
.end method

.method public e()I
    .locals 0

    iget p0, p0, Lwa/e;->e:I

    return p0
.end method

.method public f()I
    .locals 0

    iget p0, p0, Lwa/e;->c:I

    return p0
.end method

.method public g()I
    .locals 0

    iget p0, p0, Lwa/e;->g:I

    return p0
.end method

.method public h()I
    .locals 0

    iget p0, p0, Lwa/e;->h:I

    return p0
.end method

.method public i()I
    .locals 0

    iget p0, p0, Lwa/e;->k:I

    return p0
.end method

.method public j()Ljava/lang/Float;
    .locals 0

    iget p0, p0, Lwa/e;->l:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public m()I
    .locals 0

    iget p0, p0, Lwa/e;->f:I

    return p0
.end method
