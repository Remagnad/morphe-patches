.class public final Lrk/b;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# static fields
.field public static final synthetic n:I


# instance fields
.field public final e:Landroid/view/View;

.field public final h:Landroidx/lifecycle/MutableLiveData;

.field public final i:Landroidx/lifecycle/MutableLiveData;

.field public final j:Landroidx/lifecycle/MutableLiveData;

.field public final k:Lqk/d;

.field public final l:Lqk/j;

.field public m:Lcom/honeyspace/sdk/Honey;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Lqk/d;Lqk/j;)V
    .locals 1

    const-string v0, "pot"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconStyle"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemLayout"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchText"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyAction"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lrk/b;->e:Landroid/view/View;

    iput-object p3, p0, Lrk/b;->h:Landroidx/lifecycle/MutableLiveData;

    iput-object p4, p0, Lrk/b;->i:Landroidx/lifecycle/MutableLiveData;

    iput-object p5, p0, Lrk/b;->j:Landroidx/lifecycle/MutableLiveData;

    iput-object p6, p0, Lrk/b;->k:Lqk/d;

    iput-object p7, p0, Lrk/b;->l:Lqk/j;

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    sget-object p4, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {p4}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object p4

    const/4 p5, 0x0

    aput-object p4, p3, p5

    invoke-static {}, Lpi/h;->a()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object p4

    const/4 p5, 0x1

    aput-object p4, p3, p5

    invoke-static {p3}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p3

    sget-object p4, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object p4

    const/4 p6, 0x0

    const/4 p7, -0x1

    invoke-virtual {p2, p6, p4, p7, p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lcom/honeyspace/sdk/Honey;

    move-result-object p2

    if-eqz p2, :cond_0

    const p3, 0x7f0a028f

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    invoke-interface {p2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p3

    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p6, -0x2

    invoke-direct {p4, p6, p7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput p5, p4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {p1, p3, p4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    iput-object p2, p0, Lrk/b;->m:Lcom/honeyspace/sdk/Honey;

    return-void
.end method


# virtual methods
.method public final q()V
    .locals 6

    iget-object v0, p0, Lrk/b;->e:Landroid/view/View;

    const v1, 0x7f0a028f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object p0, p0, Lrk/b;->i:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lni/b;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget v1, v1, Lni/b;->b:I

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    const/4 v4, 0x0

    const/4 v5, -0x1

    if-eqz v1, :cond_1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lni/b;

    if-eqz v1, :cond_2

    iget v1, v1, Lni/b;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1

    :cond_2
    move-object v1, v4

    :goto_1
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_2

    :cond_3
    move v1, v5

    :goto_2
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lni/b;

    if-eqz v1, :cond_4

    iget v1, v1, Lni/b;->a:I

    if-nez v1, :cond_4

    goto :goto_3

    :cond_4
    move v2, v3

    :goto_3
    if-eqz v2, :cond_5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_4

    :cond_5
    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lni/b;

    if-eqz p0, :cond_6

    iget p0, p0, Lni/b;->a:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_6
    :goto_4
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :cond_7
    iput v5, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    return-void
.end method
