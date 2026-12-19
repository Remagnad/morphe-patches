.class public final Ljn/e1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# instance fields
.field public final a:Lhn/h;

.field public final b:Lgn/b;

.field public final c:Lgn/b;

.field public final d:Lgn/b;


# direct methods
.method public constructor <init>(Lgn/b;Lgn/b;Lgn/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljn/e1;->b:Lgn/b;

    iput-object p2, p0, Ljn/e1;->c:Lgn/b;

    iput-object p3, p0, Ljn/e1;->d:Lgn/b;

    new-instance p1, Ljc/q1;

    const/16 p2, 0x19

    invoke-direct {p1, p2, p0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    const/4 p2, 0x0

    new-array p2, p2, [Lhn/g;

    const-string p3, "kotlin.Triple"

    invoke-static {p3, p2, p1}, Lzn/a;->e(Ljava/lang/String;[Lhn/g;Lum/c;)Lhn/h;

    move-result-object p1

    iput-object p1, p0, Ljn/e1;->a:Lhn/h;

    return-void
.end method


# virtual methods
.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 7

    const-string v0, "decoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ljn/e1;->a:Lhn/h;

    invoke-interface {p1, v0}, Lin/c;->i(Lhn/g;)Lin/a;

    move-result-object p1

    invoke-interface {p1}, Lin/a;->t()V

    sget-object v1, Ljn/f1;->a:Ljava/lang/Object;

    move-object v2, v1

    move-object v3, v2

    :goto_0
    invoke-interface {p1, v0}, Lin/a;->a(Lhn/g;)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_3

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    const/4 v6, 0x1

    if-eq v4, v6, :cond_1

    const/4 v3, 0x2

    if-ne v4, v3, :cond_0

    iget-object v4, p0, Ljn/e1;->d:Lgn/b;

    invoke-interface {p1, v0, v3, v4, v5}, Lin/a;->p(Lhn/g;ILgn/a;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_0

    :cond_0
    new-instance p0, Lgn/g;

    const-string p1, "Unexpected index "

    invoke-static {p1, v4}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lgn/g;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v2, p0, Ljn/e1;->c:Lgn/b;

    invoke-interface {p1, v0, v6, v2, v5}, Lin/a;->p(Lhn/g;ILgn/a;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    iget-object v4, p0, Ljn/e1;->b:Lgn/b;

    invoke-interface {p1, v0, v1, v4, v5}, Lin/a;->p(Lhn/g;ILgn/a;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_3
    invoke-interface {p1, v0}, Lin/a;->f(Lhn/g;)V

    sget-object p0, Ljn/f1;->a:Ljava/lang/Object;

    if-eq v1, p0, :cond_6

    if-eq v2, p0, :cond_5

    if-eq v3, p0, :cond_4

    new-instance p0, Lmm/k;

    invoke-direct {p0, v1, v2, v3}, Lmm/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_4
    new-instance p0, Lgn/g;

    const-string p1, "Element \'third\' is missing"

    invoke-direct {p0, p1}, Lgn/g;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance p0, Lgn/g;

    const-string p1, "Element \'second\' is missing"

    invoke-direct {p0, p1}, Lgn/g;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Lgn/g;

    const-string p1, "Element \'first\' is missing"

    invoke-direct {p0, p1}, Lgn/g;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    iget-object p0, p0, Ljn/e1;->a:Lhn/h;

    return-object p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 4

    check-cast p2, Lmm/k;

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lln/m;

    iget-object v0, p0, Ljn/e1;->a:Lhn/h;

    invoke-virtual {p1, v0}, Lln/m;->a(Lhn/g;)Lln/m;

    move-result-object p1

    iget-object v1, p2, Lmm/k;->e:Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Ljn/e1;->b:Lgn/b;

    invoke-virtual {p1, v0, v2, v3, v1}, Lln/m;->k(Lhn/g;ILgn/b;Ljava/lang/Object;)V

    iget-object v1, p2, Lmm/k;->h:Ljava/lang/Object;

    const/4 v2, 0x1

    iget-object v3, p0, Ljn/e1;->c:Lgn/b;

    invoke-virtual {p1, v0, v2, v3, v1}, Lln/m;->k(Lhn/g;ILgn/b;Ljava/lang/Object;)V

    iget-object p2, p2, Lmm/k;->i:Ljava/lang/Object;

    const/4 v1, 0x2

    iget-object p0, p0, Ljn/e1;->d:Lgn/b;

    invoke-virtual {p1, v0, v1, p0, p2}, Lln/m;->k(Lhn/g;ILgn/b;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Lln/m;->o(Lhn/g;)V

    return-void
.end method
