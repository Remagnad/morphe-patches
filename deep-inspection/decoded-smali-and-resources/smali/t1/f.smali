.class public final Lt1/f;
.super Lt1/c;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lt1/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final getItemViewType(I)I
    .locals 1

    iget-object p0, p0, Lt1/c;->h:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lp2/h;

    instance-of p1, p0, Lp2/f;

    if-eqz p1, :cond_0

    const/16 p0, 0x104

    return p0

    :cond_0
    instance-of p1, p0, Lp2/c;

    if-eqz p1, :cond_2

    check-cast p0, Lp2/c;

    invoke-virtual {p0}, Lp2/c;->d()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const/16 p0, 0x102

    return p0

    :cond_1
    invoke-virtual {p0}, Lp2/c;->d()I

    move-result p0

    const/4 p1, 0x3

    if-ne p0, p1, :cond_2

    const/16 p0, 0x103

    return p0

    :cond_2
    const/16 p0, 0x101

    return p0
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 1

    const/16 p0, 0x104

    if-ne p2, p0, :cond_0

    new-instance p0, Lv1/k;

    const p2, 0x7f0d0128

    invoke-static {p1, p2}, Lt1/c;->c(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lv1/k;-><init>(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/16 p0, 0x102

    const v0, 0x7f0d011c

    if-ne p2, p0, :cond_1

    new-instance p0, Lv1/e;

    invoke-static {p1, v0}, Lt1/c;->c(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lv1/e;-><init>(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    const/16 p0, 0x103

    if-ne p2, p0, :cond_2

    new-instance p0, Lv1/f;

    const p2, 0x7f0d011d

    invoke-static {p1, p2}, Lt1/c;->c(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lv1/f;-><init>(Landroid/view/View;)V

    goto :goto_0

    :cond_2
    new-instance p0, Lv1/j;

    invoke-static {p1, v0}, Lt1/c;->c(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lv1/j;-><init>(Landroid/view/View;)V

    :goto_0
    return-object p0
.end method
