.class public final Lc2/e;
.super Landroidx/recyclerview/widget/u1;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/recyclerview/widget/k1;)V
    .locals 4

    const/4 v0, 0x0

    iput v0, p0, Lc2/e;->a:I

    const-string v1, "context"

    .line 1
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Landroidx/recyclerview/widget/u1;-><init>()V

    .line 3
    iput-object p2, p0, Lc2/e;->b:Ljava/lang/Object;

    .line 4
    new-instance p2, Landroid/util/TypedValue;

    invoke-direct {p2}, Landroid/util/TypedValue;-><init>()V

    .line 5
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x7f040457

    const/4 v3, 0x1

    invoke-virtual {v1, v2, p2, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 6
    new-instance v1, Li/b;

    .line 7
    invoke-direct {v1, p1, v0}, Li/b;-><init>(Landroid/content/Context;Z)V

    .line 8
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "context.resources"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v3, p2, Landroid/util/TypedValue;->resourceId:I

    invoke-static {v1, v0, v3}, Lc2/e;->j(Li/b;Landroid/content/res/Resources;I)V

    .line 9
    iput-object v1, p0, Lc2/e;->c:Ljava/lang/Object;

    .line 10
    new-instance v0, Li/c;

    invoke-direct {v0, p1}, Li/c;-><init>(Landroid/content/Context;)V

    .line 11
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget p2, p2, Landroid/util/TypedValue;->resourceId:I

    invoke-static {v0, p1, p2}, Lc2/e;->j(Li/b;Landroid/content/res/Resources;I)V

    .line 12
    iput-object v0, p0, Lc2/e;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/datepicker/MaterialCalendar;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lc2/e;->a:I

    .line 13
    iput-object p1, p0, Lc2/e;->d:Ljava/lang/Object;

    invoke-direct {p0}, Landroidx/recyclerview/widget/u1;-><init>()V

    const/4 p1, 0x0

    .line 14
    invoke-static {p1}, Lcom/google/android/material/datepicker/r;->c(Ljava/util/Calendar;)Ljava/util/Calendar;

    move-result-object v0

    .line 15
    iput-object v0, p0, Lc2/e;->b:Ljava/lang/Object;

    .line 16
    invoke-static {p1}, Lcom/google/android/material/datepicker/r;->c(Ljava/util/Calendar;)Ljava/util/Calendar;

    move-result-object p1

    .line 17
    iput-object p1, p0, Lc2/e;->c:Ljava/lang/Object;

    return-void
.end method

.method public static j(Li/b;Landroid/content/res/Resources;I)V
    .locals 2

    const/16 v0, 0xf

    invoke-virtual {p0, v0}, Li/b;->d(I)V

    if-lez p2, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    invoke-virtual {p0, v0, p1}, Li/b;->c(II)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final g(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    iget p1, p0, Lc2/e;->a:I

    packed-switch p1, :pswitch_data_0

    return-void

    :pswitch_0
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p1

    instance-of p1, p1, Lcom/google/android/material/datepicker/u;

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p1

    instance-of p1, p1, Landroidx/recyclerview/widget/GridLayoutManager;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/datepicker/u;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/GridLayoutManager;

    iget-object p0, p0, Lc2/e;->d:Ljava/lang/Object;

    check-cast p0, Lcom/google/android/material/datepicker/MaterialCalendar;

    sget p1, Lcom/google/android/material/datepicker/MaterialCalendar;->q:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final i(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/p2;)V
    .locals 7

    iget v0, p0, Lc2/e;->a:I

    packed-switch v0, :pswitch_data_0

    return-void

    :pswitch_0
    const-string v0, "c"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p3

    invoke-virtual {p3}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object v1

    instance-of v2, v1, Lv1/k;

    iget-object v3, p0, Lc2/e;->d:Ljava/lang/Object;

    if-eqz v2, :cond_1

    check-cast v3, Li/c;

    const/16 v1, 0xf

    invoke-virtual {v3, v1}, Li/b;->d(I)V

    invoke-virtual {v3, v0, p1}, Li/c;->a(Landroid/view/View;Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lc2/e;->b:Ljava/lang/Object;

    check-cast v2, Landroidx/recyclerview/widget/k1;

    instance-of v4, v2, Lt1/h;

    if-eqz v4, :cond_2

    check-cast v2, Lt1/h;

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lt1/h;->b()I

    move-result v4

    invoke-virtual {v2}, Lt1/h;->a()I

    move-result v5

    add-int/lit8 v6, v4, -0x1

    invoke-virtual {v2}, Lt1/h;->getItemCount()I

    move-result v2

    sub-int/2addr v2, v5

    if-lez v4, :cond_3

    invoke-virtual {p2, v6}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v4

    invoke-static {v1, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    check-cast v3, Li/c;

    const/4 v1, 0x3

    invoke-virtual {v3, v1}, Li/b;->d(I)V

    invoke-virtual {v3, v0, p1}, Li/c;->a(Landroid/view/View;Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_3
    if-lez v5, :cond_4

    invoke-virtual {p2, v2}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v2

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    check-cast v3, Li/c;

    const/16 v1, 0xc

    invoke-virtual {v3, v1}, Li/b;->d(I)V

    invoke-virtual {v3, v0, p1}, Li/c;->a(Landroid/view/View;Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_4
    iget-object v1, p0, Lc2/e;->c:Ljava/lang/Object;

    check-cast v1, Li/b;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Li/b;->d(I)V

    invoke-virtual {v1, v0, p1}, Li/b;->a(Landroid/view/View;Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
