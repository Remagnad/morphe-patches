.class public final Lcn/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;
.implements Lvm/a;


# instance fields
.field public e:I

.field public h:Ljava/lang/Object;

.field public final i:Ljava/util/Iterator;

.field public final j:Lum/c;

.field public final k:Ljava/util/HashSet;


# direct methods
.method public constructor <init>(Ljava/util/Iterator;Lum/c;)V
    .locals 1

    const-string v0, "source"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keySelector"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Lcn/b;->e:I

    iput-object p1, p0, Lcn/b;->i:Ljava/util/Iterator;

    iput-object p2, p0, Lcn/b;->j:Lum/c;

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcn/b;->k:Ljava/util/HashSet;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 5

    iget v0, p0, Lcn/b;->e:I

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    if-eqz v4, :cond_5

    invoke-static {v0}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v0

    if-eqz v0, :cond_4

    const/4 v4, 0x2

    if-eq v0, v4, :cond_3

    iput v1, p0, Lcn/b;->e:I

    :cond_1
    iget-object v0, p0, Lcn/b;->i:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcn/b;->j:Lum/c;

    invoke-interface {v1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iget-object v4, p0, Lcn/b;->k:Ljava/util/HashSet;

    invoke-virtual {v4, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iput-object v0, p0, Lcn/b;->h:Ljava/lang/Object;

    iput v2, p0, Lcn/b;->e:I

    goto :goto_1

    :cond_2
    const/4 v0, 0x3

    iput v0, p0, Lcn/b;->e:I

    :goto_1
    iget p0, p0, Lcn/b;->e:I

    if-ne p0, v2, :cond_3

    goto :goto_2

    :cond_3
    move v2, v3

    :cond_4
    :goto_2
    return v2

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final b()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcn/b;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    iput v0, p0, Lcn/b;->e:I

    iget-object p0, p0, Lcn/b;->h:Ljava/lang/Object;

    return-object p0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final c()V
    .locals 1

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Operation is not supported for read-only collection"

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final bridge synthetic hasNext()Z
    .locals 0

    invoke-virtual {p0}, Lcn/b;->a()Z

    move-result p0

    return p0
.end method

.method public final bridge synthetic next()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lcn/b;->b()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final bridge synthetic remove()V
    .locals 0

    invoke-virtual {p0}, Lcn/b;->c()V

    const/4 p0, 0x0

    throw p0
.end method
