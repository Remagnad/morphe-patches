.class public final Ldn/m;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Z

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ZILjava/util/List;)V
    .locals 0

    iput p2, p0, Ldn/m;->e:I

    iput-object p3, p0, Ldn/m;->i:Ljava/lang/Object;

    iput-boolean p1, p0, Ldn/m;->h:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/CharSequence;)Lmm/f;
    .locals 12

    iget v0, p0, Ldn/m;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, Ldn/m;->i:Ljava/lang/Object;

    const-string v4, "$this$$receiver"

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-static {p2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, [C

    iget-boolean p0, p0, Ldn/m;->h:Z

    invoke-static {p1, p2, p0, v3}, Ldn/n;->r0(ILjava/lang/CharSequence;Z[C)I

    move-result p0

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v1, Lmm/f;

    invoke-direct {v1, p0, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-object v1

    :goto_1
    invoke-static {p2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/util/List;

    iget-boolean p0, p0, Ldn/m;->h:Z

    const/4 v0, 0x0

    if-nez p0, :cond_4

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v4

    if-ne v4, v2, :cond_4

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p0

    if-eqz p0, :cond_3

    if-ne p0, v2, :cond_2

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const/4 v2, 0x4

    invoke-static {p2, p0, p1, v0, v2}, Ldn/n;->q0(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result p1

    if-gez p1, :cond_1

    goto/16 :goto_6

    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance p2, Lmm/f;

    invoke-direct {p2, p1, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "List has more than one element."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string p1, "List is empty."

    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance v2, Lan/c;

    if-gez p1, :cond_5

    move p1, v0

    :cond_5
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-direct {v2, p1, v0}, Lan/c;-><init>(II)V

    instance-of v0, p2, Ljava/lang/String;

    iget v10, v2, Lan/a;->i:I

    iget v2, v2, Lan/a;->h:I

    if-eqz v0, :cond_b

    if-lez v10, :cond_6

    if-le p1, v2, :cond_7

    :cond_6
    if-gez v10, :cond_11

    if-gt v2, p1, :cond_11

    :cond_7
    :goto_2
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v7, v11

    check-cast v7, Ljava/lang/String;

    const/4 v4, 0x0

    move-object v8, p2

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    move v5, p1

    move v9, p0

    invoke-static/range {v4 .. v9}, Ldn/n;->v0(IIILjava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_3

    :cond_9
    move-object v11, v1

    :goto_3
    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_a

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    new-instance p2, Lmm/f;

    invoke-direct {p2, p0, v11}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_7

    :cond_a
    if-eq p1, v2, :cond_11

    add-int/2addr p1, v10

    goto :goto_2

    :cond_b
    if-lez v10, :cond_c

    if-le p1, v2, :cond_d

    :cond_c
    if-gez v10, :cond_11

    if-gt v2, p1, :cond_11

    :cond_d
    :goto_4
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v4, v11

    check-cast v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    move-object v6, p2

    move v7, p1

    move v9, p0

    invoke-static/range {v4 .. v9}, Ldn/n;->w0(Ljava/lang/CharSequence;ILjava/lang/CharSequence;IIZ)Z

    move-result v4

    if-eqz v4, :cond_e

    goto :goto_5

    :cond_f
    move-object v11, v1

    :goto_5
    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_10

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    new-instance p2, Lmm/f;

    invoke-direct {p2, p0, v11}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_7

    :cond_10
    if-eq p1, v2, :cond_11

    add-int/2addr p1, v10

    goto :goto_4

    :cond_11
    :goto_6
    move-object p2, v1

    :goto_7
    if-eqz p2, :cond_12

    iget-object p0, p2, Lmm/f;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    new-instance v1, Lmm/f;

    iget-object p1, p2, Lmm/f;->e:Ljava/lang/Object;

    invoke-direct {v1, p1, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_12
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Ldn/m;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/CharSequence;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p2, p1}, Ldn/m;->a(ILjava/lang/CharSequence;)Lmm/f;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast p1, Ljava/lang/CharSequence;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p2, p1}, Ldn/m;->a(ILjava/lang/CharSequence;)Lmm/f;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
