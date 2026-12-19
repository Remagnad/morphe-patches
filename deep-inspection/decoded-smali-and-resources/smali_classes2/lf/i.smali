.class public final Llf/i;
.super Llf/b;
.source "SourceFile"


# instance fields
.field public final e:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gridStyle"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Llf/b;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iget p1, p3, Landroid/graphics/Point;->y:I

    const/4 p2, 0x0

    const/4 p3, 0x1

    if-gt p3, p1, :cond_0

    const/4 v0, 0x6

    if-ge p1, v0, :cond_0

    goto :goto_0

    :cond_0
    move p3, p2

    :goto_0
    if-eqz p3, :cond_1

    iget p1, p0, Llf/b;->c:I

    const p2, 0x7f0901a8

    invoke-virtual {p0, p2, p1}, Llf/b;->g(II)I

    move-result p2

    :cond_1
    iput p2, p0, Llf/i;->e:I

    return-void
.end method


# virtual methods
.method public final c()I
    .locals 0

    iget p0, p0, Llf/i;->e:I

    return p0
.end method
