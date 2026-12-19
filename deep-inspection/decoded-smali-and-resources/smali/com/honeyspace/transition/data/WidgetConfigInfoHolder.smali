.class public final Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private packageName:Ljava/lang/String;

.field private viewId:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    const-string v0, "packageName"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->viewId:I

    iput-object p2, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->packageName:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;ILjava/lang/String;ILjava/lang/Object;)Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->viewId:I

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->packageName:Ljava/lang/String;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->copy(ILjava/lang/String;)Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final clear()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->viewId:I

    const-string v0, ""

    iput-object v0, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->packageName:Ljava/lang/String;

    return-void
.end method

.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->viewId:I

    return p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(ILjava/lang/String;)Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;
    .locals 0

    const-string p0, "packageName"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;-><init>(ILjava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    iget v1, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->viewId:I

    iget v3, p1, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->viewId:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->packageName:Ljava/lang/String;

    iget-object p1, p1, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getPackageName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final getViewId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->viewId:I

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->viewId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->packageName:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setPackageName(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->packageName:Ljava/lang/String;

    return-void
.end method

.method public final setViewId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->viewId:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->viewId:I

    iget-object p0, p0, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->packageName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WidgetConfigInfoHolder(viewId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", packageName="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
