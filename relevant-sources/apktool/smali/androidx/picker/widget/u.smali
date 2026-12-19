.class public abstract Landroidx/picker/widget/u;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "SourceFile"

# interfaces
.implements Landroidx/recyclerview/widget/g2;
.implements Lt1/d;
.implements Lx1/a;


# static fields
.field public static final synthetic t:I


# instance fields
.field public e:Lt1/h;

.field public final h:Landroid/content/Context;

.field public final i:I

.field public final j:Ly1/a;

.field public final k:Lm2/e;

.field public l:I

.field public m:Landroidx/picker/widget/a;

.field public n:Landroidx/picker/widget/b;

.field public o:I

.field public p:Landroidx/picker/widget/r;

.field public q:Lkotlinx/coroutines/DisposableHandle;

.field public final r:Landroidx/picker/widget/s;

.field public final s:Landroidx/picker/widget/s;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 8

    const-string v0, "init strategy="

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v2, 0xf

    iput v2, p0, Landroidx/picker/widget/u;->i:I

    iput v1, p0, Landroidx/picker/widget/u;->l:I

    const/4 v3, 0x0

    iput-object v3, p0, Landroidx/picker/widget/u;->m:Landroidx/picker/widget/a;

    iput-object v3, p0, Landroidx/picker/widget/u;->n:Landroidx/picker/widget/b;

    new-instance v4, Landroidx/picker/widget/s;

    invoke-direct {v4, p0, v1}, Landroidx/picker/widget/s;-><init>(Landroidx/picker/widget/u;I)V

    iput-object v4, p0, Landroidx/picker/widget/u;->r:Landroidx/picker/widget/s;

    new-instance v4, Landroidx/picker/widget/s;

    const/4 v5, 0x1

    invoke-direct {v4, p0, v5}, Landroidx/picker/widget/s;-><init>(Landroidx/picker/widget/u;I)V

    iput-object v4, p0, Landroidx/picker/widget/u;->s:Landroidx/picker/widget/s;

    iput-object p1, p0, Landroidx/picker/widget/u;->h:Landroid/content/Context;

    :try_start_0
    sget-object v4, Ls1/a;->e:[I

    invoke-virtual {p1, p2, v4, v1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x2

    :try_start_1
    invoke-virtual {p2, v4}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p2, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v5, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Landroidx/picker/widget/u;->i:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", roundedCorner="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lx1/b;->a(Lx1/a;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v7, v3

    move-object v3, p2

    move-object p2, v7

    goto :goto_0

    :catchall_0
    move-exception p0

    goto/16 :goto_5

    :catch_1
    move-exception v0

    move-object v4, v3

    move-object v3, p2

    move-object p2, v4

    goto :goto_0

    :catchall_1
    move-exception p0

    goto/16 :goto_4

    :catch_2
    move-exception p2

    move-object v0, p2

    move-object p2, v3

    move-object v4, p2

    :goto_0
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    :cond_0
    move-object v3, p2

    :goto_1
    const-class p2, Ld2/b;

    if-nez v3, :cond_1

    :try_start_4
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    :cond_1
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-array v2, v5, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    aput-object v3, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v2, v5, [Ljava/lang/Object;

    aput-object p1, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld2/b;
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/InstantiationException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_2

    :catch_3
    new-instance v0, Ld2/b;

    invoke-direct {v0, p1}, Ld2/b;-><init>(Landroid/content/Context;)V

    :goto_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "used appPickerContext: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lx1/b;->a(Lx1/a;Ljava/lang/String;)V

    invoke-virtual {p0, p0}, Landroidx/recyclerview/widget/RecyclerView;->setRecyclerListener(Landroidx/recyclerview/widget/g2;)V

    iget-object p1, v0, Ld2/b;->e:Lmm/j;

    invoke-virtual {p1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq2/a;

    iget-object p1, v0, Ld2/b;->d:Lmm/j;

    invoke-virtual {p1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lm2/e;

    iput-object p1, p0, Landroidx/picker/widget/u;->k:Lm2/e;

    :try_start_5
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    new-array v2, v5, [Ljava/lang/Class;

    aput-object p2, v2, v1

    invoke-virtual {p1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array p2, v5, [Ljava/lang/Object;

    aput-object v0, p2, v1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/picker/controller/strategy/Strategy;
    :try_end_5
    .catch Ljava/lang/ClassNotFoundException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/lang/InstantiationException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_3

    :catch_4
    new-instance p1, Landroidx/picker/controller/strategy/AppItemStrategy;

    invoke-direct {p1, v0}, Landroidx/picker/controller/strategy/AppItemStrategy;-><init>(Ld2/b;)V

    :goto_3
    new-instance p2, Ly1/a;

    invoke-direct {p2, p1}, Ly1/a;-><init>(Landroidx/picker/controller/strategy/Strategy;)V

    iput-object p2, p0, Landroidx/picker/widget/u;->j:Ly1/a;

    new-instance p1, Landroidx/picker/widget/p;

    invoke-direct {p1, p0, v5}, Landroidx/picker/widget/p;-><init>(Landroidx/picker/widget/u;I)V

    iget-object v0, p0, Landroidx/picker/widget/u;->k:Lm2/e;

    new-instance v1, Landroidx/picker/widget/f0;

    invoke-direct {v1, p0}, Landroidx/picker/widget/f0;-><init>(Landroid/view/ViewGroup;)V

    iput-object v1, v0, Lm2/e;->a:Landroidx/picker/widget/f0;

    new-instance v0, Landroidx/picker/widget/q;

    invoke-direct {v0, p0, p1}, Landroidx/picker/widget/q;-><init>(Landroidx/picker/widget/u;Landroidx/picker/widget/p;)V

    iget-object p0, p2, Ly1/a;->c:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :goto_4
    move-object p2, v3

    :goto_5
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    :cond_2
    throw p0
.end method


# virtual methods
.method public final e(Ln2/c;)Ln2/b;
    .locals 2

    iget-object p0, p0, Landroidx/picker/widget/u;->j:Ly1/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "appInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ly1/a;->b(Ln2/c;)Lp2/h;

    move-result-object p0

    instance-of p1, p0, Lp2/d;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    instance-of p1, p0, Lp2/c;

    if-eqz p1, :cond_0

    move-object p1, p0

    check-cast p1, Lp2/c;

    iget-object v1, p1, Lp2/c;->a:Ln2/d;

    invoke-interface {v1}, Ln2/d;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, "<this>"

    iget-object p1, p1, Lp2/c;->b:Ll2/b;

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lk2/b;

    invoke-direct {v1, p1, v0}, Lk2/b;-><init>(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)V

    const/4 p1, 0x1

    invoke-static {v0, v1, p1, v0}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    :cond_0
    check-cast p0, Lp2/d;

    invoke-interface {p0}, Lp2/d;->l()Ln2/b;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public abstract f()Lt1/c;
.end method

.method public abstract g()Landroidx/recyclerview/widget/x1;
.end method

.method public getAppDataList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ln2/b;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Landroidx/picker/widget/u;->j:Ly1/a;

    iget-object p0, p0, Ly1/a;->d:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getAppListOrder()I
    .locals 0

    iget p0, p0, Landroidx/picker/widget/u;->o:I

    return p0
.end method

.method public getLogTag()Ljava/lang/String;
    .locals 0

    const-string p0, "SeslAppPickerView"

    return-object p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Landroidx/picker/widget/u;->l:I

    return p0
.end method

.method public final h()V
    .locals 2

    new-instance v0, Lt1/h;

    invoke-virtual {p0}, Landroidx/picker/widget/u;->f()Lt1/c;

    move-result-object v1

    invoke-direct {v0, v1}, Lt1/h;-><init>(Lt1/c;)V

    iput-object v0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    iget v1, p0, Landroidx/picker/widget/u;->l:I

    invoke-virtual {p0, v1, v0}, Landroidx/picker/widget/u;->i(ILt1/h;)V

    invoke-virtual {p0}, Landroidx/picker/widget/u;->g()Landroidx/recyclerview/widget/x1;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    iget-object v0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    iget-object v0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lt1/h;->e:Lt1/c;

    iput-object p0, v0, Lt1/c;->n:Lt1/d;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->seslSetGoToTopEnabled(Z)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->seslSetFastScrollerEnabled(Z)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->seslSetFillBottomEnabled(Z)V

    return-void
.end method

.method public abstract i(ILt1/h;)V
.end method

.method public final j(Ljava/lang/String;Landroidx/picker/widget/t;)V
    .locals 1

    if-eqz p2, :cond_0

    iget-object v0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lt1/h;->e:Lt1/c;

    iput-object p2, v0, Lt1/c;->o:Landroidx/picker/widget/t;

    :cond_0
    iget-object p0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lt1/h;->getFilter()Landroid/widget/Filter;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/widget/Filter;->filter(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public final k(Ljava/util/List;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "submitList="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lx1/b;->c(Lx1/a;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object p0, p0, Landroidx/picker/widget/u;->j:Ly1/a;

    invoke-virtual {p0, v0}, Ly1/a;->f(Ljava/util/List;)V

    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onAttachedToWindow()V

    iget-object v0, p0, Landroidx/picker/widget/u;->s:Landroidx/picker/widget/s;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/c2;)V

    iget-object v0, p0, Landroidx/picker/widget/u;->r:Landroidx/picker/widget/s;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/c2;)V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onDetachedFromWindow()V

    iget-object v0, p0, Landroidx/picker/widget/u;->s:Landroidx/picker/widget/s;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/c2;)V

    iget-object v0, p0, Landroidx/picker/widget/u;->r:Landroidx/picker/widget/s;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/c2;)V

    return-void
.end method

.method public setAppListOrder(I)V
    .locals 3

    iput p1, p0, Landroidx/picker/widget/u;->o:I

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x0

    if-eq p1, v1, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance p1, Lz1/b;

    new-instance v1, Lz1/c;

    invoke-direct {v1, v0}, Lz1/c;-><init>(I)V

    invoke-direct {p1, v1}, Lz1/b;-><init>(Lz1/c;)V

    goto :goto_0

    :cond_1
    new-instance p1, Lz1/b;

    new-instance v0, Lz1/c;

    invoke-direct {v0, v1}, Lz1/c;-><init>(I)V

    invoke-direct {p1, v0}, Lz1/b;-><init>(Lz1/c;)V

    goto :goto_0

    :cond_2
    new-instance p1, Lz1/c;

    invoke-direct {p1, v0}, Lz1/c;-><init>(I)V

    goto :goto_0

    :cond_3
    new-instance p1, Lz1/c;

    invoke-direct {p1, v1}, Lz1/c;-><init>(I)V

    :goto_0
    iget-object p0, p0, Landroidx/picker/widget/u;->j:Ly1/a;

    iput-object p1, p0, Ly1/a;->f:Ljava/lang/Object;

    iget-object v0, p0, Ly1/a;->d:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-virtual {p0, v0, p1}, Ly1/a;->g(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method public setOnItemClickEventListener(Landroidx/picker/widget/a;)V
    .locals 1

    iput-object p1, p0, Landroidx/picker/widget/u;->m:Landroidx/picker/widget/a;

    iget-object p1, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    if-eqz p1, :cond_0

    new-instance p1, Landroidx/picker/widget/p;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Landroidx/picker/widget/p;-><init>(Landroidx/picker/widget/u;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public setOnStateChangeListener(Landroidx/picker/widget/b;)V
    .locals 0

    iput-object p1, p0, Landroidx/picker/widget/u;->n:Landroidx/picker/widget/b;

    return-void
.end method

.method public setSearchFilter(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/picker/widget/u;->j(Ljava/lang/String;Landroidx/picker/widget/t;)V

    return-void
.end method

.method public setStateAll(Z)V
    .locals 4

    iget-object v0, p0, Landroidx/picker/widget/u;->j:Ly1/a;

    iget-object v0, v0, Ly1/a;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object p0, p0, Landroidx/picker/widget/u;->k:Lm2/e;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "viewDataList"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lp2/h;

    instance-of v3, v3, Lp2/a;

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    check-cast v2, Lp2/a;

    if-eqz v2, :cond_6

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Lp2/c;

    if-eqz v3, :cond_2

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp2/c;

    invoke-virtual {v0}, Lp2/c;->j()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v0, v0, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    if-eqz v0, :cond_4

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/picker/features/observable/ObservableProperty;->setValueSilence(Ljava/lang/Object;)V

    goto :goto_2

    :cond_5
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    iget-object p1, v2, Lp2/a;->a:Landroidx/picker/loader/select/SelectableItem;

    invoke-virtual {p1, p0}, Landroidx/picker/features/observable/ObservableProperty;->setValue(Ljava/lang/Object;)V

    goto :goto_5

    :cond_6
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Ln2/f;

    if-eqz v3, :cond_7

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ln2/f;

    instance-of v2, v1, Lp2/c;

    if-eqz v2, :cond_a

    move-object v2, v1

    check-cast v2, Lp2/c;

    invoke-virtual {v2}, Lp2/c;->j()Z

    move-result v2

    if-eqz v2, :cond_a

    goto :goto_4

    :cond_a
    invoke-interface {v1}, Ln2/f;->n()Landroidx/picker/loader/select/SelectableItem;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/picker/features/observable/ObservableProperty;->setValueSilence(Ljava/lang/Object;)V

    goto :goto_4

    :cond_b
    iget-object p0, p0, Lm2/e;->a:Landroidx/picker/widget/f0;

    if-eqz p0, :cond_c

    iget-object p0, p0, Landroidx/picker/widget/f0;->e:Landroid/view/ViewGroup;

    check-cast p0, Landroidx/picker/widget/u;

    iget-object p0, p0, Landroidx/picker/widget/u;->n:Landroidx/picker/widget/b;

    if-eqz p0, :cond_c

    invoke-interface {p0, p1}, Landroidx/picker/widget/b;->b(Z)V

    :cond_c
    :goto_5
    return-void
.end method
