.class public final Lfc/b;
.super Lfc/l;
.source "SourceFile"


# instance fields
.field public final i:Z

.field public final j:I

.field public final k:I

.field public final l:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final m:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final n:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final o:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final p:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Z)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lfc/l;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iput-boolean p3, p0, Lfc/b;->i:Z

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->x:I

    iput p1, p0, Lfc/b;->j:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    iput v0, p0, Lfc/b;->k:I

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, p0, Lfc/b;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v2, 0x7f090100

    if-eqz p3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v2, p1}, Lfc/l;->f(II)I

    move-result v3

    :goto_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, p0, Lfc/b;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz p3, :cond_1

    move p1, v1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v2, p1}, Lfc/l;->f(II)I

    move-result p1

    :goto_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lfc/b;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz p3, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p1

    iget v1, p1, Landroid/graphics/Insets;->bottom:I

    :goto_2
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lfc/b;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p1, 0x7f09031c

    invoke-virtual {p0, p1, v0}, Lfc/l;->f(II)I

    move-result p1

    iput p1, p0, Lfc/b;->p:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lfc/b;->k:I

    return p0
.end method

.method public final b()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/b;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final c()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/b;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final d()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/b;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final e()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lfc/b;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lfc/b;->j:I

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lfc/b;->p:I

    return p0
.end method

.method public final i(I)V
    .locals 5

    const/4 p1, 0x0

    iget v0, p0, Lfc/b;->j:I

    const v1, 0x7f090100

    iget-boolean v2, p0, Lfc/b;->i:Z

    if-eqz v2, :cond_0

    move v3, p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1, v0}, Lfc/l;->f(II)I

    move-result v3

    :goto_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Lfc/b;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v4, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v1, v0}, Lfc/l;->f(II)I

    move-result p1

    :goto_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lfc/b;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method
