.class public final Lcl/m;
.super Lcl/f;
.source "SourceFile"


# instance fields
.field public i:Lcom/samsung/android/cocktailbar/CocktailHostView;

.field public j:Landroid/view/View;

.field public k:Landroid/widget/RemoteViews;

.field public l:I

.field public m:Lcl/k;

.field public final n:Landroid/util/SparseArray;

.field public o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

.field public p:Z

.field public q:Landroid/os/Handler;

.field public r:I

.field public final s:Lcl/j;

.field public final t:Lcl/k;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcl/f;-><init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    const/4 p2, -0x1

    iput p2, p0, Lcl/m;->l:I

    iput-object p1, p0, Lcl/m;->m:Lcl/k;

    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, Lcl/m;->n:Landroid/util/SparseArray;

    iput-object p1, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcl/m;->p:Z

    iput-object p1, p0, Lcl/m;->q:Landroid/os/Handler;

    new-instance p1, Lcl/j;

    invoke-direct {p1, p2, p0}, Lcl/j;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lcl/m;->s:Lcl/j;

    new-instance p1, Lcl/k;

    invoke-direct {p1, p0}, Lcl/k;-><init>(Lcl/m;)V

    iput-object p1, p0, Lcl/m;->t:Lcl/k;

    return-void
.end method

