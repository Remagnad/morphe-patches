.class public abstract Lu9/h;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final synthetic i:I


# instance fields
.field public e:Lkotlinx/coroutines/Job;

.field public final h:Landroidx/appcompat/widget/q0;


# direct methods
.method public constructor <init>(Landroidx/databinding/ViewDataBinding;)V
    .locals 1

    const-string v0, "binding"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    new-instance p1, Landroidx/appcompat/widget/q0;

    invoke-direct {p1, p0}, Landroidx/appcompat/widget/q0;-><init>(Lu9/h;)V

    iput-object p1, p0, Lu9/h;->h:Landroidx/appcompat/widget/q0;

    return-void
.end method


# virtual methods
.method public abstract q()Landroidx/databinding/ViewDataBinding;
.end method

.method public abstract r()Landroid/widget/ImageView;
.end method

.method public s()V
    .locals 0

    return-void
.end method

.method public t(Lu9/c;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 12

    const-string v0, "cardItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lu9/h;->r()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lu9/h;->h:Landroidx/appcompat/widget/q0;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    invoke-virtual {p0}, Lu9/h;->r()Landroid/widget/ImageView;

    move-result-object v0

    iget v1, p1, Lu9/c;->c:I

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :goto_0
    iget-object v0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "itemView.context"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lu9/c;->e(Landroid/content/Context;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    goto :goto_1

    :cond_2
    move-object v0, v3

    :goto_1
    invoke-virtual {p0}, Lu9/h;->q()Landroidx/databinding/ViewDataBinding;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->uiMode:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "onBind: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p1, Lu9/c;->b:Ljava/lang/String;

    const-string v7, " "

    invoke-static {v5, v6, v7, v1, v7}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lu9/h;->q()Landroidx/databinding/ViewDataBinding;

    move-result-object v4

    invoke-virtual {p0, p1}, Lu9/h;->v(Lu9/c;)V

    invoke-virtual {p0}, Lu9/h;->r()Landroid/widget/ImageView;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v5, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    iget-object v5, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v8, "itemView"

    invoke-static {v5, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v9, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v5}, Ly0/n0;->b(Landroid/view/View;)Z

    move-result v9

    if-eqz v9, :cond_4

    iget-object v5, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-static {v5, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Landroidx/lifecycle/ViewKt;->findViewTreeLifecycleOwner(Landroid/view/View;)Landroidx/lifecycle/LifecycleOwner;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p0}, Lu9/h;->r()Landroid/widget/ImageView;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    :cond_4
    new-instance v9, Lu9/f;

    invoke-direct {v9, v5, v4, p0, v0}, Lu9/f;-><init>(Landroid/view/View;Landroidx/databinding/ViewDataBinding;Lu9/h;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v5, v9}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :cond_5
    :goto_2
    iget-object v4, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-static {v4, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Ly0/n0;->b(Landroid/view/View;)Z

    move-result v5

    const/4 v8, 0x0

    if-nez v5, :cond_7

    invoke-virtual {p0}, Lu9/h;->r()Landroid/widget/ImageView;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_6
    invoke-virtual {p0}, Lu9/h;->s()V

    goto :goto_3

    :cond_7
    new-instance v5, Lu9/g;

    invoke-direct {v5, v4, p0, v8}, Lu9/g;-><init>(Landroid/view/View;Lcom/honeyspace/common/log/LogTag;I)V

    invoke-virtual {v4, v5}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :goto_3
    const/4 v4, 0x1

    iget-object v5, p1, Lu9/c;->v:Lum/e;

    if-eqz v5, :cond_8

    invoke-virtual {p0}, Lu9/h;->q()Landroidx/databinding/ViewDataBinding;

    move-result-object v9

    invoke-virtual {v9}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v9

    new-instance v10, Landroidx/picker/widget/o;

    invoke-direct {v10, p0, p1, v4, v5}, Landroidx/picker/widget/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v9, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_8
    iget-object v5, p1, Lu9/c;->j:Ljava/lang/String;

    if-eqz v5, :cond_9

    invoke-virtual {p0, v5}, Lu9/h;->w(Ljava/lang/String;)V

    :cond_9
    invoke-virtual {p0}, Lu9/h;->r()Landroid/widget/ImageView;

    move-result-object v5

    if-eqz v5, :cond_10

    iget-object v5, p0, Lu9/h;->e:Lkotlinx/coroutines/Job;

    if-eqz v5, :cond_a

    invoke-static {v5, v3, v4, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_a
    const/4 v5, 0x2

    iget v9, p1, Lu9/c;->u:I

    if-ne v9, v5, :cond_b

    move v10, v4

    goto :goto_4

    :cond_b
    move v10, v8

    :goto_4
    if-nez v10, :cond_c

    if-nez v0, :cond_10

    :cond_c
    invoke-virtual {p0}, Lu9/h;->r()Landroid/widget/ImageView;

    move-result-object v10

    const-string v11, "onBind: loadIcon "

    invoke-static {v11, v6, v7, v1, v7}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-ne v9, v5, :cond_d

    move v1, v4

    goto :goto_5

    :cond_d
    move v1, v8

    :goto_5
    if-eqz v1, :cond_e

    if-eqz v0, :cond_e

    move v8, v4

    :cond_e
    iget-object v0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lu9/c;->e(Landroid/content/Context;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-static {v0, v8}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_f

    new-instance v1, Lu9/e;

    invoke-direct {v1, p0, p1, v3}, Lu9/e;-><init>(Lu9/h;Lu9/c;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-static {v0, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object v3

    :cond_f
    iput-object v3, p0, Lu9/h;->e:Lkotlinx/coroutines/Job;

    :cond_10
    invoke-virtual {p0, p1, p2}, Lu9/h;->u(Lu9/c;Lkotlinx/coroutines/CoroutineScope;)V

    invoke-virtual {p0}, Lu9/h;->q()Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->executePendingBindings()V

    return-void
.end method

.method public u(Lu9/c;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    const-string p0, "cardItem"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public abstract v(Lu9/c;)V
.end method

.method public abstract w(Ljava/lang/String;)V
.end method

.method public x(Ls9/b;)V
    .locals 0

    return-void
.end method
