.class public final Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;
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
    name = "BackgroundDimData"
.end annotation


# instance fields
.field private final color:I

.field private final enabled:Z

.field private final transparency:I


# direct methods
.method public constructor <init>(ZII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->enabled:Z

    iput p2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->color:I

    iput p3, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->transparency:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;ZIIILjava/lang/Object;)Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->enabled:Z

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->color:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->transparency:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->copy(ZII)Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->enabled:Z

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->color:I

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->transparency:I

    return p0
.end method

.method public final copy(ZII)Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;-><init>(ZII)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->enabled:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->enabled:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->color:I

    iget v3, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->color:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->transparency:I

    iget p1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->transparency:I

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getColor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->color:I

    return p0
.end method

.method public final getEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->enabled:Z

    return p0
.end method

.method public final getTransparency()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->transparency:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->enabled:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->color:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->transparency:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->enabled:Z

    iget v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->color:I

    iget p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;->transparency:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "BackgroundDimData(enabled="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", color="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", transparency="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-static {v2, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
