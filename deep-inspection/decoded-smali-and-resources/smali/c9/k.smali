.class public final Lc9/k;
.super Lc9/i0;
.source "SourceFile"


# instance fields
.field public m:Ljava/lang/String;

.field public n:Ljava/lang/String;

.field public o:Ljava/lang/String;

.field public p:Ljava/lang/String;

.field public q:F

.field public r:Ljava/lang/String;

.field public s:Ljava/lang/String;

.field public t:Ljava/lang/String;

.field public u:Ljava/lang/String;

.field public v:Z

.field public final w:Lc9/a;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lc9/i0;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lc9/k;->m:Ljava/lang/String;

    iput-object v0, p0, Lc9/k;->n:Ljava/lang/String;

    iput-object v0, p0, Lc9/k;->o:Ljava/lang/String;

    iput-object v0, p0, Lc9/k;->p:Ljava/lang/String;

    iput-object v0, p0, Lc9/k;->r:Ljava/lang/String;

    iput-object v0, p0, Lc9/k;->s:Ljava/lang/String;

    iput-object v0, p0, Lc9/k;->t:Ljava/lang/String;

    iput-object v0, p0, Lc9/k;->u:Ljava/lang/String;

    new-instance v0, Lc9/a;

    invoke-direct {v0}, Lc9/a;-><init>()V

    iput-object v0, p0, Lc9/k;->w:Lc9/a;

    return-void
.end method


# virtual methods
.method public final k()Lc9/a;
    .locals 0

    iget-object p0, p0, Lc9/k;->w:Lc9/a;

    return-object p0
.end method

.method public final l()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lc9/k;->o:Ljava/lang/String;

    return-object p0
.end method

.method public final m()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lc9/k;->s:Ljava/lang/String;

    return-object p0
.end method

.method public final n()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lc9/k;->t:Ljava/lang/String;

    return-object p0
.end method

.method public final o()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lc9/k;->r:Ljava/lang/String;

    return-object p0
.end method

.method public final p(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lc9/k;->o:Ljava/lang/String;

    return-void
.end method

.method public final q(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lc9/k;->s:Ljava/lang/String;

    return-void
.end method

.method public final r(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lc9/k;->t:Ljava/lang/String;

    return-void
.end method

.method public final s(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lc9/k;->u:Ljava/lang/String;

    return-void
.end method

.method public final t(Z)V
    .locals 0

    iput-boolean p1, p0, Lc9/k;->v:Z

    return-void
.end method

.method public final u(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lc9/k;->r:Ljava/lang/String;

    return-void
.end method

.method public final v(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lc9/k;->n:Ljava/lang/String;

    return-void
.end method

.method public final w(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lc9/k;->m:Ljava/lang/String;

    return-void
.end method

.method public final x(F)V
    .locals 0

    iput p1, p0, Lc9/k;->q:F

    return-void
.end method

.method public final y(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lc9/k;->p:Ljava/lang/String;

    return-void
.end method
