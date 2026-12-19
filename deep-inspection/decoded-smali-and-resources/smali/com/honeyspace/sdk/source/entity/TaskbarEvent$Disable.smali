.class public final Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/TaskbarEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/TaskbarEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Disable"
.end annotation


# instance fields
.field private final animate:Z

.field private final disable1:I

.field private final disable2:I

.field private final displayId:I


# direct methods
.method public constructor <init>(IIIZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->displayId:I

    iput p2, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable1:I

    iput p3, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable2:I

    iput-boolean p4, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->animate:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;IIIZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->displayId:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable1:I

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable2:I

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-boolean p4, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->animate:Z

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->copy(IIIZ)Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->displayId:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable1:I

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable2:I

    return p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->animate:Z

    return p0
.end method

.method public final copy(IIIZ)Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;-><init>(IIIZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->displayId:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->displayId:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable1:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable1:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable2:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable2:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->animate:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->animate:Z

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getAnimate()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->animate:Z

    return p0
.end method

.method public final getDisable1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable1:I

    return p0
.end method

.method public final getDisable2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable2:I

    return p0
.end method

.method public final getDisplayId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->displayId:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->displayId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable1:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable2:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->animate:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    :cond_0
    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->displayId:I

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable1:I

    iget v2, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->disable2:I

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->animate:Z

    const-string v3, "Disable(displayId="

    const-string v4, ", disable1="

    const-string v5, ", disable2="

    invoke-static {v3, v0, v4, v1, v5}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", animate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
