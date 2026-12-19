.class public abstract Lk4/q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Landroid/support/v4/media/n;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "k"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/media/n;->m([Ljava/lang/String;)Landroid/support/v4/media/n;

    move-result-object v0

    sput-object v0, Lk4/q;->a:Landroid/support/v4/media/n;

    return-void
.end method

.method public static a(Ll4/b;La4/j;FLk4/h0;Z)Ljava/util/ArrayList;
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ll4/b;->f0()I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    const-string p0, "Lottie doesn\'t support expressions."

    invoke-virtual {p1, p0}, La4/j;->a(Ljava/lang/String;)V

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ll4/b;->U()V

    :goto_0
    invoke-virtual {p0}, Ll4/b;->a0()Z

    move-result v1

    if-eqz v1, :cond_5

    sget-object v1, Lk4/q;->a:Landroid/support/v4/media/n;

    invoke-virtual {p0, v1}, Ll4/b;->h0(Landroid/support/v4/media/n;)I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ll4/b;->j0()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ll4/b;->f0()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    invoke-virtual {p0}, Ll4/b;->N()V

    invoke-virtual {p0}, Ll4/b;->f0()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_2

    const/4 v7, 0x0

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    move v8, p4

    invoke-static/range {v3 .. v8}, Lk4/p;->b(Ll4/b;La4/j;FLk4/h0;ZZ)Ln4/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    :goto_1
    invoke-virtual {p0}, Ll4/b;->a0()Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v6, 0x1

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move v7, p4

    invoke-static/range {v2 .. v7}, Lk4/p;->b(Ll4/b;La4/j;FLk4/h0;ZZ)Ln4/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    :goto_2
    invoke-virtual {p0}, Ll4/b;->Y()V

    goto :goto_0

    :cond_4
    const/4 v6, 0x0

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move v7, p4

    invoke-static/range {v2 .. v7}, Lk4/p;->b(Ll4/b;La4/j;FLk4/h0;ZZ)Ln4/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Ll4/b;->Z()V

    invoke-static {v0}, Lk4/q;->b(Ljava/util/ArrayList;)V

    return-object v0
.end method

.method public static b(Ljava/util/ArrayList;)V
    .locals 5

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    add-int/lit8 v2, v0, -0x1

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ln4/a;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ln4/a;

    iget v4, v3, Ln4/a;->g:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iput-object v4, v2, Ln4/a;->h:Ljava/lang/Float;

    iget-object v4, v2, Ln4/a;->c:Ljava/lang/Object;

    if-nez v4, :cond_0

    iget-object v3, v3, Ln4/a;->b:Ljava/lang/Object;

    if-eqz v3, :cond_0

    iput-object v3, v2, Ln4/a;->c:Ljava/lang/Object;

    instance-of v3, v2, Ld4/m;

    if-eqz v3, :cond_0

    check-cast v2, Ld4/m;

    invoke-virtual {v2}, Ld4/m;->d()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln4/a;

    iget-object v1, v0, Ln4/a;->b:Ljava/lang/Object;

    if-eqz v1, :cond_2

    iget-object v1, v0, Ln4/a;->c:Ljava/lang/Object;

    if-nez v1, :cond_3

    :cond_2
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_3

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_3
    return-void
.end method