.method public static q(Ljava/lang/StringBuilder;Landroid/view/View;)V
    .locals 3

    const-string v0, ","

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v1, "V="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->isLayoutRequested()Z

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_1
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.view.ViewRootImpl"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "<< END"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    check-cast p1, Landroid/view/View;

    invoke-static {p0, p1}, Lcl/m;->q(Ljava/lang/StringBuilder;Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "<< ERROR"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "m"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public final a(Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 9

    invoke-super {p0, p1}, Lcl/f;->a(Lcom/samsung/android/cocktailbar/Cocktail;)V

    iget-object p1, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->isPackageUpdated()Z

    move-result p1

    const/4 v0, 0x0

    const-string v1, "m"

    iget-object v2, p0, Lcl/f;->g:Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    const-string p1, ", P updated"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcl/m;->l()V

    goto :goto_3

    :cond_0
    iget-object p1, p0, Lcl/f;->c:Lcl/h;

    iget p1, p1, Lcl/d;->i:I

    const/4 v3, 0x1

    if-eq p1, v3, :cond_2

    const/4 v4, 0x4

    if-ne p1, v4, :cond_1

    goto :goto_0

    :cond_1
    move p1, v0

    goto :goto_1

    :cond_2
    :goto_0
    move p1, v3

    :goto_1
    if-nez p1, :cond_3

    iget-object p1, p0, Lcl/m;->k:Landroid/widget/RemoteViews;

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcl/m;->p:Z

    if-nez p1, :cond_3

    move p1, v3

    goto :goto_2

    :cond_3
    move p1, v0

    :goto_2
    if-eqz p1, :cond_4

    iput-boolean v3, p0, Lcl/f;->f:Z

    const-string p0, "\nSkip"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    :goto_3
    iget-object p1, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailInfo()Lcom/samsung/android/cocktailbar/CocktailInfo;

    move-result-object p1

    if-nez p1, :cond_5

    return-void

    :cond_5
    iget-object p1, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailInfo()Lcom/samsung/android/cocktailbar/CocktailInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/CocktailInfo;->getContentView()Landroid/widget/RemoteViews;

    move-result-object p1

    iput-object p1, p0, Lcl/m;->k:Landroid/widget/RemoteViews;

    if-nez p1, :cond_6

    const-string p0, "\nContentView null"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_6
    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object p1

    invoke-virtual {p1}, Lhk/f;->a()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, v2}, Lcl/m;->p(Ljava/lang/StringBuilder;)V

    iget-object v3, p0, Lcl/m;->k:Landroid/widget/RemoteViews;

    invoke-virtual {v3}, Landroid/widget/RemoteViews;->getLayoutId()I

    move-result v3

    iget v4, p0, Lcl/m;->l:I

    const/4 v5, 0x0

    if-ne v3, v4, :cond_7

    iget-boolean v4, p0, Lcl/m;->p:Z

    if-nez v4, :cond_7

    :try_start_0
    invoke-virtual {p0, p1, v2}, Lcl/m;->s(Landroid/content/Context;Ljava/lang/StringBuilder;)Landroid/view/View;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v6, v5

    goto :goto_4

    :catch_0
    move-exception v4

    move-object v6, v4

    move-object v4, v5

    goto :goto_4

    :cond_7
    move-object v4, v5

    move-object v6, v4

    :goto_4
    if-nez v4, :cond_d

    iget-object v7, p0, Lcl/f;->d:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v7, p0, Lcl/m;->n:Landroid/util/SparseArray;

    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v7

    if-nez v7, :cond_8

    iput-object v5, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    iget-object v7, p0, Lcl/m;->q:Landroid/os/Handler;

    if-eqz v7, :cond_b

    iget-object v8, p0, Lcl/m;->s:Lcl/j;

    invoke-virtual {v7, v8}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v5, p0, Lcl/m;->q:Landroid/os/Handler;

    goto :goto_5

    :cond_8
    iget-object v5, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    if-nez v5, :cond_9

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v5

    const v7, 0x7f0d0106

    iget-object v8, p0, Lcl/f;->c:Lcl/h;

    invoke-virtual {v5, v7, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    iget-object v5, p0, Lcl/f;->c:Lcl/h;

    const v7, 0x7f0a05ae

    invoke-virtual {v5, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    iput-object v5, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    iget-object v7, p0, Lcl/m;->t:Lcl/k;

    invoke-virtual {v5, v7}, Lp3/n;->setOnRefreshListener(Lp3/k;)V

    iget-object v5, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {v5, v0}, Lp3/n;->setEnabled(Z)V

    goto :goto_5

    :cond_9
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    if-eqz v5, :cond_a

    iget-object v7, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_a
    iget-object v5, p0, Lcl/f;->d:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    iget-object v7, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_b
    :goto_5
    invoke-virtual {p0, p1}, Lcl/m;->r(Landroid/content/Context;)V

    invoke-virtual {p0, v3}, Lcl/m;->k(I)V

    :try_start_1
    invoke-virtual {p0, p1, v3}, Lcl/m;->o(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_c

    const-string p1, "\ncontent null"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    invoke-virtual {p0, v4}, Lcl/m;->j(Landroid/view/View;)V

    invoke-virtual {p0, v2}, Lcl/m;->i(Ljava/lang/StringBuilder;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    :catch_1
    move-exception p1

    move-object v6, p1

    :cond_d
    :goto_6
    iput v3, p0, Lcl/m;->l:I

    if-eqz v6, :cond_e

    const-string p1, "Ex="

    invoke-static {v1, p1, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_e
    iget-object p1, p0, Lcl/m;->j:Landroid/view/View;

    if-eq p1, v4, :cond_f

    const-string p1, ", CV change"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcl/f;->d:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    iget-object v3, p0, Lcl/m;->j:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iput-object v4, p0, Lcl/m;->j:Landroid/view/View;

    :cond_f
    iget-object p1, p0, Lcl/f;->c:Lcl/h;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    iput-boolean v0, p0, Lcl/f;->f:Z

    iput-boolean v0, p0, Lcl/m;->p:Z

    const-string p0, " }"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final c()V
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcl/m;->m:Lcl/k;

    iget-object v1, p0, Lcl/m;->k:Landroid/widget/RemoteViews;

    if-eqz v1, :cond_0

    iget v2, p0, Lcl/m;->l:I

    invoke-virtual {v1, v2}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    :cond_0
    iput-object v0, p0, Lcl/m;->k:Landroid/widget/RemoteViews;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcl/f;->f:Z

    const/4 v0, -0x1

    iput v0, p0, Lcl/m;->l:I

    return-void
.end method

.method public final d(Lcom/samsung/android/cocktailbar/Cocktail;I)V
    .locals 2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    const/4 v1, 0x4

    if-ne p2, v1, :cond_1

    :cond_0
    iget-boolean v1, p0, Lcl/f;->f:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0, p1}, Lcl/m;->a(Lcom/samsung/android/cocktailbar/Cocktail;)V

    :cond_1
    iget-object p1, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    if-eqz p1, :cond_3

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lp3/n;->setRefreshing(Z)V

    if-ne p2, v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    iget-object p1, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {p1, v0}, Lp3/n;->setEnabled(Z)V

    iget-object p1, p0, Lcl/m;->q:Landroid/os/Handler;

    if-eqz p1, :cond_3

    iget-object p2, p0, Lcl/m;->s:Lcl/j;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcl/m;->q:Landroid/os/Handler;

    :cond_3
    return-void
.end method

.method public final e()V
    .locals 0

    invoke-super {p0}, Lcl/f;->e()V

    invoke-virtual {p0}, Lcl/m;->l()V

    return-void
.end method

.method public final f()V
    .locals 0

    invoke-virtual {p0}, Lcl/m;->l()V

    return-void
.end method

.method public final h(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method

.method public final i(Ljava/lang/StringBuilder;)V
    .locals 4

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    if-eqz v1, :cond_4

    const-string v1, ", add SW"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    iget-object v1, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string p1, "Edge.RefreshLayout"

    const-string v0, "putTargetView: view already in layout"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    iget-object v2, p1, Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;->T:Landroid/view/View;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    iget-object v3, p1, Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;->T:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    iput-object v1, p1, Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;->T:Landroid/view/View;

    invoke-virtual {p1, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_0
    iget-object p1, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_3

    iget-object v0, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_3
    iget-object p1, p0, Lcl/f;->d:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    iget-object p0, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_2

    :cond_4
    const-string v1, ", add B"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcl/f;->d:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    iget-object v1, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    if-eqz v1, :cond_6

    if-eqz p1, :cond_6

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-nez v2, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_6
    :goto_1
    iget-object p1, p0, Lcl/f;->d:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    iget-object p0, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    invoke-virtual {p1, p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_2
    return-void
.end method

.method public final j(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcl/f;->g:Ljava/lang/StringBuilder;

    const-string v1, ", B addView"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    iget-object v0, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/CocktailHostView;->removeAllViews()V

    iget-object p0, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    invoke-virtual {p0, p1}, Lcom/samsung/android/cocktailbar/CocktailHostView;->addView(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method public final k(I)V
    .locals 4

    iget-object v0, p0, Lcl/f;->g:Ljava/lang/StringBuilder;

    const-string v1, "\nCV id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " w="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v1}, Lcom/samsung/android/cocktailbar/Cocktail;->getProviderInfo()Lcom/samsung/android/cocktailbar/CocktailProviderInfo;

    move-result-object v1

    iget v1, v1, Lcom/samsung/android/cocktailbar/CocktailProviderInfo;->cocktailWidth:I

    const-string v2, ", lid="

    const-string v3, ", mlid="

    invoke-static {v0, v1, v2, p1, v3}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    iget p0, p0, Lcl/m;->l:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    return-void
.end method

.method public final l()V
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcl/m;->j:Landroid/view/View;

    iput-object v0, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    iput-object v0, p0, Lcl/m;->m:Lcl/k;

    iput-object v0, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    iget-object v1, p0, Lcl/m;->k:Landroid/widget/RemoteViews;

    if-eqz v1, :cond_0

    iget v2, p0, Lcl/m;->l:I

    invoke-virtual {v1, v2}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    iput-object v0, p0, Lcl/m;->k:Landroid/widget/RemoteViews;

    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcl/m;->l:I

    return-void
.end method

.method public final m(Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 4

    iget-object v0, p0, Lcl/m;->n:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    if-nez v1, :cond_0

    iput-boolean v2, p0, Lcl/m;->p:Z

    invoke-virtual {p0, p1}, Lcl/m;->a(Lcom/samsung/android/cocktailbar/Cocktail;)V

    :cond_0
    iget-object p1, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    if-eqz p1, :cond_2

    iget-object p1, p1, Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;->U:Landroid/util/ArraySet;

    invoke-virtual {p1}, Landroid/util/ArraySet;->clear()V

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_2

    iget-object v2, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;->setListViewId(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    if-eqz v0, :cond_2

    iput-boolean v2, p0, Lcl/m;->p:Z

    invoke-virtual {p0, p1}, Lcl/m;->a(Lcom/samsung/android/cocktailbar/Cocktail;)V

    :cond_2
    return-void
.end method

.method public final n(J)V
    .locals 2

    iget-object v0, p0, Lcl/m;->q:Landroid/os/Handler;

    if-nez v0, :cond_0

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcl/m;->q:Landroid/os/Handler;

    :cond_0
    iget-object v0, p0, Lcl/m;->q:Landroid/os/Handler;

    iget-object p0, p0, Lcl/m;->s:Lcl/j;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final o(Landroid/content/Context;I)Landroid/view/View;
    .locals 2

    iget v0, p0, Lcl/m;->l:I

    iget-object v1, p0, Lcl/f;->g:Ljava/lang/StringBuilder;

    if-ne p2, v0, :cond_0

    iget-boolean p2, p0, Lcl/m;->p:Z

    if-eqz p2, :cond_0

    const-string p2, ", R2 reapply"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcl/m;->k:Landroid/widget/RemoteViews;

    iget-object v0, p0, Lcl/m;->j:Landroid/view/View;

    iget-object v1, p0, Lcl/m;->m:Lcl/k;

    invoke-static {p2, p1, v0, v1}, Lcom/samsung/lib/edge/frameworkreflector/RemoteViewsReflector;->reapply(Landroid/widget/RemoteViews;Landroid/content/Context;Landroid/view/View;Lcom/samsung/lib/edge/frameworkreflector/RemoteViewsReflector$OnClickHandler;)V

    iget-object p0, p0, Lcl/m;->j:Landroid/view/View;

    goto :goto_0

    :cond_0
    const-string p2, ", R2 apply"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p2, Lcl/k;

    invoke-direct {p2, p0}, Lcl/k;-><init>(Lcl/m;)V

    iput-object p2, p0, Lcl/m;->m:Lcl/k;

    iget-object v0, p0, Lcl/m;->k:Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    invoke-static {v0, p1, v1, p2}, Lcom/samsung/lib/edge/frameworkreflector/RemoteViewsReflector;->apply(Landroid/widget/RemoteViews;Landroid/content/Context;Landroid/view/ViewGroup;Lcom/samsung/lib/edge/frameworkreflector/RemoteViewsReflector$OnClickHandler;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcl/m;->t(Landroid/view/View;)V

    move-object p0, p1

    :goto_0
    return-object p0
.end method

.method public final p(Ljava/lang/StringBuilder;)V
    .locals 3

    const-string v0, ","

    :try_start_0
    const-string v1, ", P="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcl/f;->c:Lcl/h;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcl/f;->c:Lcl/h;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_0

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_0
    iget-object v1, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    if-eqz v1, :cond_1

    const-string v1, ", B="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    invoke-virtual {v1}, Lcom/samsung/android/cocktailbar/CocktailHostView;->getHeight()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    invoke-virtual {v1}, Lcom/samsung/android/cocktailbar/CocktailHostView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_1

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_1
    iget-object v1, p0, Lcl/m;->j:Landroid/view/View;

    if-eqz v1, :cond_2

    const-string v1, ", C="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcl/m;->j:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcl/m;->j:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-eqz p0, :cond_2

    iget v1, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "\nPrint E"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "m"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method public final r(Landroid/content/Context;)V
    .locals 2

    iget-object v0, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/android/cocktailbar/CocktailHostView;

    iget-object v1, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-direct {v0, p1, v1}, Lcom/samsung/android/cocktailbar/CocktailHostView;-><init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V

    iput-object v0, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v0, p0}, Lcom/samsung/android/cocktailbar/CocktailHostView;->setCocktail(Lcom/samsung/android/cocktailbar/Cocktail;)V

    :goto_0
    return-void
.end method

.method public final s(Landroid/content/Context;Ljava/lang/StringBuilder;)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcl/m;->j:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcl/f;->f:Z

    if-nez v0, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcl/m;->j:Landroid/view/View;

    invoke-static {p1, v0}, Lcl/m;->q(Ljava/lang/StringBuilder;Landroid/view/View;)V

    const-string v0, "m"

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, ", zero H"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    iput-object p1, p0, Lcl/m;->j:Landroid/view/View;

    iput-object p1, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    return-object p1

    :cond_0
    const-string v0, ", R1 reapply"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcl/m;->k:Landroid/widget/RemoteViews;

    iget-object v0, p0, Lcl/m;->j:Landroid/view/View;

    iget-object v1, p0, Lcl/m;->m:Lcl/k;

    invoke-static {p2, p1, v0, v1}, Lcom/samsung/lib/edge/frameworkreflector/RemoteViewsReflector;->reapply(Landroid/widget/RemoteViews;Landroid/content/Context;Landroid/view/View;Lcom/samsung/lib/edge/frameworkreflector/RemoteViewsReflector$OnClickHandler;)V

    iget-object p1, p0, Lcl/m;->j:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    iget-object p0, p0, Lcl/m;->j:Landroid/view/View;

    return-object p0
.end method

.method public final t(Landroid/view/View;)V
    .locals 7

    iget-object v0, p0, Lcl/m;->n:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    const-string v2, "m"

    if-nez v1, :cond_0

    const-string p0, "updateRefreshScrollListener: target empty"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    if-nez p1, :cond_1

    const-string v4, "setRefreshScrollListener: invalid targetView"

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    instance-of v6, v5, Landroid/widget/AbsListView;

    if-nez v6, :cond_2

    goto :goto_1

    :cond_2
    check-cast v5, Landroid/widget/AbsListView;

    new-instance v6, Lcl/l;

    invoke-direct {v6, p0, v4}, Lcl/l;-><init>(Lcl/m;I)V

    invoke-virtual {v5, v6}, Landroid/widget/AbsListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final u(I)V
    .locals 1

    iget-object v0, p0, Lcl/m;->i:Lcom/samsung/android/cocktailbar/CocktailHostView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/samsung/android/cocktailbar/CocktailHostView;->viewDataChanged(I)V

    :cond_0
    iget-object p1, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lp3/n;->setRefreshing(Z)V

    iget-object p1, p0, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {p1, v0}, Lp3/n;->setEnabled(Z)V

    iget-object p1, p0, Lcl/m;->q:Landroid/os/Handler;

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcl/m;->s:Lcl/j;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcl/m;->q:Landroid/os/Handler;

    :cond_1
    return-void
.end method
