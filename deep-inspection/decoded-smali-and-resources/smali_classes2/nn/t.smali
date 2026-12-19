.class public final Lnn/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field public static final E:Ljava/util/List;

.field public static final F:Ljava/util/List;


# instance fields
.field public final A:I

.field public final B:I

.field public final C:I

.field public final D:I

.field public final e:Lnn/l;

.field public final h:Ljava/util/List;

.field public final i:Ljava/util/List;

.field public final j:Ljava/util/List;

.field public final k:Ljava/util/List;

.field public final l:Lr6/c;

.field public final m:Ljava/net/ProxySelector;

.field public final n:Lqh/a;

.field public final o:Ljavax/net/SocketFactory;

.field public final p:Ljavax/net/ssl/SSLSocketFactory;

.field public final q:Lxn/s;

.field public final r:Lwn/c;

.field public final s:Lnn/f;

.field public final t:Lqh/a;

.field public final u:Lqh/a;

.field public final v:Lnn/h;

.field public final w:Lqh/a;

.field public final x:Z

.field public final y:Z

.field public final z:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x2

    new-array v1, v0, [Lnn/u;

    sget-object v2, Lnn/u;->k:Lnn/u;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lnn/u;->i:Lnn/u;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    invoke-static {v1}, Lon/c;->n([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lnn/t;->E:Ljava/util/List;

    new-array v0, v0, [Lnn/i;

    sget-object v1, Lnn/i;->e:Lnn/i;

    aput-object v1, v0, v3

    sget-object v1, Lnn/i;->f:Lnn/i;

    aput-object v1, v0, v4

    invoke-static {v0}, Lon/c;->n([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lnn/t;->F:Ljava/util/List;

    new-instance v0, Lqh/a;

    invoke-direct {v0}, Lqh/a;-><init>()V

    sput-object v0, Lqh/a;->h:Lqh/a;

    return-void
.end method

.method public constructor <init>(Lnn/s;)V
    .locals 8

    const-string v0, "No System TLS"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p1, Lnn/s;->a:Lnn/l;

    iput-object v1, p0, Lnn/t;->e:Lnn/l;

    iget-object v1, p1, Lnn/s;->b:Ljava/util/List;

    iput-object v1, p0, Lnn/t;->h:Ljava/util/List;

    iget-object v1, p1, Lnn/s;->c:Ljava/util/List;

    iput-object v1, p0, Lnn/t;->i:Ljava/util/List;

    iget-object v2, p1, Lnn/s;->d:Ljava/util/ArrayList;

    invoke-static {v2}, Lon/c;->m(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lnn/t;->j:Ljava/util/List;

    iget-object v2, p1, Lnn/s;->e:Ljava/util/ArrayList;

    invoke-static {v2}, Lon/c;->m(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lnn/t;->k:Ljava/util/List;

    iget-object v2, p1, Lnn/s;->f:Lr6/c;

    iput-object v2, p0, Lnn/t;->l:Lr6/c;

    iget-object v2, p1, Lnn/s;->g:Ljava/net/ProxySelector;

    iput-object v2, p0, Lnn/t;->m:Ljava/net/ProxySelector;

    iget-object v2, p1, Lnn/s;->h:Lqh/a;

    iput-object v2, p0, Lnn/t;->n:Lqh/a;

    iget-object v2, p1, Lnn/s;->i:Ljavax/net/SocketFactory;

    iput-object v2, p0, Lnn/t;->o:Ljavax/net/SocketFactory;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lnn/i;

    if-nez v3, :cond_1

    iget-boolean v3, v4, Lnn/i;->a:Z

    if-eqz v3, :cond_0

    :cond_1
    move v3, v5

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    if-nez v3, :cond_3

    iput-object v1, p0, Lnn/t;->p:Ljavax/net/ssl/SSLSocketFactory;

    iput-object v1, p0, Lnn/t;->q:Lxn/s;

    goto :goto_1

    :cond_3
    const-string v3, "Unexpected default trust managers:"

    :try_start_0
    invoke-static {}, Ljavax/net/ssl/TrustManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    invoke-virtual {v4}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object v4

    array-length v6, v4

    if-ne v6, v5, :cond_8

    aget-object v6, v4, v2

    instance-of v7, v6, Ljavax/net/ssl/X509TrustManager;

    if-eqz v7, :cond_8

    check-cast v6, Ljavax/net/ssl/X509TrustManager;
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    sget-object v3, Lun/h;->a:Lun/h;

    invoke-virtual {v3}, Lun/h;->h()Ljavax/net/ssl/SSLContext;

    move-result-object v4

    new-array v5, v5, [Ljavax/net/ssl/TrustManager;

    aput-object v6, v5, v2

    invoke-virtual {v4, v1, v5, v1}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    invoke-virtual {v4}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0
    :try_end_1
    .catch Ljava/security/GeneralSecurityException; {:try_start_1 .. :try_end_1} :catch_0

    iput-object v0, p0, Lnn/t;->p:Ljavax/net/ssl/SSLSocketFactory;

    invoke-virtual {v3, v6}, Lun/h;->c(Ljavax/net/ssl/X509TrustManager;)Lxn/s;

    move-result-object v0

    iput-object v0, p0, Lnn/t;->q:Lxn/s;

    :goto_1
    iget-object v0, p0, Lnn/t;->p:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz v0, :cond_4

    sget-object v2, Lun/h;->a:Lun/h;

    invoke-virtual {v2, v0}, Lun/h;->e(Ljavax/net/ssl/SSLSocketFactory;)V

    :cond_4
    iget-object v0, p1, Lnn/s;->j:Lwn/c;

    iput-object v0, p0, Lnn/t;->r:Lwn/c;

    iget-object v0, p0, Lnn/t;->q:Lxn/s;

    iget-object v2, p1, Lnn/s;->k:Lnn/f;

    iget-object v3, v2, Lnn/f;->b:Lxn/s;

    invoke-static {v3, v0}, Lon/c;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_2

    :cond_5
    new-instance v3, Lnn/f;

    iget-object v2, v2, Lnn/f;->a:Ljava/util/Set;

    invoke-direct {v3, v2, v0}, Lnn/f;-><init>(Ljava/util/Set;Lxn/s;)V

    move-object v2, v3

    :goto_2
    iput-object v2, p0, Lnn/t;->s:Lnn/f;

    iget-object v0, p1, Lnn/s;->l:Lqh/a;

    iput-object v0, p0, Lnn/t;->t:Lqh/a;

    iget-object v0, p1, Lnn/s;->m:Lqh/a;

    iput-object v0, p0, Lnn/t;->u:Lqh/a;

    iget-object v0, p1, Lnn/s;->n:Lnn/h;

    iput-object v0, p0, Lnn/t;->v:Lnn/h;

    iget-object v0, p1, Lnn/s;->o:Lqh/a;

    iput-object v0, p0, Lnn/t;->w:Lqh/a;

    iget-boolean v0, p1, Lnn/s;->p:Z

    iput-boolean v0, p0, Lnn/t;->x:Z

    iget-boolean v0, p1, Lnn/s;->q:Z

    iput-boolean v0, p0, Lnn/t;->y:Z

    iget-boolean v0, p1, Lnn/s;->r:Z

    iput-boolean v0, p0, Lnn/t;->z:Z

    iget v0, p1, Lnn/s;->s:I

    iput v0, p0, Lnn/t;->A:I

    iget v0, p1, Lnn/s;->t:I

    iput v0, p0, Lnn/t;->B:I

    iget v0, p1, Lnn/s;->u:I

    iput v0, p0, Lnn/t;->C:I

    iget p1, p1, Lnn/s;->v:I

    iput p1, p0, Lnn/t;->D:I

    iget-object p1, p0, Lnn/t;->j:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lnn/t;->k:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    return-void

    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Null network interceptor: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lnn/t;->k:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Null interceptor: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lnn/t;->j:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception p0

    invoke-static {v0, p0}, Lon/c;->a(Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/AssertionError;

    move-result-object p0

    throw p0

    :cond_8
    :try_start_2
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catch Ljava/security/GeneralSecurityException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception p0

    invoke-static {v0, p0}, Lon/c;->a(Ljava/lang/String;Ljava/lang/Exception;)Ljava/lang/AssertionError;

    move-result-object p0

    throw p0
.end method
