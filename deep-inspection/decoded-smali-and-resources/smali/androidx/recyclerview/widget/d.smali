.class public final Landroidx/recyclerview/widget/d;
.super Lzn/a;
.source "SourceFile"


# instance fields
.field public final synthetic x:Landroidx/recyclerview/widget/e;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/e;)V
    .locals 0

    iput-object p1, p0, Landroidx/recyclerview/widget/d;->x:Landroidx/recyclerview/widget/e;

    invoke-direct {p0}, Lzn/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(II)Z
    .locals 2

    iget-object p0, p0, Landroidx/recyclerview/widget/d;->x:Landroidx/recyclerview/widget/e;

    iget-object v0, p0, Landroidx/recyclerview/widget/e;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Landroidx/recyclerview/widget/e;->h:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    iget-object p0, p0, Landroidx/recyclerview/widget/e;->k:Landroidx/recyclerview/widget/g;

    iget-object p0, p0, Landroidx/recyclerview/widget/g;->b:Lfe/g;

    iget-object p0, p0, Lfe/g;->j:Ljava/lang/Object;

    check-cast p0, Lgi/k;

    check-cast p0, Lnb/a;

    iget v1, p0, Lnb/a;->q:I

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    check-cast p2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {p0, p1, p2}, Lnb/a;->e0(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)Z

    move-result p0

    goto :goto_2

    :pswitch_1
    check-cast p1, Lye/a;

    check-cast p2, Lye/a;

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    goto :goto_2

    :pswitch_2
    check-cast p1, Lyc/g;

    check-cast p2, Lyc/g;

    iget p0, p1, Lyc/g;->e:I

    iget p1, p2, Lyc/g;->e:I

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move p0, v0

    goto :goto_2

    :pswitch_3
    check-cast p1, Llb/a;

    check-cast p2, Llb/a;

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    goto :goto_2

    :goto_1
    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    check-cast p2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {p0, p1, p2}, Lnb/a;->e0(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)Z

    move-result p0

    :goto_2
    return p0

    :cond_1
    if-nez p1, :cond_2

    if-nez p2, :cond_2

    return v0

    :cond_2
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final d(II)Z
    .locals 3

    iget-object p0, p0, Landroidx/recyclerview/widget/d;->x:Landroidx/recyclerview/widget/e;

    iget-object v0, p0, Landroidx/recyclerview/widget/e;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Landroidx/recyclerview/widget/e;->h:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    iget-object p0, p0, Landroidx/recyclerview/widget/e;->k:Landroidx/recyclerview/widget/g;

    iget-object p0, p0, Landroidx/recyclerview/widget/g;->b:Lfe/g;

    iget-object p0, p0, Lfe/g;->j:Ljava/lang/Object;

    check-cast p0, Lgi/k;

    check-cast p0, Lnb/a;

    iget v2, p0, Lnb/a;->q:I

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    check-cast p2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {p0, p1, p2}, Lnb/a;->f0(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)Z

    move-result p0

    goto :goto_2

    :pswitch_1
    check-cast p1, Lye/a;

    check-cast p2, Lye/a;

    iget p0, p1, Lye/a;->a:I

    iget p1, p2, Lye/a;->a:I

    if-ne p0, p1, :cond_0

    goto :goto_0

    :pswitch_2
    check-cast p1, Lyc/g;

    check-cast p2, Lyc/g;

    iget p0, p1, Lyc/g;->e:I

    iget p1, p2, Lyc/g;->e:I

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    move p0, v0

    goto :goto_2

    :pswitch_3
    check-cast p1, Llb/a;

    check-cast p2, Llb/a;

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    goto :goto_2

    :goto_1
    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    check-cast p2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {p0, p1, p2}, Lnb/a;->f0(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)Z

    move-result p0

    :goto_2
    return p0

    :cond_1
    if-nez p1, :cond_2

    if-nez p2, :cond_2

    goto :goto_3

    :cond_2
    move v0, v1

    :goto_3
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final s(II)Ljava/lang/Object;
    .locals 1

    iget-object p0, p0, Landroidx/recyclerview/widget/d;->x:Landroidx/recyclerview/widget/e;

    iget-object v0, p0, Landroidx/recyclerview/widget/e;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Landroidx/recyclerview/widget/e;->h:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/e;->k:Landroidx/recyclerview/widget/g;

    iget-object p0, p0, Landroidx/recyclerview/widget/g;->b:Lfe/g;

    iget-object p0, p0, Lfe/g;->j:Ljava/lang/Object;

    check-cast p0, Lgi/k;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0
.end method

.method public final w()I
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/d;->x:Landroidx/recyclerview/widget/e;

    iget-object p0, p0, Landroidx/recyclerview/widget/e;->h:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public final x()I
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/d;->x:Landroidx/recyclerview/widget/e;

    iget-object p0, p0, Landroidx/recyclerview/widget/e;->e:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
