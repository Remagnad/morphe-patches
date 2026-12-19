.class public abstract Lp7/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public e:I

.field public h:Ljava/lang/String;

.field public final i:Ljava/lang/CharSequence;

.field public final j:Lg/b;

.field public final k:Z

.field public l:I

.field public m:I


# direct methods
.method public constructor <init>(Lp7/j;Ljava/lang/CharSequence;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Lp7/i;->e:I

    const/4 v0, 0x0

    iput v0, p0, Lp7/i;->l:I

    iget-object v1, p1, Lp7/j;->a:Lg/b;

    iput-object v1, p0, Lp7/i;->j:Lg/b;

    iput-boolean v0, p0, Lp7/i;->k:Z

    iget p1, p1, Lp7/j;->c:I

    iput p1, p0, Lp7/i;->m:I

    iput-object p2, p0, Lp7/i;->i:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 10

    iget v0, p0, Lp7/i;->e:I

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v2

    :goto_0
    if-eqz v4, :cond_c

    invoke-static {v0}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v0

    if-eqz v0, :cond_b

    const/4 v4, 0x2

    if-eq v0, v4, :cond_a

    iput v1, p0, Lp7/i;->e:I

    iget v0, p0, Lp7/i;->l:I

    :cond_1
    :goto_1
    iget v1, p0, Lp7/i;->l:I

    const/4 v4, -0x1

    const/4 v5, 0x3

    if-eq v1, v4, :cond_9

    move-object v6, p0

    check-cast v6, Lp7/g;

    iget-object v7, v6, Lp7/g;->n:Lw6/f;

    iget-object v7, v7, Lw6/f;->h:Ljava/lang/Object;

    check-cast v7, Lg/b;

    iget-object v6, v6, Lp7/i;->i:Ljava/lang/CharSequence;

    invoke-virtual {v7, v1, v6}, Lg/b;->l(ILjava/lang/CharSequence;)I

    move-result v1

    iget-object v6, p0, Lp7/i;->i:Ljava/lang/CharSequence;

    if-ne v1, v4, :cond_2

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v1

    iput v4, p0, Lp7/i;->l:I

    goto :goto_2

    :cond_2
    add-int/lit8 v7, v1, 0x1

    iput v7, p0, Lp7/i;->l:I

    :goto_2
    iget v7, p0, Lp7/i;->l:I

    if-ne v7, v0, :cond_3

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lp7/i;->l:I

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-le v7, v1, :cond_1

    iput v4, p0, Lp7/i;->l:I

    goto :goto_1

    :cond_3
    :goto_3
    iget-object v7, p0, Lp7/i;->j:Lg/b;

    if-ge v0, v1, :cond_4

    invoke-interface {v6, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    invoke-virtual {v7, v8}, Lg/b;->n(C)Z

    move-result v8

    if-eqz v8, :cond_4

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    :goto_4
    if-le v1, v0, :cond_5

    add-int/lit8 v8, v1, -0x1

    invoke-interface {v6, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    invoke-virtual {v7, v9}, Lg/b;->n(C)Z

    move-result v9

    if-eqz v9, :cond_5

    move v1, v8

    goto :goto_4

    :cond_5
    iget-boolean v8, p0, Lp7/i;->k:Z

    if-eqz v8, :cond_6

    if-ne v0, v1, :cond_6

    iget v0, p0, Lp7/i;->l:I

    goto :goto_1

    :cond_6
    iget v8, p0, Lp7/i;->m:I

    if-ne v8, v3, :cond_7

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v1

    iput v4, p0, Lp7/i;->l:I

    :goto_5
    if-le v1, v0, :cond_8

    add-int/lit8 v4, v1, -0x1

    invoke-interface {v6, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    invoke-virtual {v7, v8}, Lg/b;->n(C)Z

    move-result v8

    if-eqz v8, :cond_8

    move v1, v4

    goto :goto_5

    :cond_7
    sub-int/2addr v8, v3

    iput v8, p0, Lp7/i;->m:I

    :cond_8
    invoke-interface {v6, v0, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_9
    iput v5, p0, Lp7/i;->e:I

    const/4 v0, 0x0

    :goto_6
    iput-object v0, p0, Lp7/i;->h:Ljava/lang/String;

    iget v0, p0, Lp7/i;->e:I

    if-eq v0, v5, :cond_a

    iput v3, p0, Lp7/i;->e:I

    move v2, v3

    :cond_a
    return v2

    :cond_b
    return v3

    :cond_c
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public final b()Ljava/lang/Object;
    .locals 2

    invoke-virtual {p0}, Lp7/i;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    iput v0, p0, Lp7/i;->e:I

    iget-object v0, p0, Lp7/i;->h:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p0, Lp7/i;->h:Ljava/lang/String;

    return-object v0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final c()V
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final bridge synthetic hasNext()Z
    .locals 0

    invoke-virtual {p0}, Lp7/i;->a()Z

    move-result p0

    return p0
.end method

.method public final bridge synthetic next()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lp7/i;->b()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final bridge synthetic remove()V
    .locals 0

    invoke-virtual {p0}, Lp7/i;->c()V

    const/4 p0, 0x0

    throw p0
.end method
