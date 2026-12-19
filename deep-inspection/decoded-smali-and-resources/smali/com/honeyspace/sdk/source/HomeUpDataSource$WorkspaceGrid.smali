.class public final Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/HomeUpDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WorkspaceGrid"
.end annotation


# instance fields
.field private final disableWidgetResize:Z

.field private final grid:Landroid/graphics/Point;


# direct methods
.method public constructor <init>(Landroid/graphics/Point;Z)V
    .locals 1

    const-string v0, "grid"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->grid:Landroid/graphics/Point;

    iput-boolean p2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->disableWidgetResize:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;Landroid/graphics/Point;ZILjava/lang/Object;)Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->grid:Landroid/graphics/Point;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-boolean p2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->disableWidgetResize:Z

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->copy(Landroid/graphics/Point;Z)Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->grid:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->disableWidgetResize:Z

    return p0
.end method

.method public final copy(Landroid/graphics/Point;Z)Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;
    .locals 0

    const-string p0, "grid"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;-><init>(Landroid/graphics/Point;Z)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->grid:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->grid:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->disableWidgetResize:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->disableWidgetResize:Z

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getDisableWidgetResize()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->disableWidgetResize:Z

    return p0
.end method

.method public final getGrid()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->grid:Landroid/graphics/Point;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->grid:Landroid/graphics/Point;

    invoke-virtual {v0}, Landroid/graphics/Point;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->disableWidgetResize:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    :cond_0
    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->grid:Landroid/graphics/Point;

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->disableWidgetResize:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WorkspaceGrid(grid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", disableWidgetResize="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
