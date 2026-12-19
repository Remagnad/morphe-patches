.class public final Lcom/honeyspace/ui/common/drag/DragInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final cancelCallback:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final dragItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/drag/DragItem;",
            ">;"
        }
    .end annotation
.end field

.field private final dropCallback:Lum/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/e;"
        }
    .end annotation
.end field

.field private final fromType:Lcom/honeyspace/ui/common/drag/DragType;


# direct methods
.method public constructor <init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/drag/DragItem;",
            ">;",
            "Lcom/honeyspace/ui/common/drag/DragType;",
            "Lum/c;",
            "Lum/e;",
            ")V"
        }
    .end annotation

    const-string v0, "dragItems"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fromType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cancelCallback"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dropCallback"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dragItems:Ljava/util/List;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    .line 4
    iput-object p3, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->cancelCallback:Lum/c;

    .line 5
    iput-object p4, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dropCallback:Lum/e;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    .line 6
    sget-object p3, Lcom/honeyspace/ui/common/drag/DragInfo$1;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragInfo$1;

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    .line 7
    sget-object p4, Lcom/honeyspace/ui/common/drag/DragInfo$2;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragInfo$2;

    .line 8
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/drag/DragInfo;Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/ui/common/drag/DragInfo;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dragItems:Ljava/util/List;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->cancelCallback:Lum/c;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dropCallback:Lum/e;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/drag/DragInfo;->copy(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/drag/DragItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dragItems:Ljava/util/List;

    return-object p0
.end method

.method public final component2()Lcom/honeyspace/ui/common/drag/DragType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    return-object p0
.end method

.method public final component3()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->cancelCallback:Lum/c;

    return-object p0
.end method

.method public final component4()Lum/e;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/e;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dropCallback:Lum/e;

    return-object p0
.end method

.method public final copy(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)Lcom/honeyspace/ui/common/drag/DragInfo;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/drag/DragItem;",
            ">;",
            "Lcom/honeyspace/ui/common/drag/DragType;",
            "Lum/c;",
            "Lum/e;",
            ")",
            "Lcom/honeyspace/ui/common/drag/DragInfo;"
        }
    .end annotation

    const-string p0, "dragItems"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "fromType"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "cancelCallback"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "dropCallback"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/drag/DragInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/drag/DragInfo;

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dragItems:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/drag/DragInfo;->dragItems:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    iget-object v3, p1, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->cancelCallback:Lum/c;

    iget-object v3, p1, Lcom/honeyspace/ui/common/drag/DragInfo;->cancelCallback:Lum/c;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dropCallback:Lum/e;

    iget-object p1, p1, Lcom/honeyspace/ui/common/drag/DragInfo;->dropCallback:Lum/e;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final from(Ljava/lang/Object;)Z
    .locals 1

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/sdk/HoneyState;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    check-cast p1, Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result p0

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/sdk/HoneyType;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    check-cast p1, Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyType;)Z

    move-result p0

    goto :goto_0

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/ui/common/drag/OtherType;

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    check-cast p1, Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/ui/common/drag/OtherType;)Z

    move-result p0

    goto :goto_0

    :cond_2
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_3

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragType;->from(I)Z

    move-result p0

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getCancelCallback()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->cancelCallback:Lum/c;

    return-object p0
.end method

.method public final getDragItems()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/drag/DragItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dragItems:Ljava/util/List;

    return-object p0
.end method

.method public final getDropCallback()Lum/e;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/e;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dropCallback:Lum/e;

    return-object p0
.end method

.method public final getFromType()Lcom/honeyspace/ui/common/drag/DragType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dragItems:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragType;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->cancelCallback:Lum/c;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dropCallback:Lum/e;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dragItems:Ljava/util/List;

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->cancelCallback:Lum/c;

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;->dropCallback:Lum/e;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "DragInfo(dragItems="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", fromType="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", cancelCallback="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", dropCallback="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
