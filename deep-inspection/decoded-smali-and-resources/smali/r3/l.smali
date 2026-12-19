.class public final Lr3/l;
.super Lr3/s;
.source "SourceFile"


# instance fields
.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic h:Ljava/util/ArrayList;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/util/ArrayList;

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/util/ArrayList;

.field public final synthetic m:Lr3/n;


# direct methods
.method public constructor <init>(Lr3/n;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V
    .locals 0

    iput-object p1, p0, Lr3/l;->m:Lr3/n;

    iput-object p2, p0, Lr3/l;->e:Ljava/lang/Object;

    iput-object p3, p0, Lr3/l;->h:Ljava/util/ArrayList;

    const/4 p1, 0x0

    iput-object p1, p0, Lr3/l;->i:Ljava/lang/Object;

    iput-object p1, p0, Lr3/l;->j:Ljava/util/ArrayList;

    iput-object p4, p0, Lr3/l;->k:Ljava/lang/Object;

    iput-object p5, p0, Lr3/l;->l:Ljava/util/ArrayList;

    invoke-direct {p0}, Lr3/s;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Lr3/r;)V
    .locals 0

    invoke-virtual {p1, p0}, Lr3/r;->w(Lr3/q;)V

    return-void
.end method

.method public final e(Lr3/r;)V
    .locals 3

    const/4 p1, 0x0

    iget-object v0, p0, Lr3/l;->m:Lr3/n;

    iget-object v1, p0, Lr3/l;->e:Ljava/lang/Object;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lr3/l;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2, p1}, Lr3/n;->s(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :cond_0
    iget-object v1, p0, Lr3/l;->i:Ljava/lang/Object;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lr3/l;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2, p1}, Lr3/n;->s(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :cond_1
    iget-object v1, p0, Lr3/l;->k:Ljava/lang/Object;

    if-eqz v1, :cond_2

    iget-object p0, p0, Lr3/l;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, p0, p1}, Lr3/n;->s(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :cond_2
    return-void
.end method
