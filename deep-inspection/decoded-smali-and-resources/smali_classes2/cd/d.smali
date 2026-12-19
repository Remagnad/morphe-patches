.class public final Lcd/d;
.super Lcd/a;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:I

.field public final j:I

.field public final k:I

.field public final l:I

.field public final m:I

.field public final n:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IIZI)V
    .locals 10

    iput p5, p0, Lcd/d;->e:I

    const/4 v0, 0x1

    const v1, 0x7f0709f8

    const v2, 0x7f0709f9

    const v3, 0x7f0709f1

    const v4, 0x7f0902c6

    const v5, 0x7f0902c7

    const v6, 0x7f0902c8

    const v7, 0x7f0902c2

    const v8, 0x7f0902c3

    const-string v9, "context"

    if-eq p5, v0, :cond_0

    invoke-static {p1, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p4}, Lcd/a;-><init>(Landroid/content/Context;Z)V

    const p1, 0x7f0902c4

    invoke-virtual {p0, p1, p2}, Lcd/a;->b(II)I

    move-result p1

    iput p1, p0, Lcd/d;->f:I

    invoke-virtual {p0, v8, p3}, Lcd/a;->b(II)I

    move-result p4

    iput p4, p0, Lcd/d;->g:I

    invoke-virtual {p0, v7, p3}, Lcd/a;->b(II)I

    move-result p4

    iput p4, p0, Lcd/d;->h:I

    mul-int/lit8 p1, p1, 0x2

    sub-int/2addr p2, p1

    iput p2, p0, Lcd/d;->i:I

    invoke-virtual {p0, v6, p3}, Lcd/a;->b(II)I

    move-result p1

    iput p1, p0, Lcd/d;->j:I

    invoke-virtual {p0, v5, p3}, Lcd/a;->b(II)I

    invoke-virtual {p0, v4, p3}, Lcd/a;->b(II)I

    move-result p1

    iput p1, p0, Lcd/d;->k:I

    invoke-virtual {p0, v3}, Lcd/a;->a(I)I

    move-result p1

    iput p1, p0, Lcd/d;->l:I

    invoke-virtual {p0, v2}, Lcd/a;->a(I)I

    move-result p1

    iput p1, p0, Lcd/d;->m:I

    invoke-virtual {p0, v1}, Lcd/a;->a(I)I

    move-result p1

    iput p1, p0, Lcd/d;->n:I

    return-void

    :cond_0
    invoke-static {p1, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p4}, Lcd/a;-><init>(Landroid/content/Context;Z)V

    const p1, 0x7f0902c5

    invoke-virtual {p0, p1, p2}, Lcd/a;->b(II)I

    move-result p1

    iput p1, p0, Lcd/d;->f:I

    invoke-virtual {p0, v8, p3}, Lcd/a;->b(II)I

    move-result p4

    iput p4, p0, Lcd/d;->g:I

    invoke-virtual {p0, v7, p3}, Lcd/a;->b(II)I

    move-result p4

    iput p4, p0, Lcd/d;->h:I

    mul-int/lit8 p1, p1, 0x2

    sub-int/2addr p2, p1

    iput p2, p0, Lcd/d;->i:I

    invoke-virtual {p0, v6, p3}, Lcd/a;->b(II)I

    move-result p1

    iput p1, p0, Lcd/d;->j:I

    invoke-virtual {p0, v5, p3}, Lcd/a;->b(II)I

    invoke-virtual {p0, v4, p3}, Lcd/a;->b(II)I

    move-result p1

    iput p1, p0, Lcd/d;->k:I

    invoke-virtual {p0, v3}, Lcd/a;->a(I)I

    move-result p1

    iput p1, p0, Lcd/d;->l:I

    invoke-virtual {p0, v2}, Lcd/a;->a(I)I

    move-result p1

    iput p1, p0, Lcd/d;->m:I

    invoke-virtual {p0, v1}, Lcd/a;->a(I)I

    move-result p1

    iput p1, p0, Lcd/d;->n:I

    return-void
.end method
