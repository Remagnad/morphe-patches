.class public abstract Lk4/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Landroid/support/v4/media/n;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const-string v0, "x"

    const-string v1, "y"

    const-string v2, "k"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/media/n;->m([Ljava/lang/String;)Landroid/support/v4/media/n;

    move-result-object v0

    sput-object v0, Lk4/a;->a:Landroid/support/v4/media/n;

    return-void
.end method

.method public static a(Ll4/c;La4/j;)Lf/u0;
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ll4/c;->f0()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Ll4/c;->N()V

    :goto_0
    invoke-virtual {p0}, Ll4/c;->a0()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ll4/c;->f0()I

    move-result v1

    const/4 v3, 0x3

    if-ne v1, v3, :cond_0

    move v7, v2

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    move v7, v1

    :goto_1
    invoke-static {}, Lm4/g;->c()F

    move-result v5

    sget-object v6, Lk4/u;->e:Lk4/u;

    const/4 v8, 0x0

    move-object v3, p0

    move-object v4, p1

    invoke-static/range {v3 .. v8}, Lk4/p;->b(Ll4/b;La4/j;FLk4/h0;ZZ)Ln4/a;

    move-result-object v1

    new-instance v3, Ld4/m;

    invoke-direct {v3, p1, v1}, Ld4/m;-><init>(La4/j;Ln4/a;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ll4/c;->Y()V

    invoke-static {v0}, Lk4/q;->b(Ljava/util/ArrayList;)V

    goto :goto_2

    :cond_2
    new-instance p1, Ln4/a;

    invoke-static {}, Lm4/g;->c()F

    move-result v1

    invoke-static {p0, v1}, Lk4/o;->b(Ll4/b;F)Landroid/graphics/PointF;

    move-result-object p0

    invoke-direct {p1, p0}, Ln4/a;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    new-instance p0, Lf/u0;

    const/16 p1, 0x18

    invoke-direct {p0, p1, v0}, Lf/u0;-><init>(ILjava/lang/Object;)V

    return-object p0
.end method

.method public static b(Ll4/c;La4/j;)Lg4/e;
    .locals 8

    invoke-virtual {p0}, Ll4/c;->U()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, v0

    move v3, v1

    move-object v1, v2

    :goto_0
    invoke-virtual {p0}, Ll4/c;->f0()I

    move-result v4

    const/4 v5, 0x4

    if-eq v4, v5, :cond_5

    sget-object v4, Lk4/a;->a:Landroid/support/v4/media/n;

    invoke-virtual {p0, v4}, Ll4/c;->h0(Landroid/support/v4/media/n;)I

    move-result v4

    if-eqz v4, :cond_4

    const/4 v5, 0x6

    const/4 v6, 0x1

    if-eq v4, v6, :cond_2

    const/4 v7, 0x2

    if-eq v4, v7, :cond_0

    invoke-virtual {p0}, Ll4/c;->i0()V

    invoke-virtual {p0}, Ll4/c;->j0()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ll4/c;->f0()I

    move-result v4

    if-ne v4, v5, :cond_1

    invoke-virtual {p0}, Ll4/c;->j0()V

    goto :goto_1

    :cond_1
    invoke-static {p0, p1, v6}, Lk9/a;->h0(Ll4/b;La4/j;Z)Lg4/b;

    move-result-object v2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ll4/c;->f0()I

    move-result v4

    if-ne v4, v5, :cond_3

    invoke-virtual {p0}, Ll4/c;->j0()V

    :goto_1
    move v3, v6

    goto :goto_0

    :cond_3
    invoke-static {p0, p1, v6}, Lk9/a;->h0(Ll4/b;La4/j;Z)Lg4/b;

    move-result-object v1

    goto :goto_0

    :cond_4
    invoke-static {p0, p1}, Lk4/a;->a(Ll4/c;La4/j;)Lf/u0;

    move-result-object v0

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Ll4/c;->Z()V

    if-eqz v3, :cond_6

    const-string p0, "Lottie doesn\'t support expressions."

    invoke-virtual {p1, p0}, La4/j;->a(Ljava/lang/String;)V

    :cond_6
    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    new-instance p0, Lg4/c;

    invoke-direct {p0, v1, v2}, Lg4/c;-><init>(Lg4/b;Lg4/b;)V

    return-object p0
.end method
