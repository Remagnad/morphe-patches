.class public final Landroidx/picker/widget/d;
.super Landroidx/picker/widget/u;
.source "SourceFile"


# instance fields
.field public final u:Landroidx/picker/features/composable/ComposableStrategy;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Landroidx/picker/widget/u;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    iput v0, p0, Landroidx/picker/widget/u;->l:I

    :try_start_0
    sget-object v1, Ls1/a;->c:[I

    invoke-virtual {p1, p2, v1, v0, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    move-object p2, p1

    goto :goto_4

    :catch_0
    move-exception v1

    goto :goto_0

    :catchall_1
    move-exception p0

    goto :goto_4

    :catch_1
    move-exception p1

    move-object v1, p1

    move-object p1, p2

    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_0

    :goto_1
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_0
    if-nez p2, :cond_1

    :try_start_3
    const-class p1, Le2/i;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    :cond_1
    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Class;

    invoke-virtual {p1, p2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/picker/features/composable/ComposableStrategy;

    iput-object p1, p0, Landroidx/picker/widget/d;->u:Landroidx/picker/features/composable/ComposableStrategy;
    :try_end_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/InstantiationException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catch_2
    move-exception p1

    const-string p2, "used DefaultComposableStrategy"

    invoke-static {p0, p2}, Lx1/b;->c(Lx1/a;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_2

    const-string p2, "Unknown error"

    :cond_2
    invoke-static {p0, p2}, Lx1/b;->a(Lx1/a;Ljava/lang/String;)V

    sget-boolean p2, Lx1/b;->a:Z

    if-nez p2, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    new-instance p1, Le2/i;

    invoke-direct {p1}, Le2/i;-><init>()V

    iput-object p1, p0, Landroidx/picker/widget/d;->u:Landroidx/picker/features/composable/ComposableStrategy;

    :goto_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "use ComposableStrategy: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Landroidx/picker/widget/d;->u:Landroidx/picker/features/composable/ComposableStrategy;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lx1/b;->a(Lx1/a;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/picker/widget/u;->h()V

    return-void

    :goto_4
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    :cond_4
    throw p0
.end method


# virtual methods
.method public final f()Lt1/c;
    .locals 2

    new-instance v0, Lt1/i;

    iget-object v1, p0, Landroidx/picker/widget/u;->h:Landroid/content/Context;

    iget-object p0, p0, Landroidx/picker/widget/d;->u:Landroidx/picker/features/composable/ComposableStrategy;

    invoke-direct {v0, v1, p0}, Lt1/i;-><init>(Landroid/content/Context;Landroidx/picker/features/composable/ComposableStrategy;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/k1;->setHasStableIds(Z)V

    return-object v0
.end method

.method public final g()Landroidx/recyclerview/widget/x1;
    .locals 0

    new-instance p0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>()V

    return-object p0
.end method

.method public getLogTag()Ljava/lang/String;
    .locals 0

    const-string p0, "SeslAppPickerListView"

    return-object p0
.end method

.method public final i(ILt1/h;)V
    .locals 2

    :goto_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecorationAt(I)V

    goto :goto_0

    :cond_0
    new-instance p1, Lc2/d;

    iget v0, p0, Landroidx/picker/widget/u;->i:I

    iget-object v1, p0, Landroidx/picker/widget/u;->h:Landroid/content/Context;

    invoke-direct {p1, v1, v0}, Lc2/d;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    new-instance p1, Lc2/c;

    invoke-direct {p1, v1}, Lc2/c;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    new-instance p1, Lc2/b;

    invoke-direct {p1, v1}, Lc2/b;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    new-instance p1, Lc2/e;

    invoke-direct {p1, v1, p2}, Lc2/e;-><init>(Landroid/content/Context;Landroidx/recyclerview/widget/k1;)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    return-void
.end method
