.class public abstract Ljn/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# instance fields
.field public final a:Lgn/b;

.field public final b:Lgn/b;


# direct methods
.method public constructor <init>(Lgn/b;Lgn/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljn/d0;->a:Lgn/b;

    iput-object p2, p0, Ljn/d0;->b:Lgn/b;

    return-void
.end method


# virtual methods
.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 6

    const-string v0, "decoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Ljn/l0;

    iget-object v1, v0, Ljn/l0;->d:Lhn/h;

    invoke-interface {p1, v1}, Lin/c;->i(Lhn/g;)Lin/a;

    move-result-object p1

    invoke-interface {p1}, Lin/a;->t()V

    sget-object v2, Ljn/f1;->a:Ljava/lang/Object;

    move-object v3, v2

    :goto_0
    invoke-interface {p1, v1}, Lin/a;->a(Lhn/g;)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_2

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    const/4 v3, 0x1

    if-ne v4, v3, :cond_0

    iget-object v4, p0, Ljn/d0;->b:Lgn/b;

    invoke-interface {p1, v1, v3, v4, v5}, Lin/a;->p(Lhn/g;ILgn/a;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_0

    :cond_0
    new-instance p0, Lgn/g;

    const-string p1, "Invalid index: "

    invoke-static {p1, v4}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lgn/g;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/4 v2, 0x0

    iget-object v4, p0, Ljn/d0;->a:Lgn/b;

    invoke-interface {p1, v1, v2, v4, v5}, Lin/a;->p(Lhn/g;ILgn/a;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    :cond_2
    invoke-interface {p1, v1}, Lin/a;->f(Lhn/g;)V

    sget-object p0, Ljn/f1;->a:Ljava/lang/Object;

    if-eq v2, p0, :cond_4

    if-eq v3, p0, :cond_3

    iget p0, v0, Ljn/l0;->c:I

    packed-switch p0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    new-instance p0, Ljn/j0;

    invoke-direct {p0, v2, v3}, Ljn/j0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    :goto_1
    new-instance p0, Lmm/f;

    invoke-direct {p0, v2, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_2
    return-object p0

    :cond_3
    new-instance p0, Lgn/g;

    const-string p1, "Element \'value\' is missing"

    invoke-direct {p0, p1}, Lgn/g;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Lgn/g;

    const-string p1, "Element \'key\' is missing"

    invoke-direct {p0, p1}, Lgn/g;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 5

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Ljn/l0;

    check-cast p1, Lln/m;

    iget-object v1, v0, Ljn/l0;->d:Lhn/h;

    invoke-virtual {p1, v1}, Lln/m;->a(Lhn/g;)Lln/m;

    move-result-object p1

    iget v0, v0, Ljn/l0;->c:I

    const-string v2, "$this$key"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    move-object v3, p2

    check-cast v3, Ljava/util/Map$Entry;

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    goto :goto_1

    :goto_0
    move-object v3, p2

    check-cast v3, Lmm/f;

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v3, Lmm/f;->e:Ljava/lang/Object;

    :goto_1
    const/4 v3, 0x0

    iget-object v4, p0, Ljn/d0;->a:Lgn/b;

    invoke-virtual {p1, v1, v3, v4, v2}, Lln/m;->k(Lhn/g;ILgn/b;Ljava/lang/Object;)V

    const-string v2, "$this$value"

    packed-switch v0, :pswitch_data_1

    goto :goto_2

    :pswitch_1
    check-cast p2, Ljava/util/Map$Entry;

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    goto :goto_3

    :goto_2
    check-cast p2, Lmm/f;

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p2, Lmm/f;->h:Ljava/lang/Object;

    :goto_3
    const/4 v0, 0x1

    iget-object p0, p0, Ljn/d0;->b:Lgn/b;

    invoke-virtual {p1, v1, v0, p0, p2}, Lln/m;->k(Lhn/g;ILgn/b;Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Lln/m;->o(Lhn/g;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch
.end method
