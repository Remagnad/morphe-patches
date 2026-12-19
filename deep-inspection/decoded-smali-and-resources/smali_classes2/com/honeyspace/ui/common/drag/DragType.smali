.class public final Lcom/honeyspace/ui/common/drag/DragType;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private dragTriggerType:Lcom/honeyspace/ui/common/drag/DragTriggerType;

.field private final fromElse:Lcom/honeyspace/ui/common/drag/OtherType;

.field private final fromHoney:Lcom/honeyspace/sdk/HoneyType;

.field private final fromId:I

.field private final fromState:Lcom/honeyspace/sdk/HoneyState;


# direct methods
.method public constructor <init>()V
    .locals 8

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1f

    const/4 v7, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;)V
    .locals 1

    const-string v0, "dragTriggerType"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromState:Lcom/honeyspace/sdk/HoneyState;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromHoney:Lcom/honeyspace/sdk/HoneyType;

    .line 5
    iput-object p3, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromElse:Lcom/honeyspace/ui/common/drag/OtherType;

    .line 6
    iput p4, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromId:I

    .line 7
    iput-object p5, p0, Lcom/honeyspace/ui/common/drag/DragType;->dragTriggerType:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p7, p6, 0x1

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    move-object p2, v0

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    move-object p3, v0

    :cond_2
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_3

    const/4 p4, -0x1

    :cond_3
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_4

    .line 8
    sget-object p5, Lcom/honeyspace/ui/common/drag/DragTriggerType;->OTHER:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    .line 9
    :cond_4
    invoke-direct/range {p0 .. p5}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;)V

    return-void
.end method

.method private final component2()Lcom/honeyspace/sdk/HoneyType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromHoney:Lcom/honeyspace/sdk/HoneyType;

    return-object p0
.end method

.method private final component3()Lcom/honeyspace/ui/common/drag/OtherType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromElse:Lcom/honeyspace/ui/common/drag/OtherType;

    return-object p0
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/drag/DragType;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILjava/lang/Object;)Lcom/honeyspace/ui/common/drag/DragType;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromState:Lcom/honeyspace/sdk/HoneyState;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromHoney:Lcom/honeyspace/sdk/HoneyType;

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromElse:Lcom/honeyspace/ui/common/drag/OtherType;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromId:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/honeyspace/ui/common/drag/DragType;->dragTriggerType:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    :cond_4
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/honeyspace/ui/common/drag/DragType;->copy(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;)Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromState:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromId:I

    return p0
.end method

.method public final component5()Lcom/honeyspace/ui/common/drag/DragTriggerType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->dragTriggerType:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    return-object p0
.end method

.method public final copy(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;)Lcom/honeyspace/ui/common/drag/DragType;
    .locals 6

    const-string p0, "dragTriggerType"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/drag/DragType;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/drag/DragType;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/drag/DragType;

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromState:Lcom/honeyspace/sdk/HoneyState;

    iget-object v3, p1, Lcom/honeyspace/ui/common/drag/DragType;->fromState:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromHoney:Lcom/honeyspace/sdk/HoneyType;

    iget-object v3, p1, Lcom/honeyspace/ui/common/drag/DragType;->fromHoney:Lcom/honeyspace/sdk/HoneyType;

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromElse:Lcom/honeyspace/ui/common/drag/OtherType;

    iget-object v3, p1, Lcom/honeyspace/ui/common/drag/DragType;->fromElse:Lcom/honeyspace/ui/common/drag/OtherType;

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromId:I

    iget v3, p1, Lcom/honeyspace/ui/common/drag/DragType;->fromId:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->dragTriggerType:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    iget-object p1, p1, Lcom/honeyspace/ui/common/drag/DragType;->dragTriggerType:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    if-eq p0, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final from(I)Z
    .locals 0

    .line 4
    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromId:I

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final from(Lcom/honeyspace/sdk/HoneyState;)Z
    .locals 1

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromState:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final from(Lcom/honeyspace/sdk/HoneyType;)Z
    .locals 1

    const-string v0, "honey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromHoney:Lcom/honeyspace/sdk/HoneyType;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final from(Lcom/honeyspace/ui/common/drag/OtherType;)Z
    .locals 1

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromElse:Lcom/honeyspace/ui/common/drag/OtherType;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getDragTriggerType()Lcom/honeyspace/ui/common/drag/DragTriggerType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->dragTriggerType:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    return-object p0
.end method

.method public final getFromId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromId:I

    return p0
.end method

.method public final getFromState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromState:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromState:Lcom/honeyspace/sdk/HoneyState;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromHoney:Lcom/honeyspace/sdk/HoneyType;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromElse:Lcom/honeyspace/ui/common/drag/OtherType;

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromId:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->dragTriggerType:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setDragTriggerType(Lcom/honeyspace/ui/common/drag/DragTriggerType;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragType;->dragTriggerType:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromState:Lcom/honeyspace/sdk/HoneyState;

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromHoney:Lcom/honeyspace/sdk/HoneyType;

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromElse:Lcom/honeyspace/ui/common/drag/OtherType;

    iget v3, p0, Lcom/honeyspace/ui/common/drag/DragType;->fromId:I

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragType;->dragTriggerType:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "DragType(fromState="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", fromHoney="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", fromElse="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", fromId="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", dragTriggerType="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
