.class public final Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final iconView:Landroid/view/View;

.field private final isStart:Z

.field private final sender:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;


# direct methods
.method public constructor <init>(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;Landroid/view/View;)V
    .locals 1

    const-string v0, "sender"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->isStart:Z

    .line 3
    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->sender:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    .line 4
    iput-object p3, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->iconView:Landroid/view/View;

    return-void
.end method

.method public synthetic constructor <init>(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;Landroid/view/View;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    .line 5
    sget-object p2, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->OHTER:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 6
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;-><init>(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;Landroid/view/View;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->isStart:Z

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->sender:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->iconView:Landroid/view/View;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->copy(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;Landroid/view/View;)Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->isStart:Z

    return p0
.end method

.method public final component2()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->sender:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    return-object p0
.end method

.method public final component3()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->iconView:Landroid/view/View;

    return-object p0
.end method

.method public final copy(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;Landroid/view/View;)Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;
    .locals 0

    const-string p0, "sender"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;-><init>(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;Landroid/view/View;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->isStart:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->isStart:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->sender:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->sender:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->iconView:Landroid/view/View;

    iget-object p1, p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->iconView:Landroid/view/View;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getIconView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->iconView:Landroid/view/View;

    return-object p0
.end method

.method public final getSender()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->sender:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->isStart:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->sender:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->iconView:Landroid/view/View;

    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_0
    add-int/2addr v1, p0

    return v1
.end method

.method public final isStart()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->isStart:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->isStart:Z

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->sender:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->iconView:Landroid/view/View;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AccessibilityMoveItemData(isStart="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", sender="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", iconView="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
