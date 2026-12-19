.class public abstract Landroidx/datastore/preferences/protobuf/w;
.super Landroidx/datastore/preferences/protobuf/a;
.source "SourceFile"


# instance fields
.field public final e:Landroidx/datastore/preferences/protobuf/z;

.field public h:Landroidx/datastore/preferences/protobuf/z;

.field public i:Z


# direct methods
.method public constructor <init>(Landroidx/datastore/preferences/protobuf/z;)V
    .locals 1

    invoke-direct {p0}, Landroidx/datastore/preferences/protobuf/a;-><init>()V

    iput-object p1, p0, Landroidx/datastore/preferences/protobuf/w;->e:Landroidx/datastore/preferences/protobuf/z;

    sget-object v0, Landroidx/datastore/preferences/protobuf/y;->j:Landroidx/datastore/preferences/protobuf/y;

    invoke-virtual {p1, v0}, Landroidx/datastore/preferences/protobuf/z;->d(Landroidx/datastore/preferences/protobuf/y;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/datastore/preferences/protobuf/z;

    iput-object p1, p0, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/datastore/preferences/protobuf/w;->i:Z

    return-void
.end method

.method public static d(Landroidx/datastore/preferences/protobuf/z;Landroidx/datastore/preferences/protobuf/z;)V
    .locals 2

    sget-object v0, Landroidx/datastore/preferences/protobuf/z0;->c:Landroidx/datastore/preferences/protobuf/z0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/datastore/preferences/protobuf/z0;->a(Ljava/lang/Class;)Landroidx/datastore/preferences/protobuf/d1;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroidx/datastore/preferences/protobuf/d1;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a()Landroidx/datastore/preferences/protobuf/z;
    .locals 1

    invoke-virtual {p0}, Landroidx/datastore/preferences/protobuf/w;->b()Landroidx/datastore/preferences/protobuf/z;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/datastore/preferences/protobuf/z;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Landroidx/datastore/preferences/protobuf/k1;

    invoke-direct {p0}, Landroidx/datastore/preferences/protobuf/k1;-><init>()V

    throw p0
.end method

.method public final b()Landroidx/datastore/preferences/protobuf/z;
    .locals 3

    iget-boolean v0, p0, Landroidx/datastore/preferences/protobuf/w;->i:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    return-object p0

    :cond_0
    iget-object v0, p0, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Landroidx/datastore/preferences/protobuf/z0;->c:Landroidx/datastore/preferences/protobuf/z0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/datastore/preferences/protobuf/z0;->a(Ljava/lang/Class;)Landroidx/datastore/preferences/protobuf/d1;

    move-result-object v1

    invoke-interface {v1, v0}, Landroidx/datastore/preferences/protobuf/d1;->d(Ljava/lang/Object;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/datastore/preferences/protobuf/w;->i:Z

    iget-object p0, p0, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    return-object p0
.end method

.method public final c()V
    .locals 2

    iget-boolean v0, p0, Landroidx/datastore/preferences/protobuf/w;->i:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    sget-object v1, Landroidx/datastore/preferences/protobuf/y;->j:Landroidx/datastore/preferences/protobuf/y;

    invoke-virtual {v0, v1}, Landroidx/datastore/preferences/protobuf/z;->d(Landroidx/datastore/preferences/protobuf/y;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/datastore/preferences/protobuf/z;

    iget-object v1, p0, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    invoke-static {v0, v1}, Landroidx/datastore/preferences/protobuf/w;->d(Landroidx/datastore/preferences/protobuf/z;Landroidx/datastore/preferences/protobuf/z;)V

    iput-object v0, p0, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/datastore/preferences/protobuf/w;->i:Z

    :cond_0
    return-void
.end method

.method public final clone()Ljava/lang/Object;
    .locals 2

    sget-object v0, Landroidx/datastore/preferences/protobuf/y;->k:Landroidx/datastore/preferences/protobuf/y;

    iget-object v1, p0, Landroidx/datastore/preferences/protobuf/w;->e:Landroidx/datastore/preferences/protobuf/z;

    invoke-virtual {v1, v0}, Landroidx/datastore/preferences/protobuf/z;->d(Landroidx/datastore/preferences/protobuf/y;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/datastore/preferences/protobuf/w;

    invoke-virtual {p0}, Landroidx/datastore/preferences/protobuf/w;->b()Landroidx/datastore/preferences/protobuf/z;

    move-result-object p0

    invoke-virtual {v0}, Landroidx/datastore/preferences/protobuf/w;->c()V

    iget-object v1, v0, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    invoke-static {v1, p0}, Landroidx/datastore/preferences/protobuf/w;->d(Landroidx/datastore/preferences/protobuf/z;Landroidx/datastore/preferences/protobuf/z;)V

    return-object v0
.end method
