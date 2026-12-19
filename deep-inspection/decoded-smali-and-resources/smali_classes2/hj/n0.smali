.class public final Lhj/n0;
.super Landroidx/recyclerview/widget/r;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public A:Z

.field public final z:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/recyclerview/widget/r;-><init>()V

    const-string v0, "AppsEdge.FavoriteItemAnimator"

    iput-object v0, p0, Lhj/n0;->z:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhj/n0;->z:Ljava/lang/String;

    return-object p0
.end method

.method public final l(Landroidx/recyclerview/widget/t2;)Z
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final m(Landroidx/recyclerview/widget/t2;Landroidx/recyclerview/widget/t2;IIII)Z
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final n(Landroidx/recyclerview/widget/t2;IIII)Z
    .locals 5

    iget-boolean v0, p0, Lhj/n0;->A:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object v2, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    instance-of v3, v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz v3, :cond_1

    check-cast v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    goto :goto_1

    :cond_1
    move-object v2, v0

    :goto_1
    const/4 v3, 0x1

    if-eqz v2, :cond_3

    iget-object v2, v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->h:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    move v2, v1

    :goto_2
    if-nez v2, :cond_3

    move v2, v3

    goto :goto_3

    :cond_3
    move v2, v1

    :goto_3
    if-eqz v2, :cond_8

    instance-of v2, p1, Lhj/j0;

    if-eqz v2, :cond_4

    move-object v2, p1

    check-cast v2, Lhj/j0;

    goto :goto_4

    :cond_4
    move-object v2, v0

    :goto_4
    if-eqz v2, :cond_5

    iget-object v2, v2, Lhj/j0;->i:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    goto :goto_5

    :cond_5
    move-object v2, v0

    :goto_5
    instance-of v4, v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v4, :cond_6

    move-object v0, v2

    check-cast v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    :cond_6
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_6

    :cond_7
    move v3, v1

    :goto_6
    if-eqz v3, :cond_8

    invoke-super/range {p0 .. p5}, Landroidx/recyclerview/widget/r;->n(Landroidx/recyclerview/widget/t2;IIII)Z

    move-result v1

    goto :goto_7

    :cond_8
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    :goto_7
    return v1
.end method

.method public final o(Landroidx/recyclerview/widget/t2;)Z
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    const/4 p0, 0x0

    return p0
.end method
