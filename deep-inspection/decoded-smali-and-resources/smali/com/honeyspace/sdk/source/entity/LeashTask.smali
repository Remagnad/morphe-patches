.class public final Lcom/honeyspace/sdk/source/entity/LeashTask;
.super Lcom/honeyspace/sdk/source/entity/TaskViewEvent;
.source "SourceFile"


# instance fields
.field private final animationProgress:F

.field private final canHidden:Z

.field private final cornerRadius:F

.field private final fullScreenProgress:F

.field private final targetRect:Landroid/graphics/Rect;

.field private final targetView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;FLandroid/graphics/Rect;FFZ)V
    .locals 1

    const-string v0, "targetRect"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/TaskViewEvent;-><init>(Lkotlin/jvm/internal/f;)V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetView:Landroid/view/View;

    .line 4
    iput p2, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->cornerRadius:F

    .line 5
    iput-object p3, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetRect:Landroid/graphics/Rect;

    .line 6
    iput p4, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->animationProgress:F

    .line 7
    iput p5, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->fullScreenProgress:F

    .line 8
    iput-boolean p6, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->canHidden:Z

    return-void
.end method

.method public synthetic constructor <init>(Landroid/view/View;FLandroid/graphics/Rect;FFZILkotlin/jvm/internal/f;)V
    .locals 7

    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_0

    const/4 p6, 0x0

    :cond_0
    move v6, p6

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    .line 1
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/sdk/source/entity/LeashTask;-><init>(Landroid/view/View;FLandroid/graphics/Rect;FFZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/LeashTask;Landroid/view/View;FLandroid/graphics/Rect;FFZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/LeashTask;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetView:Landroid/view/View;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->cornerRadius:F

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetRect:Landroid/graphics/Rect;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->animationProgress:F

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->fullScreenProgress:F

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-boolean p6, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->canHidden:Z

    :cond_5
    move v3, p6

    move-object p2, p0

    move-object p3, p1

    move p4, p8

    move-object p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/sdk/source/entity/LeashTask;->copy(Landroid/view/View;FLandroid/graphics/Rect;FFZ)Lcom/honeyspace/sdk/source/entity/LeashTask;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetView:Landroid/view/View;

    return-object p0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->cornerRadius:F

    return p0
.end method

.method public final component3()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final component4()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->animationProgress:F

    return p0
.end method

.method public final component5()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->fullScreenProgress:F

    return p0
.end method

.method public final component6()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->canHidden:Z

    return p0
.end method

.method public final copy(Landroid/view/View;FLandroid/graphics/Rect;FFZ)Lcom/honeyspace/sdk/source/entity/LeashTask;
    .locals 7

    const-string p0, "targetRect"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/LeashTask;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/sdk/source/entity/LeashTask;-><init>(Landroid/view/View;FLandroid/graphics/Rect;FFZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/LeashTask;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/LeashTask;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetView:Landroid/view/View;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetView:Landroid/view/View;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->cornerRadius:F

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/LeashTask;->cornerRadius:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetRect:Landroid/graphics/Rect;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetRect:Landroid/graphics/Rect;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->animationProgress:F

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/LeashTask;->animationProgress:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->fullScreenProgress:F

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/LeashTask;->fullScreenProgress:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->canHidden:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/entity/LeashTask;->canHidden:Z

    if-eq p0, p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAnimationProgress()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->animationProgress:F

    return p0
.end method

.method public final getCanHidden()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->canHidden:Z

    return p0
.end method

.method public final getCornerRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->cornerRadius:F

    return p0
.end method

.method public final getFullScreenProgress()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->fullScreenProgress:F

    return p0
.end method

.method public final getTargetRect()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getTargetView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetView:Landroid/view/View;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetView:Landroid/view/View;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->cornerRadius:F

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->animationProgress:F

    invoke-static {v0, v1, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->fullScreenProgress:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->canHidden:Z

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    :cond_1
    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetView:Landroid/view/View;

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->cornerRadius:F

    iget-object v2, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->targetRect:Landroid/graphics/Rect;

    iget v3, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->animationProgress:F

    iget v4, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->fullScreenProgress:F

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/LeashTask;->canHidden:Z

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "LeashTask(targetView="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", cornerRadius="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", targetRect="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", animationProgress="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", fullScreenProgress="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", canHidden="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
