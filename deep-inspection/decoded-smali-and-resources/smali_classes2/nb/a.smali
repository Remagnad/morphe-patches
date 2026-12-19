.class public final Lnb/a;
.super Lgi/k;
.source "SourceFile"


# instance fields
.field public final synthetic q:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lnb/a;->q:I

    invoke-direct {p0}, Lgi/k;-><init>()V

    return-void
.end method


# virtual methods
.method public final e0(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)Z
    .locals 1

    iget p0, p0, Lnb/a;->q:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :goto_0
    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getPosition()I

    move-result p0

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getPosition()I

    move-result v0

    if-ne p0, v0, :cond_0

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :cond_0
    const/4 p0, 0x0

    :goto_1
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public final f0(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)Z
    .locals 3

    iget p0, p0, Lnb/a;->q:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p0

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    return v0

    :goto_1
    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getPosition()I

    move-result p0

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getPosition()I

    move-result v2

    if-ne p0, v2, :cond_1

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_2

    :cond_1
    move v0, v1

    :goto_2
    return v0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method
