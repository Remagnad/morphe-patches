.class public final Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus$Companion;


# instance fields
.field private final expirationTime:J

.field private final key:Ljava/lang/String;

.field private final status:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->Companion:Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IJ)V
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->key:Ljava/lang/String;

    iput p2, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->status:I

    iput-wide p3, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->expirationTime:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;Ljava/lang/String;IJILjava/lang/Object;)Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->key:Ljava/lang/String;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->status:I

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    iget-wide p3, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->expirationTime:J

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->copy(Ljava/lang/String;IJ)Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->key:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->status:I

    return p0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->expirationTime:J

    return-wide v0
.end method

.method public final copy(Ljava/lang/String;IJ)Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;
    .locals 0

    const-string p0, "key"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;-><init>(Ljava/lang/String;IJ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->key:Ljava/lang/String;

    iget-object v3, p1, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->key:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->status:I

    iget v3, p1, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->status:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->expirationTime:J

    iget-wide p0, p1, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->expirationTime:J

    cmp-long p0, v3, p0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getExpirationTime()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->expirationTime:J

    return-wide v0
.end method

.method public final getKey()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->key:Ljava/lang/String;

    return-object p0
.end method

.method public final getStatus()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->status:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->key:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->status:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->expirationTime:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ContextFenceStatus(key="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", expirationTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceStatus;->expirationTime:J

    const/16 p0, 0x29

    invoke-static {v0, v1, v2, p0}, Li4/e;->j(Ljava/lang/StringBuilder;JC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
