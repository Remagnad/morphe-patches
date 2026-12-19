.class public final Lhj/f;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:Lhj/z;


# direct methods
.method public constructor <init>(Lhj/z;)V
    .locals 0

    iput-object p1, p0, Lhj/f;->e:Lhj/z;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    check-cast p1, Ljava/util/List;

    const-string v0, "list"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_5

    iget-object p0, p0, Lhj/f;->e:Lhj/z;

    iget-boolean v0, p0, Lhj/z;->j:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->v()V

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p1, Lcom/honeyspace/sdk/source/entity/IconItem;

    move-object v3, p1

    goto :goto_0

    :cond_1
    move-object v3, v1

    :goto_0
    if-eqz v3, :cond_5

    instance-of p1, v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    const-string v0, "dragOperator"

    if-eqz p1, :cond_3

    iget-object p0, p0, Lhj/z;->p:Lhj/c0;

    if-eqz p0, :cond_2

    new-instance p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x14

    const/4 v9, 0x0

    move-object v2, p1

    invoke-direct/range {v2 .. v9}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;ILkotlin/jvm/internal/f;)V

    invoke-virtual {p0, p1}, Lhj/c0;->i(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    goto :goto_1

    :cond_2
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    instance-of p1, v3, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz p1, :cond_5

    iget-object p0, p0, Lhj/z;->p:Lhj/c0;

    if-eqz p0, :cond_4

    new-instance p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;

    move-object v5, v3

    check-cast v5, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x8

    const/4 v10, 0x0

    move-object v4, p1

    invoke-direct/range {v4 .. v10}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;IZLcom/honeyspace/ui/common/util/SplitBounds;ILkotlin/jvm/internal/f;)V

    invoke-virtual {p0, p1}, Lhj/c0;->i(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    goto :goto_1

    :cond_4
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
