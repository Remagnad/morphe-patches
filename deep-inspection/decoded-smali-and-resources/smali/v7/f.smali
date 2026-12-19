.class public final Lv7/f;
.super Lv7/g;
.source "SourceFile"


# static fields
.field public static final h:Ljava/util/HashMap;


# instance fields
.field public final e:Lw7/c;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lv7/f;->h:Ljava/util/HashMap;

    sget-object v0, Lw7/c;->x:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->A:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->B:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->C:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->D:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->E:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->G:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->F:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->H:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->I:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->J:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->K:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->L:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->M:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->N:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->P:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->O:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    sget-object v0, Lw7/c;->R:Lw7/c;

    invoke-static {v0}, Lv7/f;->d(Lw7/c;)Lv7/f;

    return-void
.end method

.method public constructor <init>(Lw7/c;)V
    .locals 1

    invoke-direct {p0}, Lv7/g;-><init>()V

    if-eqz p1, :cond_1

    sget-object v0, Lw7/c;->v:Lw7/c;

    if-eq p1, v0, :cond_0

    iput-object p1, p0, Lv7/f;->e:Lw7/c;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "KNOWN_NULL is not representable"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "type == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static d(Lw7/c;)Lv7/f;
    .locals 2

    sget-object v0, Lv7/f;->h:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv7/f;

    if-nez v1, :cond_0

    new-instance v1, Lv7/f;

    invoke-direct {v1, p0}, Lv7/f;-><init>(Lw7/c;)V

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lv7/f;->e:Lw7/c;

    invoke-virtual {p0}, Lw7/c;->a()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final c(Lv7/a;)I
    .locals 0

    iget-object p0, p0, Lv7/f;->e:Lw7/c;

    iget-object p0, p0, Lw7/c;->e:Ljava/lang/String;

    check-cast p1, Lv7/f;

    iget-object p1, p1, Lv7/f;->e:Lw7/c;

    iget-object p1, p1, Lw7/c;->e:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Lv7/f;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, Lv7/f;

    iget-object p1, p1, Lv7/f;->e:Lw7/c;

    iget-object p0, p0, Lv7/f;->e:Lw7/c;

    if-ne p0, p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public final hashCode()I
    .locals 0

    iget-object p0, p0, Lv7/f;->e:Lw7/c;

    invoke-virtual {p0}, Lw7/c;->hashCode()I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "type{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lv7/f;->a()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
