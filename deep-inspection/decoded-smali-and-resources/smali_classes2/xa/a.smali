.class public final synthetic Lxa/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/InputFilter;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1e

    iput v0, p0, Lxa/a;->a:I

    iput-object p1, p0, Lxa/a;->b:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 4

    iget-object v0, p0, Lxa/a;->b:Landroid/content/Context;

    const-string v1, "$context"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result p4

    sub-int v1, p6, p5

    sub-int/2addr p4, v1

    iget p0, p0, Lxa/a;->a:I

    sub-int p4, p0, p4

    if-gtz p4, :cond_1

    invoke-static {v0, p0}, Lxa/b;->a(Landroid/content/Context;I)V

    goto/16 :goto_3

    :cond_1
    const/4 v1, 0x1

    if-ne p4, v1, :cond_2

    sub-int v2, p3, p2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    invoke-static {v0, p0}, Lxa/b;->a(Landroid/content/Context;I)V

    add-int/2addr p4, p2

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p3

    if-ne p3, v3, :cond_9

    add-int/lit8 p3, p0, -0x1

    if-ne p5, p3, :cond_9

    if-ne p6, p0, :cond_9

    invoke-interface {p1, p2, p4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    goto/16 :goto_5

    :cond_2
    sub-int/2addr p3, p2

    if-lt p4, p3, :cond_3

    goto/16 :goto_4

    :cond_3
    if-ge p4, p3, :cond_d

    invoke-static {v0, p0}, Lxa/b;->a(Landroid/content/Context;I)V

    add-int/2addr p4, p2

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    add-int/lit8 p5, p4, -0x1

    invoke-virtual {p3, p5}, Ljava/lang/String;->codePointAt(I)I

    move-result p3

    const/16 p6, 0x39

    invoke-static {p3, p6}, Landroid/icu/lang/UCharacter;->hasBinaryProperty(II)Z

    move-result p3

    if-eqz p3, :cond_4

    move p4, p5

    :cond_4
    invoke-static {p1}, Ldn/n;->m0(Ljava/lang/CharSequence;)Lan/c;

    move-result-object p3

    instance-of p5, p3, Ljava/util/Collection;

    const/4 p6, 0x0

    if-eqz p5, :cond_5

    move-object p5, p3

    check-cast p5, Ljava/util/Collection;

    invoke-interface {p5}, Ljava/util/Collection;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {p3}, Lan/a;->u()Lan/b;

    move-result-object p3

    :cond_6
    iget-boolean p5, p3, Lan/b;->i:Z

    if-eqz p5, :cond_8

    invoke-virtual {p3}, Lnm/t;->a()I

    move-result p5

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/String;->codePointAt(I)I

    move-result p5

    const v0, 0x1f100

    if-gt v0, p5, :cond_7

    const v0, 0x1f200

    if-ge p5, v0, :cond_7

    move p5, v1

    goto :goto_0

    :cond_7
    move p5, p6

    :goto_0
    if-eqz p5, :cond_6

    move p3, v1

    goto :goto_2

    :cond_8
    :goto_1
    move p3, p6

    :goto_2
    if-eqz p3, :cond_a

    :cond_9
    :goto_3
    const-string p0, ""

    goto :goto_5

    :cond_a
    invoke-interface {p1, p2, p4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p3

    if-ne p0, p4, :cond_c

    invoke-static {p3}, Ldn/o;->O0(Ljava/lang/CharSequence;)C

    move-result p4

    const p5, 0xd800

    if-gt p5, p4, :cond_b

    const p5, 0xdc00

    if-ge p4, p5, :cond_b

    move p6, v1

    :cond_b
    if-eqz p6, :cond_c

    sub-int/2addr p0, v1

    invoke-interface {p1, p2, p0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    goto :goto_5

    :cond_c
    move-object p0, p3

    goto :goto_5

    :cond_d
    :goto_4
    const/4 p0, 0x0

    :goto_5
    return-object p0
.end method
