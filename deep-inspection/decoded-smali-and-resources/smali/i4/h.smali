.class public final Li4/h;
.super Li4/b;
.source "SourceFile"


# instance fields
.field public final C:Lc4/e;

.field public final D:Li4/c;


# direct methods
.method public constructor <init>(La4/x;Li4/f;Li4/c;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Li4/b;-><init>(La4/x;Li4/f;)V

    iput-object p3, p0, Li4/h;->D:Li4/c;

    new-instance p3, Lh4/m;

    const-string v0, "__container"

    iget-object p2, p2, Li4/f;->a:Ljava/util/List;

    const/4 v1, 0x0

    invoke-direct {p3, v0, p2, v1}, Lh4/m;-><init>(Ljava/lang/String;Ljava/util/List;Z)V

    new-instance p2, Lc4/e;

    invoke-direct {p2, p1, p0, p3}, Lc4/e;-><init>(La4/x;Li4/b;Lh4/m;)V

    iput-object p2, p0, Li4/h;->C:Lc4/e;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Lc4/e;->c(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public final f(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Li4/b;->f(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    iget-object p2, p0, Li4/b;->n:Landroid/graphics/Matrix;

    iget-object p0, p0, Li4/h;->C:Lc4/e;

    invoke-virtual {p0, p1, p2, p3}, Lc4/e;->f(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    return-void
.end method

.method public final k(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 0

    iget-object p0, p0, Li4/h;->C:Lc4/e;

    invoke-virtual {p0, p1, p2, p3}, Lc4/e;->h(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    return-void
.end method

.method public final l()Lj4/c;
    .locals 1

    iget-object v0, p0, Li4/b;->p:Li4/f;

    iget-object v0, v0, Li4/f;->w:Lj4/c;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object p0, p0, Li4/h;->D:Li4/c;

    iget-object p0, p0, Li4/b;->p:Li4/f;

    iget-object p0, p0, Li4/f;->w:Lj4/c;

    return-object p0
.end method

.method public final m()Lw8/h;
    .locals 1

    iget-object v0, p0, Li4/b;->p:Li4/f;

    iget-object v0, v0, Li4/f;->x:Lw8/h;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object p0, p0, Li4/h;->D:Li4/c;

    iget-object p0, p0, Li4/b;->p:Li4/f;

    iget-object p0, p0, Li4/f;->x:Lw8/h;

    return-object p0
.end method

.method public final q(Lf4/e;ILjava/util/ArrayList;Lf4/e;)V
    .locals 0

    iget-object p0, p0, Li4/h;->C:Lc4/e;

    invoke-virtual {p0, p1, p2, p3, p4}, Lc4/e;->d(Lf4/e;ILjava/util/ArrayList;Lf4/e;)V

    return-void
.end method
