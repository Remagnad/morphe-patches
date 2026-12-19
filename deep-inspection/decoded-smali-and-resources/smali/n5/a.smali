.class public abstract Ln5/a;
.super Lk5/a;
.source "SourceFile"


# static fields
.field public static final p:[I


# instance fields
.field public final k:Lm5/c;

.field public l:[I

.field public m:I

.field public n:Lj5/n;

.field public final o:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lm5/b;->h:[I

    sput-object v0, Ln5/a;->p:[I

    return-void
.end method

.method public constructor <init>(Lm5/c;I)V
    .locals 1

    invoke-direct {p0, p2}, Lk5/a;-><init>(I)V

    sget-object v0, Ln5/a;->p:[I

    iput-object v0, p0, Ln5/a;->l:[I

    sget-object v0, Lp5/e;->m:Lm5/i;

    iput-object v0, p0, Ln5/a;->n:Lj5/n;

    iput-object p1, p0, Ln5/a;->k:Lm5/c;

    sget-object p1, Lj5/d;->n:Lj5/d;

    invoke-virtual {p1, p2}, Lj5/d;->a(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x7f

    iput p1, p0, Ln5/a;->m:I

    :cond_0
    sget-object p1, Lj5/d;->l:Lj5/d;

    invoke-virtual {p1, p2}, Lj5/d;->a(I)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Ln5/a;->o:Z

    return-void
.end method


# virtual methods
.method public final s0(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iget-object p0, p0, Lk5/a;->j:Ln5/c;

    invoke-virtual {p0}, Lj5/k;->e()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    aput-object p0, v0, p1

    const-string p0, "Can not %s, expecting field name (context: %s)"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lj5/e;->N(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final t0(ILjava/lang/String;)V
    .locals 2

    const/16 v0, 0x20

    if-eqz p1, :cond_5

    const/4 v1, 0x1

    if-eq p1, v1, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    const/4 v1, 0x0

    if-eq p1, v0, :cond_0

    invoke-static {}, Lp5/i;->a()V

    throw v1

    :cond_0
    invoke-virtual {p0, p2}, Ln5/a;->s0(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object p1, p0, Lj5/e;->e:Lj5/m;

    check-cast p1, Lp5/e;

    iget-object p1, p1, Lp5/e;->h:Lj5/n;

    if-eqz p1, :cond_7

    invoke-virtual {p0, p1}, Lj5/e;->k0(Lj5/n;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lj5/e;->e:Lj5/m;

    check-cast p1, Lp5/e;

    iget-boolean p2, p1, Lp5/e;->i:Z

    if-eqz p2, :cond_3

    iget-object p1, p1, Lp5/e;->l:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lj5/e;->l0(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    iget-object p1, p1, Lp5/e;->k:Lkotlin/jvm/internal/b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 p1, 0x3a

    invoke-virtual {p0, p1}, Lj5/e;->j0(C)V

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lj5/e;->e:Lj5/m;

    check-cast p1, Lp5/e;

    iget-object p1, p1, Lp5/e;->k:Lkotlin/jvm/internal/b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 p1, 0x2c

    invoke-virtual {p0, p1}, Lj5/e;->j0(C)V

    invoke-virtual {p0, v0}, Lj5/e;->j0(C)V

    goto :goto_0

    :cond_5
    iget-object p1, p0, Lk5/a;->j:Ln5/c;

    invoke-virtual {p1}, Lj5/k;->b()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lj5/e;->e:Lj5/m;

    check-cast p1, Lp5/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, v0}, Lj5/e;->j0(C)V

    goto :goto_0

    :cond_6
    iget-object p1, p0, Lk5/a;->j:Ln5/c;

    invoke-virtual {p1}, Lj5/k;->c()Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lj5/e;->e:Lj5/m;

    check-cast p1, Lp5/e;

    iget-object p2, p1, Lp5/e;->e:Lp5/d;

    iget p1, p1, Lp5/e;->j:I

    invoke-virtual {p2, p0, p1}, Lp5/d;->a(Lj5/e;I)V

    :cond_7
    :goto_0
    return-void
.end method
