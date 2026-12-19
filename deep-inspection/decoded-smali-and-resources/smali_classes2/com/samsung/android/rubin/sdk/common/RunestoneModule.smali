.class public final Lcom/samsung/android/rubin/sdk/common/RunestoneModule;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final clazz:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private final version:Lcom/samsung/android/rubin/sdk/common/AppVersion;


# direct methods
.method public constructor <init>(Ljava/lang/Class;Lcom/samsung/android/rubin/sdk/common/AppVersion;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/samsung/android/rubin/sdk/common/AppVersion;",
            ")V"
        }
    .end annotation

    const-string v0, "clazz"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "version"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->clazz:Ljava/lang/Class;

    iput-object p2, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->version:Lcom/samsung/android/rubin/sdk/common/AppVersion;

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/rubin/sdk/common/RunestoneModule;Ljava/lang/Class;Lcom/samsung/android/rubin/sdk/common/AppVersion;ILjava/lang/Object;)Lcom/samsung/android/rubin/sdk/common/RunestoneModule;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->clazz:Ljava/lang/Class;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->version:Lcom/samsung/android/rubin/sdk/common/AppVersion;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->copy(Ljava/lang/Class;Lcom/samsung/android/rubin/sdk/common/AppVersion;)Lcom/samsung/android/rubin/sdk/common/RunestoneModule;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Class;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->clazz:Ljava/lang/Class;

    return-object p0
.end method

.method public final component2()Lcom/samsung/android/rubin/sdk/common/AppVersion;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->version:Lcom/samsung/android/rubin/sdk/common/AppVersion;

    return-object p0
.end method

.method public final copy(Ljava/lang/Class;Lcom/samsung/android/rubin/sdk/common/AppVersion;)Lcom/samsung/android/rubin/sdk/common/RunestoneModule;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/samsung/android/rubin/sdk/common/AppVersion;",
            ")",
            "Lcom/samsung/android/rubin/sdk/common/RunestoneModule;"
        }
    .end annotation

    const-string p0, "clazz"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "version"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;-><init>(Ljava/lang/Class;Lcom/samsung/android/rubin/sdk/common/AppVersion;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->clazz:Ljava/lang/Class;

    iget-object v3, p1, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->clazz:Ljava/lang/Class;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->version:Lcom/samsung/android/rubin/sdk/common/AppVersion;

    iget-object p1, p1, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->version:Lcom/samsung/android/rubin/sdk/common/AppVersion;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getClazz()Ljava/lang/Class;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->clazz:Ljava/lang/Class;

    return-object p0
.end method

.method public final getVersion()Lcom/samsung/android/rubin/sdk/common/AppVersion;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->version:Lcom/samsung/android/rubin/sdk/common/AppVersion;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->clazz:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->version:Lcom/samsung/android/rubin/sdk/common/AppVersion;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RunestoneModule(clazz="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->clazz:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/common/RunestoneModule;->version:Lcom/samsung/android/rubin/sdk/common/AppVersion;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
