.class public Lln/g;
.super Lln/a;
.source "SourceFile"


# instance fields
.field public e:I

.field public final f:Lkn/r;

.field public final g:Ljava/lang/String;

.field public final h:Lhn/g;


# direct methods
.method public constructor <init>(Lkn/b;Lkn/r;Ljava/lang/String;Lhn/g;)V
    .locals 1

    const-string v0, "json"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lln/a;-><init>(Lkn/b;)V

    iput-object p2, p0, Lln/g;->f:Lkn/r;

    iput-object p3, p0, Lln/g;->g:Ljava/lang/String;

    iput-object p4, p0, Lln/g;->h:Lhn/g;

    return-void
.end method


# virtual methods
.method public O(Ljava/lang/String;)Lkn/j;
    .locals 1

    const-string v0, "tag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lln/g;->S()Lkn/r;

    move-result-object p0

    invoke-static {p0, p1}, Lnm/u;->s0(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkn/j;

    return-object p0
.end method

.method public bridge synthetic Q()Lkn/j;
    .locals 0

    invoke-virtual {p0}, Lln/g;->S()Lkn/r;

    move-result-object p0

    return-object p0
.end method

.method public S()Lkn/r;
    .locals 0

    iget-object p0, p0, Lln/g;->f:Lkn/r;

    return-object p0
.end method

.method public a(Lhn/g;)I
    .locals 5

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    iget v0, p0, Lln/g;->e:I

    invoke-interface {p1}, Lhn/g;->f()I

    move-result v1

    if-ge v0, v1, :cond_6

    iget v0, p0, Lln/g;->e:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lln/g;->e:I

    invoke-virtual {p0, p1, v0}, Ljn/o0;->L(Lhn/g;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lln/g;->S()Lkn/r;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lln/a;->c:Lln/c;

    iget-boolean v1, v1, Lln/c;->g:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_5

    iget v1, p0, Lln/g;->e:I

    sub-int/2addr v1, v2

    invoke-interface {p1, v1}, Lhn/g;->h(I)Lhn/g;

    move-result-object v1

    invoke-virtual {p0, v0}, Lln/g;->O(Ljava/lang/String;)Lkn/j;

    move-result-object v3

    instance-of v3, v3, Lkn/o;

    if-eqz v3, :cond_1

    invoke-interface {v1}, Lhn/g;->c()Z

    move-result v3

    if-nez v3, :cond_1

    :goto_0
    move v0, v2

    goto :goto_2

    :cond_1
    invoke-interface {v1}, Lhn/g;->e()Lhn/k;

    move-result-object v3

    sget-object v4, Lhn/j;->a:Lhn/j;

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {p0, v0}, Lln/g;->O(Ljava/lang/String;)Lkn/j;

    move-result-object v0

    instance-of v3, v0, Lkn/v;

    const/4 v4, 0x0

    if-nez v3, :cond_2

    move-object v0, v4

    :cond_2
    check-cast v0, Lkn/v;

    if-eqz v0, :cond_4

    instance-of v3, v0, Lkn/o;

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Lkn/v;->s()Ljava/lang/String;

    move-result-object v4

    :goto_1
    if-eqz v4, :cond_4

    invoke-interface {v1, v4}, Lhn/g;->d(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x3

    if-ne v0, v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    :goto_2
    if-nez v0, :cond_0

    :cond_5
    iget p0, p0, Lln/g;->e:I

    sub-int/2addr p0, v2

    return p0

    :cond_6
    const/4 p0, -0x1

    return p0
.end method

.method public f(Lhn/g;)V
    .locals 3

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lln/a;->c:Lln/c;

    iget-boolean v0, v0, Lln/c;->b:Z

    if-nez v0, :cond_3

    invoke-interface {p1}, Lhn/g;->e()Lhn/k;

    move-result-object v0

    instance-of v0, v0, Lhn/d;

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Ltm/a;->d(Lhn/g;)Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p0}, Lln/g;->S()Lkn/r;

    move-result-object v0

    invoke-virtual {v0}, Lkn/r;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lln/g;->g:Ljava/lang/String;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lln/g;->S()Lkn/r;

    move-result-object p0

    invoke-virtual {p0}, Lkn/r;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "key"

    invoke-static {v1, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "Encountered unknown key \'"

    const-string v0, "\'.\nUse \'ignoreUnknownKeys = true\' in \'Json {}\' builder to ignore unknown keys.\nCurrent input: "

    invoke-static {p1, v1, v0}, Landroid/support/v4/media/e;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v0, -0x1

    invoke-static {v0, p0}, Lt5/f;->y(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lt5/f;->e(ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :cond_3
    :goto_1
    return-void
.end method

.method public final i(Lhn/g;)Lin/a;
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lln/g;->h:Lhn/g;

    if-ne p1, v0, :cond_0

    return-object p0

    :cond_0
    invoke-super {p0, p1}, Lln/a;->i(Lhn/g;)Lin/a;

    move-result-object p0

    return-object p0
.end method
