.class public final Lcom/honeyspace/common/di/HoneySpaceInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private dataParser:Lcom/honeyspace/sdk/source/DefaultLayoutDataSource;

.field private isFirstLoading:Z

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/common/di/HoneySpaceInfo;Ljava/lang/String;ILjava/lang/Object;)Lcom/honeyspace/common/di/HoneySpaceInfo;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->copy(Ljava/lang/String;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;)Lcom/honeyspace/common/di/HoneySpaceInfo;
    .locals 0

    const-string p0, "name"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-direct {p0, p1}, Lcom/honeyspace/common/di/HoneySpaceInfo;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    const-string v0, "null cannot be cast to non-null type com.honeyspace.common.di.HoneySpaceInfo"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object p0, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final getDataParser()Lcom/honeyspace/sdk/source/DefaultLayoutDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->dataParser:Lcom/honeyspace/sdk/source/DefaultLayoutDataSource;

    return-object p0
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public final isDexSpace()Z
    .locals 1

    const-string v0, "Dex"

    iget-object p0, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isEasySpace()Z
    .locals 1

    const-string v0, "Easy"

    iget-object p0, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isFirstLoading()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->isFirstLoading:Z

    return p0
.end method

.method public final isHomeOnlySpace()Z
    .locals 1

    const-string v0, "HomeOnly"

    iget-object p0, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isOneUiSpace()Z
    .locals 1

    const-string v0, "OneUI"

    iget-object p0, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final setDataParser(Lcom/honeyspace/sdk/source/DefaultLayoutDataSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->dataParser:Lcom/honeyspace/sdk/source/DefaultLayoutDataSource;

    return-void
.end method

.method public final setFirstLoading(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->isFirstLoading:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/common/di/HoneySpaceInfo;->name:Ljava/lang/String;

    const-string v0, "HoneySpaceInfo(name="

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
