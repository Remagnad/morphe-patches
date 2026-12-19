.class public final Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;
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
    name = "FinderAccessData"
.end annotation


# instance fields
.field private final inApps:Z

.field private final inHome:Z

.field private final showNotification:Z


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;-><init>(ZZZILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(ZZZ)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inHome:Z

    .line 4
    iput-boolean p2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inApps:Z

    .line 5
    iput-boolean p3, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->showNotification:Z

    return-void
.end method

.method public synthetic constructor <init>(ZZZILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p5, p4, 0x1

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move p1, v0

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    move p2, v0

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    move p3, v0

    .line 6
    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;-><init>(ZZZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;ZZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inHome:Z

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-boolean p2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inApps:Z

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->showNotification:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->copy(ZZZ)Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inHome:Z

    return p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inApps:Z

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->showNotification:Z

    return p0
.end method

.method public final copy(ZZZ)Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;-><init>(ZZZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inHome:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inHome:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inApps:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inApps:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->showNotification:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->showNotification:Z

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getInApps()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inApps:Z

    return p0
.end method

.method public final getInHome()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inHome:Z

    return p0
.end method

.method public final getShowNotification()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->showNotification:Z

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inHome:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inApps:Z

    if-eqz v2, :cond_1

    move v2, v1

    :cond_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->showNotification:Z

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    move v1, p0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inHome:Z

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->inApps:Z

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->showNotification:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "FinderAccessData(inHome="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", inApps="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", showNotification="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-static {v2, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
