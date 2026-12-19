.class public final Lc2/c;
.super Landroidx/recyclerview/widget/u1;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/recyclerview/widget/u1;-><init>()V

    iput-object p1, p0, Lc2/c;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070566

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lc2/c;->b:I

    return-void
.end method


# virtual methods
.method public final f(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/p2;)V
    .locals 2

    const-string v0, "outRect"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parent"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p4

    instance-of v0, p4, Lt1/h;

    if-eqz v0, :cond_0

    check-cast p4, Lt1/h;

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    if-nez p4, :cond_1

    return-void

    :cond_1
    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object p2

    instance-of p3, p2, Lv1/b;

    if-nez p3, :cond_2

    return-void

    :cond_2
    check-cast p2, Lv1/b;

    iget-object p2, p2, Lv1/b;->i:Le2/g;

    sget-object p3, Le2/h;->o:Le2/h;

    invoke-static {p2, p3}, Lqh/a;->x(Le2/g;Le2/h;)Z

    move-result p3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p3, :cond_4

    sget-object p3, Le2/h;->l:Le2/h;

    invoke-static {p2, p3}, Lqh/a;->x(Le2/g;Le2/h;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_3
    move p2, v1

    goto :goto_2

    :cond_4
    :goto_1
    move p2, v0

    :goto_2
    if-eqz p2, :cond_5

    return-void

    :cond_5
    iget-object p2, p4, Lt1/h;->e:Lt1/c;

    iget-object p2, p2, Lt1/c;->h:Ljava/util/ArrayList;

    const-string p3, "getDataSetFiltered(...)"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_7
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_8

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lp2/h;

    instance-of p3, p3, Lp2/e;

    if-eqz p3, :cond_7

    goto :goto_4

    :cond_8
    :goto_3
    move v0, v1

    :goto_4
    if-eqz v0, :cond_a

    iget-object p2, p0, Lc2/c;->a:Landroid/content/Context;

    invoke-static {p2}, Ltm/a;->X(Landroid/content/Context;)Z

    move-result p2

    iget p0, p0, Lc2/c;->b:I

    if-eqz p2, :cond_9

    invoke-virtual {p1, v1, v1, p0, v1}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_5

    :cond_9
    invoke-virtual {p1, p0, v1, v1, v1}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_5

    :cond_a
    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/graphics/Rect;->set(IIII)V

    :goto_5
    return-void
.end method
