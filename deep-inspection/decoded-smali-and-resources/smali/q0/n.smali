.class public final synthetic Lq0/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:I

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, Lq0/n;->e:I

    iput-object p3, p0, Lq0/n;->i:Ljava/lang/Object;

    iput p1, p0, Lq0/n;->h:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ILcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)V
    .locals 1

    .line 2
    const/4 v0, 0x4

    iput v0, p0, Lq0/n;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lq0/n;->h:I

    iput-object p2, p0, Lq0/n;->i:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    iget v0, p0, Lq0/n;->e:I

    const-string v1, "this$0"

    iget v2, p0, Lq0/n;->h:I

    iget-object p0, p0, Lq0/n;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    check-cast p0, Lie/x;

    sget v0, Lie/x;->z:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForLayoutPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void

    :pswitch_1
    check-cast p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    sget v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->w:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Leb/c3;

    const/4 v0, 0x0

    invoke-direct {v6, p0, v2, v0}, Leb/c3;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;ILkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->v:Lkotlinx/coroutines/Job;

    return-void

    :pswitch_2
    check-cast p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-static {v2, p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->b(ILcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)V

    return-void

    :pswitch_3
    check-cast p0, Landroidx/viewpager2/widget/ViewPager2;

    sget v0, Lt9/n;->j:I

    const-string v0, "$viewPager"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const-string v3, "null cannot be cast to non-null type androidx.recyclerview.widget.RecyclerView"

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v2, "holder.itemView"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-static {v3, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    invoke-virtual {v1, v2, v0}, Landroid/view/View;->measure(II)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    if-eq v0, v2, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v2, "viewPager.layoutParams"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void

    :pswitch_4
    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {p0, v2}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->a(Landroidx/recyclerview/widget/RecyclerView;I)V

    return-void

    :pswitch_5
    check-cast p0, Lx0/a;

    sget v0, Landroidx/picker/widget/u;->t:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Lx0/a;->accept(Ljava/lang/Object;)V

    return-void

    :pswitch_6
    check-cast p0, Lgi/k;

    invoke-virtual {p0, v2}, Lgi/k;->J(I)V

    return-void

    :goto_0
    check-cast p0, Landroid/content/Context;

    invoke-static {p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->b(Landroid/content/Context;I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
