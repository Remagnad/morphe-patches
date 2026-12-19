.class public Ly0/w1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:Ly0/y1;


# instance fields
.field public final a:Ly0/y1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ly0/p1;

    invoke-direct {v0}, Ly0/p1;-><init>()V

    invoke-virtual {v0}, Ly0/q1;->b()Ly0/y1;

    move-result-object v0

    iget-object v0, v0, Ly0/y1;->a:Ly0/w1;

    invoke-virtual {v0}, Ly0/w1;->a()Ly0/y1;

    move-result-object v0

    iget-object v0, v0, Ly0/y1;->a:Ly0/w1;

    invoke-virtual {v0}, Ly0/w1;->b()Ly0/y1;

    move-result-object v0

    iget-object v0, v0, Ly0/y1;->a:Ly0/w1;

    invoke-virtual {v0}, Ly0/w1;->c()Ly0/y1;

    move-result-object v0

    sput-object v0, Ly0/w1;->b:Ly0/y1;

    return-void
.end method

.method public constructor <init>(Ly0/y1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly0/w1;->a:Ly0/y1;

    return-void
.end method


# virtual methods
.method public a()Ly0/y1;
    .locals 0

    iget-object p0, p0, Ly0/w1;->a:Ly0/y1;

    return-object p0
.end method

.method public b()Ly0/y1;
    .locals 0

    iget-object p0, p0, Ly0/w1;->a:Ly0/y1;

    return-object p0
.end method

.method public c()Ly0/y1;
    .locals 0

    iget-object p0, p0, Ly0/w1;->a:Ly0/y1;

    return-object p0
.end method

.method public d(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public e()Ly0/e;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Ly0/w1;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Ly0/w1;

    invoke-virtual {p0}, Ly0/w1;->k()Z

    move-result v1

    invoke-virtual {p1}, Ly0/w1;->k()Z

    move-result v3

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, Ly0/w1;->j()Z

    move-result v1

    invoke-virtual {p1}, Ly0/w1;->j()Z

    move-result v3

    if-ne v1, v3, :cond_2

    invoke-virtual {p0}, Ly0/w1;->h()Lr0/c;

    move-result-object v1

    invoke-virtual {p1}, Ly0/w1;->h()Lr0/c;

    move-result-object v3

    invoke-static {v1, v3}, Lx0/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Ly0/w1;->g()Lr0/c;

    move-result-object v1

    invoke-virtual {p1}, Ly0/w1;->g()Lr0/c;

    move-result-object v3

    invoke-static {v1, v3}, Lx0/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Ly0/w1;->e()Ly0/e;

    move-result-object p0

    invoke-virtual {p1}, Ly0/w1;->e()Ly0/e;

    move-result-object p1

    invoke-static {p0, p1}, Lx0/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    return v0
.end method

.method public f(I)Lr0/c;
    .locals 0

    sget-object p0, Lr0/c;->e:Lr0/c;

    return-object p0
.end method

.method public g()Lr0/c;
    .locals 0

    sget-object p0, Lr0/c;->e:Lr0/c;

    return-object p0
.end method

.method public h()Lr0/c;
    .locals 0

    sget-object p0, Lr0/c;->e:Lr0/c;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Ly0/w1;->k()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0}, Ly0/w1;->j()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    invoke-virtual {p0}, Ly0/w1;->h()Lr0/c;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    invoke-virtual {p0}, Ly0/w1;->g()Lr0/c;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x4

    invoke-virtual {p0}, Ly0/w1;->e()Ly0/e;

    move-result-object p0

    aput-object p0, v0, v1

    invoke-static {v0}, Lx0/c;->b([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public i(IIII)Ly0/y1;
    .locals 0

    sget-object p0, Ly0/w1;->b:Ly0/y1;

    return-object p0
.end method

.method public j()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public k()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public l([Lr0/c;)V
    .locals 0

    return-void
.end method

.method public m(Ly0/y1;)V
    .locals 0

    return-void
.end method
