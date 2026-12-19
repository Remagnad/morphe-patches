.class public final Lq7/t0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public final synthetic e:I

.field public h:Lq7/x0;

.field public i:Lq7/s0;

.field public final synthetic j:Lq7/y0;


# direct methods
.method public constructor <init>(Lq7/y0;I)V
    .locals 6

    iput p2, p0, Lq7/t0;->e:I

    sget-object v0, Lq7/f;->e:Lq7/f;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p2, v1, :cond_6

    iput-object p1, p0, Lq7/t0;->j:Lq7/y0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p2, p1, Lq7/y0;->k:Lr6/c;

    invoke-virtual {p2}, Lr6/c;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq7/x0;

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p1, Lq7/y0;->l:Lq7/k;

    iget-boolean v3, v1, Lq7/k;->h:Z

    iget-object v4, p1, Lq7/y0;->m:Lq7/x0;

    if-eqz v3, :cond_2

    invoke-virtual {p2}, Lr6/c;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lq7/x0;

    iget-object p1, p1, Lq7/e;->i:Ljava/util/Comparator;

    iget-object v3, v1, Lq7/k;->i:Ljava/lang/Object;

    invoke-virtual {p2, p1, v3}, Lq7/x0;->d(Ljava/util/Comparator;Ljava/lang/Object;)Lq7/x0;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    iget-object v5, v1, Lq7/k;->j:Lq7/f;

    if-ne v5, v0, :cond_3

    iget-object v0, p2, Lq7/x0;->a:Ljava/lang/Object;

    invoke-interface {p1, v3, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    if-nez p1, :cond_3

    iget-object p2, p2, Lq7/x0;->i:Lq7/x0;

    goto :goto_0

    :cond_2
    iget-object p2, v4, Lq7/x0;->i:Lq7/x0;

    :cond_3
    :goto_0
    if-eq p2, v4, :cond_5

    iget-object p1, p2, Lq7/x0;->a:Ljava/lang/Object;

    invoke-virtual {v1, p1}, Lq7/k;->a(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    move-object v2, p2

    :cond_5
    :goto_1
    iput-object v2, p0, Lq7/t0;->h:Lq7/x0;

    return-void

    :cond_6
    iput-object p1, p0, Lq7/t0;->j:Lq7/y0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p2, p1, Lq7/y0;->k:Lr6/c;

    invoke-virtual {p2}, Lr6/c;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq7/x0;

    if-nez v1, :cond_7

    goto :goto_3

    :cond_7
    iget-object v1, p1, Lq7/y0;->l:Lq7/k;

    iget-boolean v3, v1, Lq7/k;->k:Z

    iget-object v4, p1, Lq7/y0;->m:Lq7/x0;

    if-eqz v3, :cond_9

    invoke-virtual {p2}, Lr6/c;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lq7/x0;

    iget-object p1, p1, Lq7/e;->i:Ljava/util/Comparator;

    iget-object v3, v1, Lq7/k;->l:Ljava/lang/Object;

    invoke-virtual {p2, p1, v3}, Lq7/x0;->g(Ljava/util/Comparator;Ljava/lang/Object;)Lq7/x0;

    move-result-object p2

    if-nez p2, :cond_8

    goto :goto_3

    :cond_8
    iget-object v5, v1, Lq7/k;->m:Lq7/f;

    if-ne v5, v0, :cond_a

    iget-object v0, p2, Lq7/x0;->a:Ljava/lang/Object;

    invoke-interface {p1, v3, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    if-nez p1, :cond_a

    iget-object p2, p2, Lq7/x0;->h:Lq7/x0;

    goto :goto_2

    :cond_9
    iget-object p2, v4, Lq7/x0;->h:Lq7/x0;

    :cond_a
    :goto_2
    if-eq p2, v4, :cond_b

    iget-object p1, p2, Lq7/x0;->a:Ljava/lang/Object;

    invoke-virtual {v1, p1}, Lq7/k;->a(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    :cond_b
    :goto_3
    move-object p2, v2

    :cond_c
    iput-object p2, p0, Lq7/t0;->h:Lq7/x0;

    iput-object v2, p0, Lq7/t0;->i:Lq7/s0;

    return-void
.end method


# virtual methods
.method public final a()Lq7/s0;
    .locals 4

    iget v0, p0, Lq7/t0;->e:I

    const/4 v1, 0x0

    iget-object v2, p0, Lq7/t0;->j:Lq7/y0;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {p0}, Lq7/t0;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lq7/t0;->h:Lq7/x0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lq7/s0;

    invoke-direct {v3, v2, v0}, Lq7/s0;-><init>(Lq7/y0;Lq7/x0;)V

    iput-object v3, p0, Lq7/t0;->i:Lq7/s0;

    iget-object v0, p0, Lq7/t0;->h:Lq7/x0;

    iget-object v0, v0, Lq7/x0;->i:Lq7/x0;

    iget-object v2, v2, Lq7/y0;->m:Lq7/x0;

    if-ne v0, v2, :cond_0

    iput-object v1, p0, Lq7/t0;->h:Lq7/x0;

    goto :goto_0

    :cond_0
    iput-object v0, p0, Lq7/t0;->h:Lq7/x0;

    :goto_0
    return-object v3

    :cond_1
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :goto_1
    invoke-virtual {p0}, Lq7/t0;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lq7/t0;->h:Lq7/x0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lq7/s0;

    invoke-direct {v3, v2, v0}, Lq7/s0;-><init>(Lq7/y0;Lq7/x0;)V

    iput-object v3, p0, Lq7/t0;->i:Lq7/s0;

    iget-object v0, p0, Lq7/t0;->h:Lq7/x0;

    iget-object v0, v0, Lq7/x0;->h:Lq7/x0;

    iget-object v2, v2, Lq7/y0;->m:Lq7/x0;

    if-ne v0, v2, :cond_2

    iput-object v1, p0, Lq7/t0;->h:Lq7/x0;

    goto :goto_2

    :cond_2
    iput-object v0, p0, Lq7/t0;->h:Lq7/x0;

    :goto_2
    return-object v3

    :cond_3
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final hasNext()Z
    .locals 5

    iget v0, p0, Lq7/t0;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, Lq7/t0;->j:Lq7/y0;

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object v0, p0, Lq7/t0;->h:Lq7/x0;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v3, v3, Lq7/y0;->l:Lq7/k;

    iget-object v0, v0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-virtual {v3, v0}, Lq7/k;->c(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-object v1, p0, Lq7/t0;->h:Lq7/x0;

    :goto_0
    move v2, v4

    :cond_1
    return v2

    :goto_1
    iget-object v0, p0, Lq7/t0;->h:Lq7/x0;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    iget-object v3, v3, Lq7/y0;->l:Lq7/k;

    iget-object v0, v0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-virtual {v3, v0}, Lq7/k;->d(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iput-object v1, p0, Lq7/t0;->h:Lq7/x0;

    :goto_2
    move v2, v4

    :cond_3
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic next()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lq7/t0;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lq7/t0;->a()Lq7/s0;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-virtual {p0}, Lq7/t0;->a()Lq7/s0;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 6

    const-string v0, "no calls to next() since the last call to remove()"

    iget v1, p0, Lq7/t0;->e:I

    const/4 v2, 0x0

    iget-object v3, p0, Lq7/t0;->j:Lq7/y0;

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object v1, p0, Lq7/t0;->i:Lq7/s0;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v4, v5

    :goto_0
    if-eqz v4, :cond_1

    iget-object v0, v1, Lq7/s0;->e:Lq7/x0;

    iget-object v0, v0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-virtual {v3, v0}, Lq7/y0;->w(Ljava/lang/Object;)V

    iput-object v2, p0, Lq7/t0;->i:Lq7/s0;

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_1
    iget-object v1, p0, Lq7/t0;->i:Lq7/s0;

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    move v4, v5

    :goto_2
    if-eqz v4, :cond_3

    iget-object v0, v1, Lq7/s0;->e:Lq7/x0;

    iget-object v0, v0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-virtual {v3, v0}, Lq7/y0;->w(Ljava/lang/Object;)V

    iput-object v2, p0, Lq7/t0;->i:Lq7/s0;

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
