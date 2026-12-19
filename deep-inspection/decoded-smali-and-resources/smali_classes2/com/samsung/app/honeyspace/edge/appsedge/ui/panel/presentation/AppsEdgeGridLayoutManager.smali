.class public final Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;
.super Landroidx/recyclerview/widget/GridLayoutManager;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final T:Ljava/lang/String;

.field public U:I

.field public V:Lum/a;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(I)V

    const-string v0, "AppsEdge.GridLayout"

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;->T:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;->T:Ljava/lang/String;

    return-object p0
.end method

.method public final k0(Landroidx/recyclerview/widget/p2;)V
    .locals 2

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/GridLayoutManager;->k0(Landroidx/recyclerview/widget/p2;)V

    if-eqz p1, :cond_1

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;->U:I

    invoke-virtual {p1}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v1

    if-eq v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onLayoutCompleted : state="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;->V:Lum/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;->U:I

    :cond_1
    return-void
.end method
