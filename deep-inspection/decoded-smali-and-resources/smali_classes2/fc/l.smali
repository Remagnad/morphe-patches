.class public abstract Lfc/l;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Z

.field public final c:I

.field public final d:I

.field public final e:Lmm/j;

.field public final f:Lmm/j;

.field public final g:Lmm/j;

.field public final h:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfc/l;->a:Landroid/content/Context;

    invoke-static {p1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    iput-boolean p1, p0, Lfc/l;->b:Z

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->left:I

    iput p1, p0, Lfc/l;->c:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->right:I

    iput p1, p0, Lfc/l;->d:I

    new-instance p1, Lfc/j;

    invoke-direct {p1, p2, p0}, Lfc/j;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;Lfc/l;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lfc/l;->e:Lmm/j;

    new-instance p1, Lfc/j;

    invoke-direct {p1, p0, p2}, Lfc/j;-><init>(Lfc/l;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lfc/l;->f:Lmm/j;

    new-instance p1, Lfc/k;

    invoke-direct {p1, p0, v0}, Lfc/k;-><init>(Lfc/l;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lfc/l;->g:Lmm/j;

    new-instance p1, Lfc/k;

    invoke-direct {p1, p0, v1}, Lfc/k;-><init>(Lfc/l;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lfc/l;->h:Lmm/j;

    return-void
.end method


# virtual methods
.method public abstract a()I
.end method

.method public abstract b()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract c()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract d()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract e()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public final f(II)I
    .locals 1

    iget-object p0, p0, Lfc/l;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public abstract g()I
.end method

.method public abstract h()I
.end method

.method public i(I)V
    .locals 0

    return-void
.end method
