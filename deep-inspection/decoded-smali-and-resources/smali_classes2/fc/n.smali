.class public final Lfc/n;
.super Lfc/l;
.source "SourceFile"


# instance fields
.field public final i:Z

.field public final j:Z

.field public final k:I

.field public final l:I

.field public final m:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final n:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final o:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final p:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final q:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;IZZ)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lfc/l;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iput-boolean p4, p0, Lfc/n;->i:Z

    iput-boolean p5, p0, Lfc/n;->j:Z

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeIncludeCutout()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, p0, Lfc/n;->k:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeIncludeCutout()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    iput v0, p0, Lfc/n;->l:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->left:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->right:I

    invoke-virtual {p0, p3}, Lfc/n;->j(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lfc/n;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p0, p3}, Lfc/n;->k(I)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lfc/n;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p3, 0x0

    if-nez p5, :cond_0

    if-eqz p4, :cond_0

    move p5, p3

    goto :goto_0

    :cond_0
    const p5, 0x7f0900fd

    invoke-virtual {p0, p5, p1}, Lfc/l;->f(II)I

    move-result p5

    :goto_0
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-static {p5}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p5

    iput-object p5, p0, Lfc/n;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz p4, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p2

    iget p3, p2, Landroid/graphics/Insets;->bottom:I

    :goto_1
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lfc/n;->p:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p2, 0x7f09031d

    invoke-virtual {p0, p2, p1}, Lfc/l;->f(II)I

    move-result p1

    iput p1, p0, Lfc/n;->q:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lfc/n;->k:I

    return p0
.end method

.method public final b()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/n;->p:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final c()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/n;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final d()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/n;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final e()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/n;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lfc/n;->l:I

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lfc/n;->q:I

    return p0
.end method

.method public final i(I)V
    .locals 2

    invoke-virtual {p0, p1}, Lfc/n;->j(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lfc/n;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lfc/n;->k(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lfc/n;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final j(I)I
    .locals 4

    iget-boolean v0, p0, Lfc/n;->j:Z

    const/4 v1, 0x0

    iget-boolean v2, p0, Lfc/n;->i:Z

    if-nez v0, :cond_0

    if-eqz v2, :cond_0

    return v1

    :cond_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const v0, 0x7f090101

    iget v2, p0, Lfc/n;->l:I

    invoke-virtual {p0, v0, v2}, Lfc/l;->f(II)I

    move-result v0

    const v3, 0x7f090239

    invoke-virtual {p0, v3, v2}, Lfc/l;->f(II)I

    move-result p0

    const/4 v2, 0x6

    if-gt p1, v2, :cond_2

    move v1, p0

    goto :goto_0

    :cond_2
    const/16 v3, 0xa

    if-lt p1, v3, :cond_3

    goto :goto_0

    :cond_3
    sub-int/2addr p1, v2

    rsub-int/lit8 p1, p1, 0x4

    mul-int/2addr p1, p0

    div-int/lit8 v1, p1, 0x4

    :goto_0
    add-int/2addr v1, v0

    :goto_1
    return v1
.end method

.method public final k(I)I
    .locals 4

    iget-boolean v0, p0, Lfc/n;->j:Z

    const/4 v1, 0x0

    iget-boolean v2, p0, Lfc/n;->i:Z

    if-nez v0, :cond_0

    if-eqz v2, :cond_0

    return v1

    :cond_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const v0, 0x7f090101

    iget v2, p0, Lfc/n;->l:I

    invoke-virtual {p0, v0, v2}, Lfc/l;->f(II)I

    move-result v0

    const v3, 0x7f090239

    invoke-virtual {p0, v3, v2}, Lfc/l;->f(II)I

    move-result p0

    const/4 v2, 0x6

    if-gt p1, v2, :cond_2

    move v1, p0

    goto :goto_0

    :cond_2
    const/16 v3, 0xa

    if-lt p1, v3, :cond_3

    goto :goto_0

    :cond_3
    sub-int/2addr p1, v2

    rsub-int/lit8 p1, p1, 0x4

    mul-int/2addr p1, p0

    div-int/lit8 v1, p1, 0x4

    :goto_0
    add-int/2addr v1, v0

    :goto_1
    return v1
.end method
