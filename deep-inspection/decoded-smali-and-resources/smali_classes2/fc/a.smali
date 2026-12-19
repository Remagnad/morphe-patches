.class public final Lfc/a;
.super Lfc/l;
.source "SourceFile"


# instance fields
.field public final i:I

.field public final j:I

.field public final k:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final l:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final m:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final n:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final o:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;I)V
    .locals 5

    const/4 v0, 0x1

    const v1, 0x7f09031a

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "windowBounds"

    const-string v4, "context"

    if-eq p3, v0, :cond_2

    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lfc/l;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->x:I

    iput p1, p0, Lfc/a;->i:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, p0, Lfc/a;->j:I

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lfc/a;->k:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p0}, Lfc/a;->g()I

    move-result p1

    const p3, 0x7f0900ff

    invoke-virtual {p0, p3, p1}, Lfc/l;->f(II)I

    move-result p1

    iget v0, p0, Lfc/l;->d:I

    iget v2, p0, Lfc/l;->c:I

    iget-boolean v3, p0, Lfc/l;->b:Z

    if-eqz v3, :cond_0

    neg-int v4, v0

    goto :goto_0

    :cond_0
    move v4, v2

    :goto_0
    add-int/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lfc/a;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p0}, Lfc/a;->g()I

    move-result p1

    invoke-virtual {p0, p3, p1}, Lfc/l;->f(II)I

    move-result p1

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    neg-int v0, v2

    :goto_1
    add-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lfc/a;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lfc/a;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p0}, Lfc/a;->a()I

    move-result p1

    invoke-virtual {p0, v1, p1}, Lfc/l;->f(II)I

    move-result p1

    iput p1, p0, Lfc/a;->o:I

    return-void

    :cond_2
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lfc/l;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->x:I

    iput p1, p0, Lfc/a;->i:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, p0, Lfc/a;->j:I

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lfc/a;->k:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p0}, Lfc/a;->g()I

    move-result p1

    const p3, 0x7f0900fe

    invoke-virtual {p0, p3, p1}, Lfc/l;->f(II)I

    move-result p1

    iget v0, p0, Lfc/l;->d:I

    iget v2, p0, Lfc/l;->c:I

    iget-boolean v3, p0, Lfc/l;->b:Z

    if-eqz v3, :cond_3

    neg-int v4, v0

    goto :goto_2

    :cond_3
    move v4, v2

    :goto_2
    add-int/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lfc/a;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p0}, Lfc/a;->g()I

    move-result p1

    invoke-virtual {p0, p3, p1}, Lfc/l;->f(II)I

    move-result p1

    if-eqz v3, :cond_4

    goto :goto_3

    :cond_4
    neg-int v0, v2

    :goto_3
    add-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lfc/a;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lfc/a;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p0}, Lfc/a;->a()I

    move-result p1

    invoke-virtual {p0, v1, p1}, Lfc/l;->f(II)I

    move-result p1

    iput p1, p0, Lfc/a;->o:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lfc/a;->j:I

    return p0
.end method

.method public final b()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/a;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final c()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/a;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final d()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/a;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final e()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/a;->k:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lfc/a;->i:I

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lfc/a;->o:I

    return p0
.end method
