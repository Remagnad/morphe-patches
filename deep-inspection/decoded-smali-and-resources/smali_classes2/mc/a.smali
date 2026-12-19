.class public final Lmc/a;
.super Lmc/b;
.source "SourceFile"


# instance fields
.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I


# direct methods
.method public constructor <init>(ILandroid/content/Context;II)V
    .locals 3

    const/4 v0, 0x2

    const v1, 0x7f0706be

    const-string v2, "context"

    if-eq p4, v0, :cond_0

    .line 1
    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0, p2}, Lmc/b;-><init>(Landroid/content/Context;)V

    const p2, 0x7f0901a0

    .line 3
    invoke-virtual {p0, p2, p1}, Lmc/b;->b(II)I

    move-result p2

    iput p2, p0, Lmc/a;->b:I

    const p2, 0x7f09018e

    .line 4
    invoke-virtual {p0, p2, p3}, Lmc/b;->b(II)I

    move-result p2

    iput p2, p0, Lmc/a;->c:I

    const p2, 0x7f09019d

    .line 5
    invoke-virtual {p0, p2, p3}, Lmc/b;->b(II)I

    move-result p2

    iput p2, p0, Lmc/a;->d:I

    .line 6
    invoke-virtual {p0, v1}, Lmc/b;->a(I)I

    move-result p2

    iput p2, p0, Lmc/a;->f:I

    const p2, 0x7f090199

    .line 7
    invoke-virtual {p0, p2, p3}, Lmc/b;->b(II)I

    move-result p2

    iput p2, p0, Lmc/a;->g:I

    const p2, 0x7f090196

    .line 8
    invoke-virtual {p0, p2, p1}, Lmc/b;->b(II)I

    move-result p1

    iput p1, p0, Lmc/a;->h:I

    return-void

    .line 9
    :cond_0
    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0, p2}, Lmc/b;-><init>(Landroid/content/Context;)V

    const p2, 0x7f09019f

    .line 11
    invoke-virtual {p0, p2, p1}, Lmc/b;->b(II)I

    move-result p2

    iput p2, p0, Lmc/a;->b:I

    const p2, 0x7f09018d

    .line 12
    invoke-virtual {p0, p2, p3}, Lmc/b;->b(II)I

    move-result p2

    iput p2, p0, Lmc/a;->c:I

    const p2, 0x7f09019e

    .line 13
    invoke-virtual {p0, p2, p3}, Lmc/b;->b(II)I

    move-result p2

    iput p2, p0, Lmc/a;->d:I

    .line 14
    invoke-virtual {p0, v1}, Lmc/b;->a(I)I

    move-result p2

    iput p2, p0, Lmc/a;->f:I

    const p2, 0x7f09019b

    .line 15
    invoke-virtual {p0, p2, p3}, Lmc/b;->b(II)I

    move-result p2

    iput p2, p0, Lmc/a;->g:I

    const p2, 0x7f090195

    .line 16
    invoke-virtual {p0, p2, p1}, Lmc/b;->b(II)I

    move-result p1

    iput p1, p0, Lmc/a;->h:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIZI)V
    .locals 5

    const/4 v0, 0x3

    const v1, 0x7f0706bf

    const v2, 0x7f07050f

    const/4 v3, 0x0

    const-string v4, "context"

    if-eq p5, v0, :cond_1

    .line 17
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-direct {p0, p1}, Lmc/b;-><init>(Landroid/content/Context;)V

    const p1, 0x7f0901a1

    .line 19
    invoke-virtual {p0, p1, p2}, Lmc/b;->b(II)I

    move-result p1

    iput p1, p0, Lmc/a;->b:I

    const p1, 0x7f09018f

    .line 20
    invoke-virtual {p0, p1, p3}, Lmc/b;->b(II)I

    move-result p1

    iput p1, p0, Lmc/a;->c:I

    if-eqz p4, :cond_0

    .line 21
    invoke-virtual {p0, v2}, Lmc/b;->a(I)I

    move-result v3

    :cond_0
    iput v3, p0, Lmc/a;->e:I

    .line 22
    invoke-virtual {p0, v1}, Lmc/b;->a(I)I

    move-result p1

    iput p1, p0, Lmc/a;->f:I

    const p1, 0x7f09019a

    .line 23
    invoke-virtual {p0, p1, p3}, Lmc/b;->b(II)I

    move-result p1

    iput p1, p0, Lmc/a;->g:I

    const p1, 0x7f090197

    .line 24
    invoke-virtual {p0, p1, p2}, Lmc/b;->b(II)I

    move-result p1

    iput p1, p0, Lmc/a;->h:I

    return-void

    .line 25
    :cond_1
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0, p1}, Lmc/b;-><init>(Landroid/content/Context;)V

    const p1, 0x7f0901a2

    .line 27
    invoke-virtual {p0, p1, p2}, Lmc/b;->b(II)I

    move-result p1

    iput p1, p0, Lmc/a;->b:I

    const p1, 0x7f090190

    .line 28
    invoke-virtual {p0, p1, p3}, Lmc/b;->b(II)I

    move-result p1

    iput p1, p0, Lmc/a;->c:I

    if-eqz p4, :cond_2

    .line 29
    invoke-virtual {p0, v2}, Lmc/b;->a(I)I

    move-result v3

    :cond_2
    iput v3, p0, Lmc/a;->e:I

    .line 30
    invoke-virtual {p0, v1}, Lmc/b;->a(I)I

    move-result p1

    iput p1, p0, Lmc/a;->f:I

    const p1, 0x7f09019c

    .line 31
    invoke-virtual {p0, p1, p3}, Lmc/b;->b(II)I

    move-result p1

    iput p1, p0, Lmc/a;->g:I

    const p1, 0x7f090198

    .line 32
    invoke-virtual {p0, p1, p2}, Lmc/b;->b(II)I

    move-result p1

    iput p1, p0, Lmc/a;->h:I

    return-void
.end method
