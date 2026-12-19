.class public final Lcom/honeyspace/ui/common/iconview/FolderIconInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final icon:Ljava/lang/Object;

.field private final needToShowGrayIcon:Z

.field private final needToShowRestoredIcon:Z

.field private final position:Landroid/graphics/Point;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/graphics/Point;ZZ)V
    .locals 1

    const-string v0, "position"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->icon:Ljava/lang/Object;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->position:Landroid/graphics/Point;

    iput-boolean p3, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowGrayIcon:Z

    iput-boolean p4, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowRestoredIcon:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/iconview/FolderIconInfo;Ljava/lang/Object;Landroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/ui/common/iconview/FolderIconInfo;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->icon:Ljava/lang/Object;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->position:Landroid/graphics/Point;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowGrayIcon:Z

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-boolean p4, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowRestoredIcon:Z

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->copy(Ljava/lang/Object;Landroid/graphics/Point;ZZ)Lcom/honeyspace/ui/common/iconview/FolderIconInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->icon:Ljava/lang/Object;

    return-object p0
.end method

.method public final component2()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->position:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowGrayIcon:Z

    return p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowRestoredIcon:Z

    return p0
.end method

.method public final copy(Ljava/lang/Object;Landroid/graphics/Point;ZZ)Lcom/honeyspace/ui/common/iconview/FolderIconInfo;
    .locals 0

    const-string p0, "position"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;-><init>(Ljava/lang/Object;Landroid/graphics/Point;ZZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->icon:Ljava/lang/Object;

    iget-object v3, p1, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->icon:Ljava/lang/Object;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->position:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->position:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowGrayIcon:Z

    iget-boolean v3, p1, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowGrayIcon:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-boolean p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowRestoredIcon:Z

    iget-boolean p1, p1, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowRestoredIcon:Z

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getIcon()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->icon:Ljava/lang/Object;

    return-object p0
.end method

.method public final getNeedToShowGrayIcon()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowGrayIcon:Z

    return p0
.end method

.method public final getNeedToShowRestoredIcon()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowRestoredIcon:Z

    return p0
.end method

.method public final getPosition()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->position:Landroid/graphics/Point;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->icon:Ljava/lang/Object;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->position:Landroid/graphics/Point;

    invoke-virtual {v1}, Landroid/graphics/Point;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowGrayIcon:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    move v0, v2

    :cond_1
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowRestoredIcon:Z

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v2, p0

    :goto_1
    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->icon:Ljava/lang/Object;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->position:Landroid/graphics/Point;

    iget-boolean v2, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowGrayIcon:Z

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;->needToShowRestoredIcon:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "FolderIconInfo(icon="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", position="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", needToShowGrayIcon="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", needToShowRestoredIcon="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
