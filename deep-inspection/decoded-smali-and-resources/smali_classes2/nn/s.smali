.class public final Lnn/s;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lnn/l;

.field public final b:Ljava/util/List;

.field public final c:Ljava/util/List;

.field public final d:Ljava/util/ArrayList;

.field public final e:Ljava/util/ArrayList;

.field public final f:Lr6/c;

.field public final g:Ljava/net/ProxySelector;

.field public final h:Lqh/a;

.field public final i:Ljavax/net/SocketFactory;

.field public final j:Lwn/c;

.field public final k:Lnn/f;

.field public final l:Lqh/a;

.field public final m:Lqh/a;

.field public final n:Lnn/h;

.field public final o:Lqh/a;

.field public final p:Z

.field public final q:Z

.field public r:Z

.field public s:I

.field public final t:I

.field public final u:I

.field public final v:I


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnn/s;->d:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnn/s;->e:Ljava/util/ArrayList;

    new-instance v0, Lnn/l;

    invoke-direct {v0}, Lnn/l;-><init>()V

    iput-object v0, p0, Lnn/s;->a:Lnn/l;

    sget-object v0, Lnn/t;->E:Ljava/util/List;

    iput-object v0, p0, Lnn/s;->b:Ljava/util/List;

    sget-object v0, Lnn/t;->F:Ljava/util/List;

    iput-object v0, p0, Lnn/s;->c:Ljava/util/List;

    sget-object v0, Lqh/a;->l:Lqh/a;

    new-instance v1, Lr6/c;

    const/16 v2, 0xe

    invoke-direct {v1, v2, v0}, Lr6/c;-><init>(ILjava/lang/Object;)V

    iput-object v1, p0, Lnn/s;->f:Lr6/c;

    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    move-result-object v0

    iput-object v0, p0, Lnn/s;->g:Ljava/net/ProxySelector;

    if-nez v0, :cond_0

    new-instance v0, Lvn/a;

    invoke-direct {v0}, Lvn/a;-><init>()V

    iput-object v0, p0, Lnn/s;->g:Ljava/net/ProxySelector;

    :cond_0
    sget-object v0, Lnn/k;->d:Lqh/a;

    iput-object v0, p0, Lnn/s;->h:Lqh/a;

    invoke-static {}, Ljavax/net/SocketFactory;->getDefault()Ljavax/net/SocketFactory;

    move-result-object v0

    iput-object v0, p0, Lnn/s;->i:Ljavax/net/SocketFactory;

    sget-object v0, Lwn/c;->a:Lwn/c;

    iput-object v0, p0, Lnn/s;->j:Lwn/c;

    sget-object v0, Lnn/f;->c:Lnn/f;

    iput-object v0, p0, Lnn/s;->k:Lnn/f;

    sget-object v0, Lnn/b;->c:Lqh/a;

    iput-object v0, p0, Lnn/s;->l:Lqh/a;

    iput-object v0, p0, Lnn/s;->m:Lqh/a;

    new-instance v0, Lnn/h;

    invoke-direct {v0}, Lnn/h;-><init>()V

    iput-object v0, p0, Lnn/s;->n:Lnn/h;

    sget-object v0, Lnn/m;->f:Lqh/a;

    iput-object v0, p0, Lnn/s;->o:Lqh/a;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lnn/s;->p:Z

    iput-boolean v0, p0, Lnn/s;->q:Z

    iput-boolean v0, p0, Lnn/s;->r:Z

    const/4 v0, 0x0

    iput v0, p0, Lnn/s;->s:I

    const/16 v0, 0x2710

    iput v0, p0, Lnn/s;->t:I

    iput v0, p0, Lnn/s;->u:I

    iput v0, p0, Lnn/s;->v:I

    return-void
.end method
