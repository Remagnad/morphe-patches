.class public final Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final moreButtonVisible:Z

.field private final runningCount:I

.field private final totalCount:I


# direct methods
.method public constructor <init>(IIZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->runningCount:I

    iput p2, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->totalCount:I

    iput-boolean p3, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->moreButtonVisible:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;IIZILjava/lang/Object;)Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->runningCount:I

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->totalCount:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->moreButtonVisible:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->copy(IIZ)Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->runningCount:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->totalCount:I

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->moreButtonVisible:Z

    return p0
.end method

.method public final copy(IIZ)Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;
    .locals 0

    new-instance p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;-><init>(IIZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;

    iget v1, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->runningCount:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->runningCount:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->totalCount:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->totalCount:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->moreButtonVisible:Z

    iget-boolean p1, p1, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->moreButtonVisible:Z

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getMoreButtonVisible()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->moreButtonVisible:Z

    return p0
.end method

.method public final getRunningCount()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->runningCount:I

    return p0
.end method

.method public final getTotalCount()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->totalCount:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->runningCount:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->totalCount:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->moreButtonVisible:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    :cond_0
    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget v0, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->runningCount:I

    iget v1, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->totalCount:I

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->moreButtonVisible:Z

    const-string v2, "LayoutAdjustInfo(runningCount="

    const-string v3, ", totalCount="

    const-string v4, ", moreButtonVisible="

    invoke-static {v2, v0, v3, v1, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
