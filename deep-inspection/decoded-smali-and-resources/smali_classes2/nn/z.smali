.class public final Lnn/z;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lnn/y;

.field public b:Lnn/u;

.field public c:I

.field public d:Ljava/lang/String;

.field public e:Lnn/n;

.field public f:Lc4/c;

.field public g:Lnn/c0;

.field public h:Lnn/a0;

.field public i:Lnn/a0;

.field public j:Lnn/a0;

.field public k:J

.field public l:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Lnn/z;->c:I

    .line 3
    new-instance v0, Lc4/c;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lc4/c;-><init>(I)V

    iput-object v0, p0, Lnn/z;->f:Lc4/c;

    return-void
.end method

.method public constructor <init>(Lnn/a0;)V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lnn/z;->c:I

    .line 6
    iget-object v0, p1, Lnn/a0;->e:Lnn/y;

    iput-object v0, p0, Lnn/z;->a:Lnn/y;

    .line 7
    iget-object v0, p1, Lnn/a0;->h:Lnn/u;

    iput-object v0, p0, Lnn/z;->b:Lnn/u;

    .line 8
    iget v0, p1, Lnn/a0;->i:I

    iput v0, p0, Lnn/z;->c:I

    .line 9
    iget-object v0, p1, Lnn/a0;->j:Ljava/lang/String;

    iput-object v0, p0, Lnn/z;->d:Ljava/lang/String;

    .line 10
    iget-object v0, p1, Lnn/a0;->k:Lnn/n;

    iput-object v0, p0, Lnn/z;->e:Lnn/n;

    .line 11
    iget-object v0, p1, Lnn/a0;->l:Lnn/o;

    invoke-virtual {v0}, Lnn/o;->e()Lc4/c;

    move-result-object v0

    iput-object v0, p0, Lnn/z;->f:Lc4/c;

    .line 12
    iget-object v0, p1, Lnn/a0;->m:Lnn/c0;

    iput-object v0, p0, Lnn/z;->g:Lnn/c0;

    .line 13
    iget-object v0, p1, Lnn/a0;->n:Lnn/a0;

    iput-object v0, p0, Lnn/z;->h:Lnn/a0;

    .line 14
    iget-object v0, p1, Lnn/a0;->o:Lnn/a0;

    iput-object v0, p0, Lnn/z;->i:Lnn/a0;

    .line 15
    iget-object v0, p1, Lnn/a0;->p:Lnn/a0;

    iput-object v0, p0, Lnn/z;->j:Lnn/a0;

    .line 16
    iget-wide v0, p1, Lnn/a0;->q:J

    iput-wide v0, p0, Lnn/z;->k:J

    .line 17
    iget-wide v0, p1, Lnn/a0;->r:J

    iput-wide v0, p0, Lnn/z;->l:J

    return-void
.end method

.method public static b(Ljava/lang/String;Lnn/a0;)V
    .locals 1

    iget-object v0, p1, Lnn/a0;->m:Lnn/c0;

    if-nez v0, :cond_3

    iget-object v0, p1, Lnn/a0;->n:Lnn/a0;

    if-nez v0, :cond_2

    iget-object v0, p1, Lnn/a0;->o:Lnn/a0;

    if-nez v0, :cond_1

    iget-object p1, p1, Lnn/a0;->p:Lnn/a0;

    if-nez p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, ".priorResponse != null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, ".cacheResponse != null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, ".networkResponse != null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, ".body != null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a()Lnn/a0;
    .locals 3

    iget-object v0, p0, Lnn/z;->a:Lnn/y;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lnn/z;->b:Lnn/u;

    if-eqz v0, :cond_2

    iget v0, p0, Lnn/z;->c:I

    if-ltz v0, :cond_1

    iget-object v0, p0, Lnn/z;->d:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v0, Lnn/a0;

    invoke-direct {v0, p0}, Lnn/a0;-><init>(Lnn/z;)V

    return-object v0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "message == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "code < 0: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lnn/z;->c:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "protocol == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "request == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
