.class public final Lt9/n;
.super Lt9/d;
.source "SourceFile"


# static fields
.field public static final synthetic j:I


# instance fields
.field public final h:Ld9/j1;

.field public final i:Lv9/c;


# direct methods
.method public constructor <init>(Ld9/j1;)V
    .locals 2

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "binding.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lt9/d;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lt9/n;->h:Ld9/j1;

    new-instance v0, Lv9/c;

    invoke-direct {v0}, Lv9/c;-><init>()V

    iput-object v0, p0, Lt9/n;->i:Lv9/c;

    iget-object p1, p1, Ld9/j1;->h:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {p1, v0}, Landroidx/viewpager2/widget/ViewPager2;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    new-instance v0, Lw3/c;

    invoke-direct {v0, p0, p1}, Lw3/c;-><init>(Lt9/n;Landroidx/viewpager2/widget/ViewPager2;)V

    iget-object p0, p1, Landroidx/viewpager2/widget/ViewPager2;->i:Lw3/g;

    iget-object p0, p0, Lw3/g;->b:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final r(Lt9/a;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 3

    const-string p2, "card"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lt9/a;->f()Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lt9/n;->i:Lv9/c;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "newItemList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p2, Lv9/c;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p2}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    iget-object p1, p0, Lt9/n;->h:Ld9/j1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Lv9/c;->getItemCount()I

    move-result p2

    const/4 v0, 0x2

    iget-object v1, p1, Ld9/j1;->e:Lcom/google/android/material/tabs/TabLayout;

    iget-object p1, p1, Ld9/j1;->h:Landroidx/viewpager2/widget/ViewPager2;

    if-ge p2, v0, :cond_0

    invoke-virtual {p1, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    const/4 p2, 0x4

    invoke-virtual {v1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->setImportantForAccessibility(I)V

    new-instance p2, Lz6/n;

    new-instance v0, Lcom/android/systemui/plugins/omni/b;

    const/16 v2, 0x8

    invoke-direct {v0, v2}, Lcom/android/systemui/plugins/omni/b;-><init>(I)V

    invoke-direct {p2, v1, p1, v0}, Lz6/n;-><init>(Lcom/google/android/material/tabs/TabLayout;Landroidx/viewpager2/widget/ViewPager2;Lz6/k;)V

    invoke-virtual {p2}, Lz6/n;->a()V

    :goto_0
    const-string p2, "viewpager"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/t2;->getLayoutPosition()I

    move-result p0

    new-instance p2, Lq0/n;

    const/4 v0, 0x3

    invoke-direct {p2, p0, v0, p1}, Lq0/n;-><init>(IILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
