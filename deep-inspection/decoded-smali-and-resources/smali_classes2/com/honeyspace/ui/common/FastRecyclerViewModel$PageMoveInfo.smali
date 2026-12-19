.class public final Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/FastRecyclerViewModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PageMoveInfo"
.end annotation


# instance fields
.field private final animationDuration:I

.field private final pageRank:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->pageRank:I

    .line 3
    iput p2, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->animationDuration:I

    return-void
.end method

.method public synthetic constructor <init>(IIILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 4
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;-><init>(II)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;IIILjava/lang/Object;)Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->pageRank:I

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget p2, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->animationDuration:I

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->copy(II)Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->pageRank:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->animationDuration:I

    return p0
.end method

.method public final copy(II)Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;
    .locals 0

    new-instance p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;-><init>(II)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->pageRank:I

    iget v3, p1, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->pageRank:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->animationDuration:I

    iget p1, p1, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->animationDuration:I

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getAnimationDuration()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->animationDuration:I

    return p0
.end method

.method public final getPageRank()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->pageRank:I

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->pageRank:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->animationDuration:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->pageRank:I

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;->animationDuration:I

    const-string v1, "PageMoveInfo(pageRank="

    const-string v2, ", animationDuration="

    const-string v3, ")"

    invoke-static {v1, v0, v2, p0, v3}, Landroid/support/v4/media/e;->n(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
