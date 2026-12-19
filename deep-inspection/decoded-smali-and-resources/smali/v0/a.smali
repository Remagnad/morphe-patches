.class public final synthetic Lv0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic e:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lv0/a;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 4

    iget p0, p0, Lv0/a;->e:I

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch p0, :pswitch_data_0

    goto/16 :goto_7

    :pswitch_0
    check-cast p1, Llf/i0;

    check-cast p2, Llf/i0;

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result p0

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result v0

    if-ne p0, v0, :cond_0

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result p0

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Llf/i0;->d()I

    move-result p0

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result p1

    :goto_0
    sub-int/2addr p0, p1

    return p0

    :pswitch_1
    check-cast p1, Llf/i0;

    check-cast p2, Llf/i0;

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result p0

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result v0

    if-ne p0, v0, :cond_1

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result p0

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result p1

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Llf/i0;->d()I

    move-result p0

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result p1

    :goto_1
    sub-int/2addr p0, p1

    return p0

    :pswitch_2
    check-cast p1, Llf/i0;

    check-cast p2, Llf/i0;

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result p0

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result v0

    if-ne p0, v0, :cond_2

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result p0

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result p1

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Llf/i0;->d()I

    move-result p0

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result p1

    :goto_2
    sub-int/2addr p0, p1

    return p0

    :pswitch_3
    check-cast p1, Llf/i0;

    check-cast p2, Llf/i0;

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result p0

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result v0

    if-ne p0, v0, :cond_3

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result p0

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result p1

    goto :goto_3

    :cond_3
    invoke-virtual {p2}, Llf/i0;->d()I

    move-result p0

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result p1

    :goto_3
    sub-int/2addr p0, p1

    return p0

    :pswitch_4
    check-cast p1, Ltd/f;

    check-cast p2, Ltd/f;

    iget p0, p1, Ltd/f;->c:I

    iget p1, p2, Ltd/f;->c:I

    if-ge p0, p1, :cond_4

    move v0, v2

    goto :goto_4

    :cond_4
    if-le p0, p1, :cond_5

    goto :goto_4

    :cond_5
    move v0, v1

    :goto_4
    return v0

    :pswitch_5
    check-cast p1, Lf9/c1;

    check-cast p2, Lf9/c1;

    sget p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->G:I

    iget-object p0, p1, Lf9/c1;->g:Ljava/lang/String;

    iget-object p1, p2, Lf9/c1;->g:Ljava/lang/String;

    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/text/Collator;->setStrength(I)V

    const-string v0, ""

    if-nez p0, :cond_6

    move-object p0, v0

    :cond_6
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "getDefault()"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "this as java.lang.String).toLowerCase(locale)"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p1, :cond_7

    move-object p1, v0

    :cond_7
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p0, p1}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    :pswitch_6
    check-cast p1, [B

    check-cast p2, [B

    array-length p0, p1

    array-length v0, p2

    if-eq p0, v0, :cond_8

    array-length p0, p1

    array-length p1, p2

    sub-int v1, p0, p1

    goto :goto_6

    :cond_8
    move p0, v1

    :goto_5
    array-length v0, p1

    if-ge p0, v0, :cond_a

    aget-byte v0, p1, p0

    aget-byte v2, p2, p0

    if-eq v0, v2, :cond_9

    sub-int v1, v0, v2

    goto :goto_6

    :cond_9
    add-int/lit8 p0, p0, 0x1

    goto :goto_5

    :cond_a
    :goto_6
    return v1

    :goto_7
    check-cast p1, Lyj/b;

    check-cast p2, Lyj/b;

    sget-boolean p0, Lwk/g;->f:Z

    iget p0, p2, Lyj/b;->s:I

    iget v3, p1, Lyj/b;->s:I

    if-ne p0, v3, :cond_c

    iget-boolean p0, p1, Lyj/b;->m:Z

    iget-boolean p1, p2, Lyj/b;->m:Z

    xor-int/2addr p0, p1

    if-eqz p0, :cond_b

    if-eqz p1, :cond_d

    move v0, v2

    goto :goto_8

    :cond_b
    move v0, v1

    goto :goto_8

    :cond_c
    sub-int v0, p0, v3

    :cond_d
    :goto_8
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
