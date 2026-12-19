.class public final Lw7/b;
.super Lx7/a;
.source "SourceFile"


# direct methods
.method public static constructor <clinit>()V
    .locals 14

    new-instance v0, Lw7/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lw7/b;-><init>(I)V

    sget-object v0, Lw7/c;->r:Lw7/c;

    invoke-static {v0}, Lw7/b;->d(Lw7/c;)V

    sget-object v1, Lw7/c;->s:Lw7/c;

    invoke-static {v1}, Lw7/b;->d(Lw7/c;)V

    sget-object v2, Lw7/c;->q:Lw7/c;

    invoke-static {v2}, Lw7/b;->d(Lw7/c;)V

    sget-object v3, Lw7/c;->p:Lw7/c;

    invoke-static {v3}, Lw7/b;->d(Lw7/c;)V

    sget-object v4, Lw7/c;->x:Lw7/c;

    invoke-static {v4}, Lw7/b;->d(Lw7/c;)V

    sget-object v5, Lw7/c;->w:Lw7/c;

    invoke-static {v5}, Lw7/b;->d(Lw7/c;)V

    sget-object v5, Lw7/c;->z:Lw7/c;

    invoke-static {v5}, Lw7/b;->d(Lw7/c;)V

    invoke-static {v0, v0}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    invoke-static {v1, v1}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    invoke-static {v2, v2}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    invoke-static {v3, v3}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    invoke-static {v4, v4}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    invoke-static {v0, v4}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    invoke-static {v1, v4}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    invoke-static {v2, v4}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    invoke-static {v3, v4}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    invoke-static {v1, v0}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    sget-object v5, Lw7/c;->O:Lw7/c;

    invoke-static {v5, v0}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    sget-object v6, Lw7/c;->P:Lw7/c;

    invoke-static {v6, v0}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    sget-object v7, Lw7/c;->N:Lw7/c;

    invoke-static {v7, v0}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    sget-object v8, Lw7/c;->M:Lw7/c;

    invoke-static {v8, v0}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    sget-object v9, Lw7/c;->Q:Lw7/c;

    invoke-static {v9, v0}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    sget-object v10, Lw7/c;->J:Lw7/c;

    invoke-static {v10, v0}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    sget-object v11, Lw7/c;->K:Lw7/c;

    invoke-static {v11, v0}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    sget-object v12, Lw7/c;->L:Lw7/c;

    invoke-static {v12, v0}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    sget-object v13, Lw7/c;->R:Lw7/c;

    invoke-static {v13, v0}, Lw7/b;->e(Lw7/c;Lw7/c;)V

    invoke-static {v0, v5, v0}, Lw7/b;->f(Lw7/c;Lw7/c;Lw7/c;)V

    invoke-static {v1, v6, v0}, Lw7/b;->f(Lw7/c;Lw7/c;Lw7/c;)V

    invoke-static {v2, v7, v0}, Lw7/b;->f(Lw7/c;Lw7/c;Lw7/c;)V

    invoke-static {v3, v8, v0}, Lw7/b;->f(Lw7/c;Lw7/c;Lw7/c;)V

    invoke-static {v4, v9, v0}, Lw7/b;->f(Lw7/c;Lw7/c;Lw7/c;)V

    invoke-static {v0, v10, v0}, Lw7/b;->f(Lw7/c;Lw7/c;Lw7/c;)V

    invoke-static {v0, v11, v0}, Lw7/b;->f(Lw7/c;Lw7/c;Lw7/c;)V

    invoke-static {v0, v12, v0}, Lw7/b;->f(Lw7/c;Lw7/c;Lw7/c;)V

    invoke-static {v0, v13, v0}, Lw7/b;->f(Lw7/c;Lw7/c;Lw7/c;)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0, p1}, Lx7/a;-><init>(I)V

    return-void
.end method

.method public static d(Lw7/c;)V
    .locals 2

    new-instance v0, Lw7/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lw7/b;-><init>(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Lw7/b;->g(ILw7/c;)V

    return-void
.end method

.method public static e(Lw7/c;Lw7/c;)V
    .locals 2

    new-instance v0, Lw7/b;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lw7/b;-><init>(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Lw7/b;->g(ILw7/c;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0, p1}, Lw7/b;->g(ILw7/c;)V

    return-void
.end method

.method public static f(Lw7/c;Lw7/c;Lw7/c;)V
    .locals 2

    new-instance v0, Lw7/b;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lw7/b;-><init>(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Lw7/b;->g(ILw7/c;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0, p1}, Lw7/b;->g(ILw7/c;)V

    const/4 p0, 0x2

    invoke-virtual {v0, p0, p2}, Lw7/b;->g(ILw7/c;)V

    return-void
.end method


# virtual methods
.method public final c(I)Lw7/c;
    .locals 2

    const-string v0, "unset: "

    :try_start_0
    iget-object p0, p0, Lx7/a;->h:[Ljava/lang/Object;

    aget-object p0, p0, p1
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    check-cast p0, Lw7/c;

    return-object p0

    :cond_0
    :try_start_1
    new-instance p0, Ljava/lang/NullPointerException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    if-gez p1, :cond_1

    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    const-string p1, "n < 0"

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    const-string p1, "n >= size()"

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final g(ILw7/c;)V
    .locals 1

    iget-boolean v0, p0, Lx7/a;->e:Z

    if-eqz v0, :cond_1

    :try_start_0
    iget-object p0, p0, Lx7/a;->h:[Ljava/lang/Object;

    aput-object p2, p0, p1
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    if-gez p1, :cond_0

    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    const-string p1, "n < 0"

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    const-string p1, "n >= size()"

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Lx7/b;

    invoke-direct {p0}, Lx7/b;-><init>()V

    throw p0
.end method
