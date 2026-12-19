.class public final Lq2/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ll2/d;

.field public final b:Lm2/e;


# direct methods
.method public constructor <init>(Ll2/d;Lm2/e;)V
    .locals 1

    const-string v0, "dataLoader"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "selectStateLoader"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq2/b;->a:Ll2/d;

    iput-object p2, p0, Lq2/b;->b:Lm2/e;

    return-void
.end method

.method public static c(Lo2/b;)Lp2/f;
    .locals 2

    const-string v0, "groupAppData"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lp2/f;

    const-string v1, ""

    invoke-direct {v0, p0, v1}, Lp2/f;-><init>(Lo2/b;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public final a(Ln2/d;)Lp2/c;
    .locals 10

    const-string v0, "appInfoData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object v0

    new-instance v7, Lp2/c;

    new-instance v3, Ll2/b;

    new-instance v1, Lp2/b;

    const/4 v8, 0x1

    invoke-direct {v1, p1, v8}, Lp2/b;-><init>(Ln2/d;I)V

    iget-object v2, p0, Lq2/b;->a:Ll2/d;

    move-object v9, v2

    check-cast v9, Ll2/e;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "key"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v9, Ll2/e;->d:Landroid/support/v4/media/n;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Ll2/c;

    const/4 v5, 0x0

    invoke-direct {v4, v2, v0, v5}, Ll2/c;-><init>(Landroid/support/v4/media/n;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    invoke-direct {v3, v1, v2}, Ll2/b;-><init>(Landroidx/picker/features/observable/e;Lkotlinx/coroutines/flow/Flow;)V

    iget-object p0, p0, Lq2/b;->b:Lm2/e;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object v1

    new-instance v4, Landroidx/picker/loader/select/AppDataSelectableItem;

    new-instance v2, La2/c;

    const/16 v5, 0x9

    invoke-direct {v2, v5, p0, v1}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v4, p1, v2}, Landroidx/picker/loader/select/AppDataSelectableItem;-><init>(Ln2/d;Lum/c;)V

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lp2/c;-><init>(Ln2/d;Ll2/b;Landroidx/picker/loader/select/SelectableItem;ILum/c;)V

    invoke-interface {p1}, Ln2/d;->getLabel()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, v9, Ll2/e;->c:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string p1, "<get-labelMap>(...)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1

    iget-object p1, v9, Ll2/e;->b:Lk2/f;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Ln2/c;->h:Ljava/lang/String;

    invoke-static {v1}, Ldn/n;->s0(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/2addr v2, v8

    const-string v3, "can\'t find label for "

    const/4 v4, 0x0

    iget v5, v0, Ln2/c;->i:I

    iget-object v6, v0, Ln2/c;->e:Ljava/lang/String;

    if-eqz v2, :cond_0

    new-instance v2, Landroid/content/ComponentName;

    invoke-direct {v2, v6, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v5, v6}, Lk2/f;->a(ILjava/lang/String;)Landroid/content/pm/PackageManager;

    move-result-object v1

    :try_start_0
    invoke-virtual {v1, v2, v4}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v4

    const-string v5, "pm.getActivityInfo(componentName, 0)"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lx1/b;->c(Lx1/a;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v5, v6}, Lk2/f;->a(ILjava/lang/String;)Landroid/content/pm/PackageManager;

    move-result-object v1

    :try_start_1
    invoke-virtual {v1, v6, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    const-string v4, "pm.getApplicationInfo(packageName, 0)"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/String;
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lx1/b;->c(Lx1/a;Ljava/lang/String;)V

    :goto_0
    const-string v1, "Unknown"

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getAppLabel key="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", value="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lx1/b;->a(Lx1/a;Ljava/lang/String;)V

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v1

    :cond_1
    move-object p0, p1

    check-cast p0, Ljava/lang/String;

    :cond_2
    invoke-virtual {v7, p0}, Lp2/c;->setLabel(Ljava/lang/String;)V

    return-object v7
.end method

.method public final b(Lo2/a;Ljava/util/List;)Lp2/e;
    .locals 3

    const-string v0, "appData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewDataList"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lp2/c;

    iget-object v1, v1, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lq2/b;->b:Lm2/e;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Landroidx/picker/loader/select/CategorySelectableItem;

    new-instance v1, La2/c;

    const/16 v2, 0x8

    invoke-direct {v1, v2, p0, p1}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {p2, v0, v1}, Landroidx/picker/loader/select/CategorySelectableItem;-><init>(Ljava/util/List;Lum/c;)V

    iget-object p0, p0, Lm2/e;->c:Ljava/util/LinkedHashMap;

    iget-object v0, p1, Lo2/a;->a:Ln2/c;

    invoke-virtual {p0, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/picker/loader/select/CategorySelectableItem;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroidx/picker/loader/select/CategorySelectableItem;->dispose()V

    :cond_2
    invoke-interface {p0, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lnm/o;->e:Lnm/o;

    new-instance v0, Lp2/e;

    invoke-static {p0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-direct {v0, p1, p2, p0}, Lp2/e;-><init>(Lo2/a;Landroidx/picker/loader/select/CategorySelectableItem;Ljava/util/ArrayList;)V

    return-object v0
.end method
