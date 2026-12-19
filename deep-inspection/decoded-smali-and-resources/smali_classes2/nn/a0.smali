.class public final Lnn/a0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final e:Lnn/y;

.field public final h:Lnn/u;

.field public final i:I

.field public final j:Ljava/lang/String;

.field public final k:Lnn/n;

.field public final l:Lnn/o;

.field public final m:Lnn/c0;

.field public final n:Lnn/a0;

.field public final o:Lnn/a0;

.field public final p:Lnn/a0;

.field public final q:J

.field public final r:J


# direct methods
.method public constructor <init>(Lnn/z;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lnn/z;->a:Lnn/y;

    iput-object v0, p0, Lnn/a0;->e:Lnn/y;

    iget-object v0, p1, Lnn/z;->b:Lnn/u;

    iput-object v0, p0, Lnn/a0;->h:Lnn/u;

    iget v0, p1, Lnn/z;->c:I

    iput v0, p0, Lnn/a0;->i:I

    iget-object v0, p1, Lnn/z;->d:Ljava/lang/String;

    iput-object v0, p0, Lnn/a0;->j:Ljava/lang/String;

    iget-object v0, p1, Lnn/z;->e:Lnn/n;

    iput-object v0, p0, Lnn/a0;->k:Lnn/n;

    iget-object v0, p1, Lnn/z;->f:Lc4/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lnn/o;

    invoke-direct {v1, v0}, Lnn/o;-><init>(Lc4/c;)V

    iput-object v1, p0, Lnn/a0;->l:Lnn/o;

    iget-object v0, p1, Lnn/z;->g:Lnn/c0;

    iput-object v0, p0, Lnn/a0;->m:Lnn/c0;

    iget-object v0, p1, Lnn/z;->h:Lnn/a0;

    iput-object v0, p0, Lnn/a0;->n:Lnn/a0;

    iget-object v0, p1, Lnn/z;->i:Lnn/a0;

    iput-object v0, p0, Lnn/a0;->o:Lnn/a0;

    iget-object v0, p1, Lnn/z;->j:Lnn/a0;

    iput-object v0, p0, Lnn/a0;->p:Lnn/a0;

    iget-wide v0, p1, Lnn/z;->k:J

    iput-wide v0, p0, Lnn/a0;->q:J

    iget-wide v0, p1, Lnn/z;->l:J

    iput-wide v0, p0, Lnn/a0;->r:J

    return-void
.end method


# virtual methods
.method public final N(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lnn/a0;->l:Lnn/o;

    invoke-virtual {p0, p1}, Lnn/o;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final close()V
    .locals 1

    iget-object p0, p0, Lnn/a0;->m:Lnn/c0;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lnn/c0;->close()V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "response is not eligible for a body and must not be closed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Response{protocol="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnn/a0;->h:Lnn/u;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lnn/a0;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", message="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnn/a0;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lnn/a0;->e:Lnn/y;

    iget-object p0, p0, Lnn/y;->a:Lnn/p;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
