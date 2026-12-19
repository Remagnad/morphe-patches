.class public final Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/HomeUpDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BackupAndRestoreData"
.end annotation


# instance fields
.field private final enabled:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;->enabled:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;ZILjava/lang/Object;)Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;->enabled:Z

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;->copy(Z)Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;->enabled:Z

    return p0
.end method

.method public final copy(Z)Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;

    invoke-direct {p0, p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;-><init>(Z)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;->enabled:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;->enabled:Z

    if-eq p0, p1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;->enabled:Z

    return p0
.end method

.method public hashCode()I
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;->enabled:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    :cond_0
    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;->enabled:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BackupAndRestoreData(enabled="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
