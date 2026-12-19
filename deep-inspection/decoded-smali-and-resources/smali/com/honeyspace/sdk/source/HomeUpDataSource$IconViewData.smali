.class public final Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;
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
    name = "IconViewData"
.end annotation


# instance fields
.field private final hideLabel:Z

.field private final showAppsLabel:Z

.field private final showHomeLabel:Z

.field private final sizeScale:F


# direct methods
.method public constructor <init>()V
    .locals 7

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xf

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;-><init>(ZFZZILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(ZFZZ)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->hideLabel:Z

    .line 4
    iput p2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->sizeScale:F

    .line 5
    iput-boolean p3, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showHomeLabel:Z

    .line 6
    iput-boolean p4, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showAppsLabel:Z

    return-void
.end method

.method public synthetic constructor <init>(ZFZZILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    const/4 p1, 0x0

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    const/high16 p2, 0x3f800000    # 1.0f

    :cond_1
    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x1

    if-eqz p6, :cond_2

    move p3, v0

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    move p4, v0

    .line 7
    :cond_3
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;-><init>(ZFZZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;ZFZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->hideLabel:Z

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->sizeScale:F

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showHomeLabel:Z

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-boolean p4, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showAppsLabel:Z

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->copy(ZFZZ)Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->hideLabel:Z

    return p0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->sizeScale:F

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showHomeLabel:Z

    return p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showAppsLabel:Z

    return p0
.end method

.method public final copy(ZFZZ)Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;-><init>(ZFZZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->hideLabel:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->hideLabel:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->sizeScale:F

    iget v3, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->sizeScale:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showHomeLabel:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showHomeLabel:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showAppsLabel:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showAppsLabel:Z

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getHideLabel()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->hideLabel:Z

    return p0
.end method

.method public final getShowAppsLabel()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showAppsLabel:Z

    return p0
.end method

.method public final getShowHomeLabel()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showHomeLabel:Z

    return p0
.end method

.method public final getSizeScale()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->sizeScale:F

    return p0
.end method

.method public hashCode()I
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->hideLabel:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->sizeScale:F

    const/16 v3, 0x1f

    invoke-static {v2, v0, v3}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget-boolean v2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showHomeLabel:Z

    if-eqz v2, :cond_1

    move v2, v1

    :cond_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showAppsLabel:Z

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    move v1, p0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->hideLabel:Z

    iget v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->sizeScale:F

    iget-boolean v2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showHomeLabel:Z

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->showAppsLabel:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "IconViewData(hideLabel="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", sizeScale="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", showHomeLabel="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", showAppsLabel="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
