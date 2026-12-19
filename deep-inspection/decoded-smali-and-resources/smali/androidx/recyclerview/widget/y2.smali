.class public abstract Landroidx/recyclerview/widget/y2;
.super Landroidx/recyclerview/widget/t1;
.source "SourceFile"


# instance fields
.field public final j:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/recyclerview/widget/t1;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/recyclerview/widget/y2;->j:Z

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/t2;Landroidx/recyclerview/widget/t2;Landroidx/recyclerview/widget/s1;Landroidx/recyclerview/widget/s1;)Z
    .locals 7

    iget v3, p3, Landroidx/recyclerview/widget/s1;->a:I

    iget v4, p3, Landroidx/recyclerview/widget/s1;->b:I

    invoke-virtual {p2}, Landroidx/recyclerview/widget/t2;->shouldIgnore()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p4, p3, Landroidx/recyclerview/widget/s1;->a:I

    iget p3, p3, Landroidx/recyclerview/widget/s1;->b:I

    move v6, p3

    move v5, p4

    goto :goto_0

    :cond_0
    iget p3, p4, Landroidx/recyclerview/widget/s1;->a:I

    iget p4, p4, Landroidx/recyclerview/widget/s1;->b:I

    move v5, p3

    move v6, p4

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v6}, Landroidx/recyclerview/widget/y2;->m(Landroidx/recyclerview/widget/t2;Landroidx/recyclerview/widget/t2;IIII)Z

    move-result p0

    return p0
.end method

.method public abstract l(Landroidx/recyclerview/widget/t2;)Z
.end method

.method public abstract m(Landroidx/recyclerview/widget/t2;Landroidx/recyclerview/widget/t2;IIII)Z
.end method

.method public abstract n(Landroidx/recyclerview/widget/t2;IIII)Z
.end method

.method public abstract o(Landroidx/recyclerview/widget/t2;)Z
.end method

.method public p(Landroidx/recyclerview/widget/t2;)Z
    .locals 0

    iget-boolean p0, p0, Landroidx/recyclerview/widget/y2;->j:Z

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t2;->isInvalid()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
