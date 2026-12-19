.class public final Lof/u0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public e:I

.field public final synthetic h:Lof/v0;


# direct methods
.method public constructor <init>(Lof/v0;)V
    .locals 0

    iput-object p1, p0, Lof/u0;->h:Lof/v0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    check-cast p1, Llf/i0;

    check-cast p2, Llf/i0;

    iget-object v0, p0, Lof/u0;->h:Lof/v0;

    iget-object v1, v0, Lof/v0;->d:Lof/w0;

    iget-object v1, v1, Lof/w0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/CellAndSpan;

    iget-object v0, v0, Lof/v0;->d:Lof/w0;

    iget-object v0, v0, Lof/w0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/CellAndSpan;

    iget p0, p0, Lof/u0;->e:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8

    if-eq p0, v0, :cond_0

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result p0

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result p0

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result p1

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result p0

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result p1

    :goto_0
    sub-int/2addr p0, p1

    goto :goto_2

    :cond_2
    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result p0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result p2

    add-int/2addr p2, p0

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result p1

    goto :goto_1

    :cond_3
    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result p0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result p2

    add-int/2addr p2, p0

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result p1

    :goto_1
    add-int/2addr p1, p0

    sub-int p0, p2, p1

    :goto_2
    return p0
.end method
