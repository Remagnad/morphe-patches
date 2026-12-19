.class public final Lhc/h2;
.super Landroidx/recyclerview/widget/i0;
.source "SourceFile"


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Landroidx/recyclerview/widget/k1;


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/k1;I)V
    .locals 0

    iput p2, p0, Lhc/h2;->c:I

    iput-object p1, p0, Lhc/h2;->d:Landroidx/recyclerview/widget/k1;

    invoke-direct {p0}, Landroidx/recyclerview/widget/i0;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(I)I
    .locals 3

    iget v0, p0, Lhc/h2;->c:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    iget-object p0, p0, Lhc/h2;->d:Landroidx/recyclerview/widget/k1;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Lhc/i2;

    iget-object p0, p0, Lhc/i2;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v0, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v0, 0x4

    if-gt p0, v0, :cond_1

    if-ge p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :cond_1
    :goto_0
    return v2

    :goto_1
    check-cast p0, Lqk/b;

    invoke-virtual {p0, p1}, Lqk/b;->getItemViewType(I)I

    move-result p1

    if-eqz p1, :cond_2

    if-eq p1, v1, :cond_2

    const/4 v0, 0x5

    if-eq p1, v0, :cond_2

    const/16 v0, 0x8

    if-eq p1, v0, :cond_2

    const/16 v0, 0x9

    if-eq p1, v0, :cond_2

    const/4 v2, 0x0

    :cond_2
    const/16 p1, 0x3c

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    iget p0, p0, Lqk/b;->z:I

    div-int/2addr p1, p0

    :goto_2
    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
