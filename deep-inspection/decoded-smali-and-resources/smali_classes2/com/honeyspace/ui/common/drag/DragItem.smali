.class public final Lcom/honeyspace/ui/common/drag/DragItem;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private fromType:Lcom/honeyspace/ui/common/drag/DragType;

.field private final item:Lcom/honeyspace/sdk/source/entity/BaseItem;

.field private pageIndex:I

.field private final point:Landroid/graphics/Point;

.field private view:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;I)V
    .locals 1

    const-string v0, "item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragItem;->view:Landroid/view/View;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/ui/common/drag/DragItem;->item:Lcom/honeyspace/sdk/source/entity/BaseItem;

    .line 4
    iput-object p3, p0, Lcom/honeyspace/ui/common/drag/DragItem;->point:Landroid/graphics/Point;

    .line 5
    iput-object p4, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    .line 6
    iput p5, p0, Lcom/honeyspace/ui/common/drag/DragItem;->pageIndex:I

    return-void
.end method

.method public synthetic constructor <init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V
    .locals 7

    and-int/lit8 p7, p6, 0x1

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    move-object v2, v0

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 p1, p6, 0x4

    if-eqz p1, :cond_1

    move-object v4, v0

    goto :goto_1

    :cond_1
    move-object v4, p3

    :goto_1
    and-int/lit8 p1, p6, 0x8

    if-eqz p1, :cond_2

    move-object v5, v0

    goto :goto_2

    :cond_2
    move-object v5, p4

    :goto_2
    and-int/lit8 p1, p6, 0x10

    if-eqz p1, :cond_3

    const/4 p5, -0x1

    :cond_3
    move v6, p5

    move-object v1, p0

    move-object v3, p2

    .line 7
    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;I)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/drag/DragItem;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILjava/lang/Object;)Lcom/honeyspace/ui/common/drag/DragItem;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/drag/DragItem;->view:Landroid/view/View;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/drag/DragItem;->item:Lcom/honeyspace/sdk/source/entity/BaseItem;

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/ui/common/drag/DragItem;->point:Landroid/graphics/Point;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/honeyspace/ui/common/drag/DragItem;->pageIndex:I

    :cond_4
    move v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move-object p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/honeyspace/ui/common/drag/DragItem;->copy(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;I)Lcom/honeyspace/ui/common/drag/DragItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->view:Landroid/view/View;

    return-object p0
.end method

.method public final component2()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->item:Lcom/honeyspace/sdk/source/entity/BaseItem;

    return-object p0
.end method

.method public final component3()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->point:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component4()Lcom/honeyspace/ui/common/drag/DragType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    return-object p0
.end method

.method public final component5()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->pageIndex:I

    return p0
.end method

.method public final copy(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;I)Lcom/honeyspace/ui/common/drag/DragItem;
    .locals 6

    const-string p0, "item"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/drag/DragItem;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;I)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/drag/DragItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/drag/DragItem;

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragItem;->view:Landroid/view/View;

    iget-object v3, p1, Lcom/honeyspace/ui/common/drag/DragItem;->view:Landroid/view/View;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragItem;->item:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v3, p1, Lcom/honeyspace/ui/common/drag/DragItem;->item:Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragItem;->point:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/ui/common/drag/DragItem;->point:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    iget-object v3, p1, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->pageIndex:I

    iget p1, p1, Lcom/honeyspace/ui/common/drag/DragItem;->pageIndex:I

    if-eq p0, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final from(Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 2

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/sdk/HoneyState;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    if-eqz p0, :cond_4

    check-cast p1, Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/sdk/HoneyType;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    if-eqz p0, :cond_4

    check-cast p1, Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyType;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_0

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/ui/common/drag/OtherType;

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    if-eqz p0, :cond_4

    check-cast p1, Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/ui/common/drag/OtherType;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_0

    :cond_2
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_3

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    if-eqz p0, :cond_4

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragType;->from(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_0

    :cond_3
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_4
    :goto_0
    return-object v1
.end method

.method public final getFromType()Lcom/honeyspace/ui/common/drag/DragType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    return-object p0
.end method

.method public final getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->item:Lcom/honeyspace/sdk/source/entity/BaseItem;

    return-object p0
.end method

.method public final getPageIndex()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->pageIndex:I

    return p0
.end method

.method public final getPoint()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->point:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->view:Landroid/view/View;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->view:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragItem;->item:Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->point:Landroid/graphics/Point;

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Point;->hashCode()I

    move-result v0

    :goto_1
    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragType;->hashCode()I

    move-result v1

    :goto_2
    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->pageIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v2

    return p0
.end method

.method public final setFromType(Lcom/honeyspace/ui/common/drag/DragType;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    return-void
.end method

.method public final setPageIndex(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/drag/DragItem;->pageIndex:I

    return-void
.end method

.method public final setView(Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragItem;->view:Landroid/view/View;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->view:Landroid/view/View;

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragItem;->item:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragItem;->point:Landroid/graphics/Point;

    iget-object v3, p0, Lcom/honeyspace/ui/common/drag/DragItem;->fromType:Lcom/honeyspace/ui/common/drag/DragType;

    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragItem;->pageIndex:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "DragItem(view="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", item="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", point="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", fromType="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", pageIndex="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-static {v4, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
