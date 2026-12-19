.class public final Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final id:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;->id:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;IILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget p1, p0, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;->id:I

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;->copy(I)Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;->id:I

    return p0
.end method

.method public final copy(I)Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;

    invoke-direct {p0, p1}, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;-><init>(I)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;->id:I

    iget p1, p1, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;->id:I

    if-eq p0, p1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;->id:I

    return p0
.end method

.method public hashCode()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;->id:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/UpdateStackedWidgetEventData;->id:I

    const-string v0, "UpdateStackedWidgetEventData(id="

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Landroidx/appcompat/widget/b3;->d(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
