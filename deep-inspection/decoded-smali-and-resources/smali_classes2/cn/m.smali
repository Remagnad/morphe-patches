.class public abstract Lcn/m;
.super Lcn/n;
.source "SourceFile"


# direct methods
.method public static final A0(Ly0/b1;Lum/e;)Lcn/c;
    .locals 4

    new-instance v0, Lcn/c;

    new-instance v1, Lcn/g;

    new-instance v2, Ly0/b1;

    invoke-direct {v2, p0}, Ly0/b1;-><init>(Ly0/b1;)V

    new-instance p0, Ljc/q1;

    const/16 v3, 0x13

    invoke-direct {p0, v3, p1}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    const/4 p1, 0x1

    invoke-direct {v1, v2, p1, p0}, Lcn/g;-><init>(Lcn/j;ZLum/c;)V

    sget-object p0, Lof/f1;->I:Lof/f1;

    invoke-direct {v0, v1, p0, p1}, Lcn/c;-><init>(Lcn/j;Lum/c;I)V

    return-object v0
.end method

.method public static final B0(Lcn/j;Lum/c;)Lcn/g;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcn/g;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p1}, Lcn/g;-><init>(Lcn/j;ZLum/c;)V

    return-object v0
.end method

.method public static final C0(Lcn/g;)Ljava/lang/Object;
    .locals 1

    new-instance v0, Lcn/f;

    invoke-direct {v0, p0}, Lcn/f;-><init>(Lcn/g;)V

    invoke-virtual {v0}, Lcn/f;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string v0, "Sequence is empty."

    invoke-direct {p0, v0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final D0(Lcn/g;)Ljava/lang/Object;
    .locals 1

    new-instance v0, Lcn/f;

    invoke-direct {v0, p0}, Lcn/f;-><init>(Lcn/g;)V

    invoke-virtual {v0}, Lcn/f;->hasNext()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {v0}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final E0(Lcn/j;Lum/c;)Lcn/c;
    .locals 2

    const-string v0, "transform"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcn/c;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lcn/c;-><init>(Lcn/j;Lum/c;I)V

    return-object v0
.end method

.method public static final F0(Lcn/j;Lum/c;)Lcn/g;
    .locals 2

    new-instance v0, Lcn/c;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lcn/c;-><init>(Lcn/j;Lum/c;I)V

    sget-object p0, Lof/f1;->J:Lof/f1;

    invoke-static {v0, p0}, Lcn/m;->B0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    return-object p0
.end method

.method public static final G0(Lcn/c;I)Lcn/j;
    .locals 1

    if-ltz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    if-nez p1, :cond_1

    sget-object p0, Lcn/e;->a:Lcn/e;

    goto :goto_1

    :cond_1
    instance-of v0, p0, Lcn/d;

    if-eqz v0, :cond_2

    check-cast p0, Lcn/d;

    invoke-interface {p0, p1}, Lcn/d;->a(I)Lcn/j;

    move-result-object p0

    goto :goto_1

    :cond_2
    new-instance v0, Lcn/o;

    invoke-direct {v0, p0, p1}, Lcn/o;-><init>(Lcn/j;I)V

    move-object p0, v0

    :goto_1
    return-object p0

    :cond_3
    const-string p0, "Requested element count "

    const-string v0, " is less than zero."

    invoke-static {p0, p1, v0}, Landroidx/appcompat/widget/b3;->d(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static final H0(Lcn/j;)Ljava/util/List;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcn/m;->I0(Lcn/j;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-static {p0}, Luh/a;->U(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final I0(Lcn/j;)Ljava/util/ArrayList;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Lcn/j;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static final w0(Lcn/j;)I
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lcn/j;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Luh/a;->j0()V

    const/4 p0, 0x0

    throw p0

    :cond_1
    return v0
.end method

.method public static final x0(Lcn/g;Lj8/j0;)Lcn/c;
    .locals 2

    new-instance v0, Lcn/c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcn/c;-><init>(Lcn/j;Lum/c;I)V

    return-object v0
.end method

.method public static final y0(Lcn/j;I)Ljava/lang/Object;
    .locals 4

    const/4 v0, 0x0

    if-gez p1, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p0}, Lcn/j;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    if-ne p1, v1, :cond_1

    return-object v2

    :cond_1
    move v1, v3

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static final z0(Lcn/j;Lum/c;)Lcn/g;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "predicate"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcn/g;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, p1}, Lcn/g;-><init>(Lcn/j;ZLum/c;)V

    return-object v0
.end method
