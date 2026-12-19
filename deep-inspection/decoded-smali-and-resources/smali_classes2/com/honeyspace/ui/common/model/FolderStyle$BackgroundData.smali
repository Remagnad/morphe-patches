.class final Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/model/FolderStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BackgroundData"
.end annotation


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field private color:I


# direct methods
.method public constructor <init>(ILandroid/graphics/Bitmap;)V
    .locals 1

    const-string v0, "bitmap"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->color:I

    iput-object p2, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;ILandroid/graphics/Bitmap;ILjava/lang/Object;)Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->color:I

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->bitmap:Landroid/graphics/Bitmap;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->copy(ILandroid/graphics/Bitmap;)Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->color:I

    return p0
.end method

.method public final component2()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->bitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final copy(ILandroid/graphics/Bitmap;)Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;
    .locals 0

    const-string p0, "bitmap"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;-><init>(ILandroid/graphics/Bitmap;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;

    iget v1, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->color:I

    iget v3, p1, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->color:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->bitmap:Landroid/graphics/Bitmap;

    iget-object p1, p1, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getBitmap()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->bitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final getColor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->color:I

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->color:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final setColor(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->color:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->color:I

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/FolderStyle$BackgroundData;->bitmap:Landroid/graphics/Bitmap;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "BackgroundData(color="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", bitmap="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
