.class public Lsb/f;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/honeyspace/common/ui/window/WindowBounds;

.field public final c:I

.field public final d:I

.field public final e:Lmm/j;

.field public final f:Lmm/j;

.field public final g:Lmm/j;

.field public final h:Lmm/j;

.field public final i:I

.field public final j:I

.field public final k:Lmm/j;

.field public final l:Lmm/j;

.field public final m:Lmm/j;

.field public final n:I

.field public final o:I

.field public final p:I

.field public final q:I

.field public final r:I

.field public final s:Lmm/j;

.field public final t:Lmm/j;

.field public final u:Lmm/j;

.field public final v:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsb/f;->a:Landroid/content/Context;

    iput-object p2, p0, Lsb/f;->b:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    iput v0, p0, Lsb/f;->c:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->y:I

    iput p2, p0, Lsb/f;->d:I

    new-instance p2, Lsb/e;

    const/4 v0, 0x1

    invoke-direct {p2, p0, v0}, Lsb/e;-><init>(Lsb/f;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lsb/f;->e:Lmm/j;

    new-instance p2, Lsb/e;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lsb/e;-><init>(Lsb/f;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lsb/f;->f:Lmm/j;

    new-instance p2, Lsb/e;

    const/16 v0, 0xa

    invoke-direct {p2, p0, v0}, Lsb/e;-><init>(Lsb/f;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lsb/f;->g:Lmm/j;

    new-instance p2, Lsb/e;

    const/4 v0, 0x6

    invoke-direct {p2, p0, v0}, Lsb/e;-><init>(Lsb/f;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lsb/f;->h:Lmm/j;

    const p2, 0x7f0901ad

    invoke-virtual {p0}, Lsb/f;->n()I

    move-result v0

    invoke-virtual {p0, p2, v0}, Lsb/f;->m(II)I

    move-result p2

    const/4 v0, 0x2

    div-int/2addr p2, v0

    iput p2, p0, Lsb/f;->i:I

    const p2, 0x7f0901bd

    invoke-virtual {p0}, Lsb/f;->b()I

    move-result v1

    invoke-virtual {p0, p2, v1}, Lsb/f;->m(II)I

    move-result p2

    iput p2, p0, Lsb/f;->j:I

    new-instance p2, Lsb/e;

    invoke-direct {p2, p0, v0}, Lsb/e;-><init>(Lsb/f;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lsb/f;->k:Lmm/j;

    new-instance p2, Lsb/e;

    const/4 v0, 0x3

    invoke-direct {p2, p0, v0}, Lsb/e;-><init>(Lsb/f;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lsb/f;->l:Lmm/j;

    new-instance p2, Lsb/e;

    const/4 v0, 0x4

    invoke-direct {p2, p0, v0}, Lsb/e;-><init>(Lsb/f;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lsb/f;->m:Lmm/j;

    const p2, 0x7f09023b

    invoke-virtual {p0}, Lsb/f;->n()I

    move-result v0

    invoke-virtual {p0, p2, v0}, Lsb/f;->m(II)I

    move-result p2

    invoke-virtual {p0}, Lsb/f;->d()I

    move-result v0

    sub-int/2addr p2, v0

    iput p2, p0, Lsb/f;->n:I

    const p2, 0x7f0901b4

    invoke-virtual {p0}, Lsb/f;->b()I

    move-result v0

    invoke-virtual {p0, p2, v0}, Lsb/f;->m(II)I

    move-result p2

    iput p2, p0, Lsb/f;->o:I

    const p2, 0x7f0901b8

    invoke-virtual {p0}, Lsb/f;->b()I

    move-result v0

    invoke-virtual {p0, p2, v0}, Lsb/f;->m(II)I

    move-result p2

    iput p2, p0, Lsb/f;->p:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f070515

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    int-to-float p2, p2

    sget-object v0, Lcom/honeyspace/ui/common/FontScaleMapper;->INSTANCE:Lcom/honeyspace/ui/common/FontScaleMapper;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/FontScaleMapper;->getScaleValue(Landroid/content/Context;)F

    move-result p1

    mul-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lsb/f;->q:I

    const p1, 0x7f0901b0

    invoke-virtual {p0}, Lsb/f;->b()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lsb/f;->m(II)I

    move-result p1

    iput p1, p0, Lsb/f;->r:I

    new-instance p1, Lsb/e;

    const/16 p2, 0x8

    invoke-direct {p1, p0, p2}, Lsb/e;-><init>(Lsb/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lsb/f;->s:Lmm/j;

    new-instance p1, Lsb/e;

    const/4 p2, 0x7

    invoke-direct {p1, p0, p2}, Lsb/e;-><init>(Lsb/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lsb/f;->t:Lmm/j;

    new-instance p1, Lsb/e;

    const/16 p2, 0x9

    invoke-direct {p1, p0, p2}, Lsb/e;-><init>(Lsb/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lsb/f;->u:Lmm/j;

    new-instance p1, Lsb/e;

    const/4 p2, 0x5

    invoke-direct {p1, p0, p2}, Lsb/e;-><init>(Lsb/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lsb/f;->v:Lmm/j;

    return-void
.end method

.method public static final a(Lsb/f;II)Landroid/graphics/drawable/Drawable;
    .locals 3

    iget-object p0, p0, Lsb/f;->a:Landroid/content/Context;

    invoke-static {p0, p1}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {v0, v2, v2, v1}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, p2, p2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :goto_0
    return-object p1
.end method


# virtual methods
.method public b()I
    .locals 0

    iget p0, p0, Lsb/f;->d:I

    return p0
.end method

.method public c()I
    .locals 0

    iget-object p0, p0, Lsb/f;->f:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public d()I
    .locals 0

    iget p0, p0, Lsb/f;->i:I

    return p0
.end method

.method public e()I
    .locals 0

    iget p0, p0, Lsb/f;->r:I

    return p0
.end method

.method public f()I
    .locals 0

    iget p0, p0, Lsb/f;->o:I

    return p0
.end method

.method public g()I
    .locals 0

    iget p0, p0, Lsb/f;->p:I

    return p0
.end method

.method public h()I
    .locals 0

    iget p0, p0, Lsb/f;->q:I

    return p0
.end method

.method public i()I
    .locals 0

    iget-object p0, p0, Lsb/f;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public j()I
    .locals 0

    iget p0, p0, Lsb/f;->j:I

    return p0
.end method

.method public k()I
    .locals 0

    iget p0, p0, Lsb/f;->n:I

    return p0
.end method

.method public l()I
    .locals 0

    iget-object p0, p0, Lsb/f;->g:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final m(II)I
    .locals 1

    iget-object p0, p0, Lsb/f;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public n()I
    .locals 0

    iget p0, p0, Lsb/f;->c:I

    return p0
.end method
