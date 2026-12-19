.class public Lqh/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lnn/b;
.implements Lnn/k;
.implements Lnn/m;
.implements Ltn/c0;
.implements Lkotlin/coroutines/CoroutineContext$Key;
.implements Lg1/b;
.implements Lte/b;
.implements Lte/d;
.implements Lg1/k;
.implements Ljc/a;
.implements Lk4/h0;
.implements Lk3/e;
.implements Lma/c;


# static fields
.field public static e:Lqh/a;

.field public static h:Lqh/a;

.field public static final i:Lqh/a;

.field public static final j:Lqh/a;

.field public static final k:Lqh/a;

.field public static final l:Lqh/a;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lqh/a;

    invoke-direct {v0}, Lqh/a;-><init>()V

    sput-object v0, Lqh/a;->i:Lqh/a;

    new-instance v0, Lqh/a;

    invoke-direct {v0}, Lqh/a;-><init>()V

    sput-object v0, Lqh/a;->j:Lqh/a;

    new-instance v0, Lqh/a;

    invoke-direct {v0}, Lqh/a;-><init>()V

    sput-object v0, Lqh/a;->k:Lqh/a;

    new-instance v0, Lqh/a;

    invoke-direct {v0}, Lqh/a;-><init>()V

    sput-object v0, Lqh/a;->l:Lqh/a;

    return-void
.end method

.method public synthetic constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lzf/b;Lzf/c;)V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;J)V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final q(Lqh/a;Ljava/util/List;Lg1/c0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p3, Lg1/e;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lg1/e;

    iget v1, v0, Lg1/e;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg1/e;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg1/e;

    invoke-direct {v0, p0, p3}, Lg1/e;-><init>(Lqh/a;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p0, v0, Lg1/e;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p3

    iget v1, v0, Lg1/e;->k:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v3, :cond_2

    if-ne v1, v2, :cond_1

    iget-object p1, v0, Lg1/e;->h:Ljava/util/Iterator;

    iget-object p2, v0, Lg1/e;->e:Ljava/io/Serializable;

    check-cast p2, Lkotlin/jvm/internal/z;

    :try_start_0
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p1, v0, Lg1/e;->e:Ljava/io/Serializable;

    check-cast p1, Ljava/util/List;

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lg1/g;

    const/4 v4, 0x0

    invoke-direct {v1, p1, p0, v4}, Lg1/g;-><init>(Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iput-object p0, v0, Lg1/e;->e:Ljava/io/Serializable;

    iput v3, v0, Lg1/e;->k:I

    invoke-virtual {p2, v1, v0}, Lg1/c0;->a(Lg1/g;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p3, :cond_4

    goto :goto_3

    :cond_4
    move-object p1, p0

    :goto_1
    new-instance p0, Lkotlin/jvm/internal/z;

    invoke-direct {p0}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object p2, p0

    :cond_5
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lum/c;

    :try_start_1
    iput-object p2, v0, Lg1/e;->e:Ljava/io/Serializable;

    iput-object p1, v0, Lg1/e;->h:Ljava/util/Iterator;

    iput v2, v0, Lg1/e;->k:I

    invoke-interface {p0, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p0, p3, :cond_5

    goto :goto_3

    :catchall_0
    move-exception p0

    iget-object v1, p2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    if-nez v1, :cond_6

    iput-object p0, p2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    goto :goto_2

    :cond_6
    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v1, p0}, Lk9/c;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_7
    iget-object p0, p2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Throwable;

    if-nez p0, :cond_8

    sget-object p3, Lmm/n;->a:Lmm/n;

    :goto_3
    return-object p3

    :cond_8
    throw p0
.end method

.method public static s(Lnn/h;Lnn/a;Lqn/e;)Ljava/net/Socket;
    .locals 4

    iget-object p0, p0, Lnn/h;->d:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lqn/b;

    invoke-virtual {v0, p1, v1}, Lqn/b;->g(Lnn/a;Lnn/d0;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lqn/b;->h:Ltn/u;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    if-eqz v1, :cond_0

    invoke-virtual {p2}, Lqn/e;->b()Lqn/b;

    move-result-object v1

    if-eq v0, v1, :cond_0

    iget-object p0, p2, Lqn/e;->n:Lrn/d;

    if-nez p0, :cond_2

    iget-object p0, p2, Lqn/e;->j:Lqn/b;

    iget-object p0, p0, Lqn/b;->n:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ne p0, v2, :cond_2

    iget-object p0, p2, Lqn/e;->j:Lqn/b;

    iget-object p0, p0, Lqn/b;->n:Ljava/util/ArrayList;

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ref/Reference;

    invoke-virtual {p2, v2, v3, v3}, Lqn/e;->c(ZZZ)Ljava/net/Socket;

    move-result-object v1

    iput-object v0, p2, Lqn/e;->j:Lqn/b;

    iget-object p1, v0, Lqn/b;->n:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_3
    :goto_1
    return-object v1
.end method

.method public static u(Lnn/h;Lnn/a;Lqn/e;Lnn/d0;)V
    .locals 2

    iget-object p0, p0, Lnn/h;->d:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lqn/b;

    invoke-virtual {v0, p1, p3}, Lqn/b;->g(Lnn/a;Lnn/d0;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    invoke-virtual {p2, v0, p0}, Lqn/e;->a(Lqn/b;Z)V

    :cond_1
    return-void
.end method

.method public static v()Landroid/app/ActivityOptions;
    .locals 9

    const-string v0, "Fail to get app launch activity option: "

    const-string v1, "ActivityOptionsWrapper"

    const-string v2, "setStartedFromWindowTypeLauncher"

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v3

    :try_start_0
    const-class v4, Landroid/app/ActivityOptions;

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    invoke-virtual {v4, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v5, [Ljava/lang/Object;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v5, v4, v8

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_1
    move-exception v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_2
    move-exception v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-object v3
.end method

.method public static w(I)Ljava/lang/String;
    .locals 2

    const-string v0, "screen"

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    if-eqz p0, :cond_1

    if-eq p0, v1, :cond_0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const-string p0, "401"

    goto :goto_0

    :cond_1
    const-string p0, "301"

    :goto_0
    return-object p0
.end method

.method public static x(Le2/g;Le2/h;)Z
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    invoke-interface {p0}, Le2/g;->a()Le2/e;

    move-result-object v1

    iget-object v2, p1, Le2/h;->e:Lh2/b;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    invoke-interface {p0}, Le2/g;->c()Le2/e;

    move-result-object v1

    iget-object v3, p1, Le2/h;->h:Lg2/a;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    invoke-interface {p0}, Le2/g;->d()Le2/e;

    move-result-object v1

    sget-object v3, Landroidx/picker/features/composable/title/a;->e:Landroidx/picker/features/composable/title/a;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    invoke-interface {p0}, Le2/g;->b()Le2/e;

    move-result-object p0

    iget-object p1, p1, Le2/h;->i:Landroidx/picker/features/composable/widget/d;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public static y(Landroid/content/ContextWrapper;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "com.samsung.android.voc"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "context.packageManager"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v3, 0x0

    :try_start_0
    invoke-static {v3, v4}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    const-string v3, "{\n                pm.get\u2026lags.of(0))\n            }"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    iget-boolean v2, v2, Landroid/content/pm/ApplicationInfo;->enabled:Z

    goto :goto_0

    :catch_0
    move v2, v0

    :goto_0
    if-eqz v2, :cond_1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v1
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getVersion: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "PackageUtils"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, -0x1

    :goto_1
    const-wide/32 v3, 0xa220268

    cmp-long p0, v1, v3

    if-ltz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method


# virtual methods
.method public A(Ljava/lang/Object;Lg1/q;)V
    .locals 5

    check-cast p1, Lj1/f;

    check-cast p1, Lj1/a;

    iget-object p0, p1, Lj1/a;->a:Ljava/util/Map;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "unmodifiableMap(preferencesMap)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Li1/e;->l()Li1/c;

    move-result-object p1

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj1/d;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, v1, Lj1/d;->a:Ljava/lang/String;

    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_0

    invoke-static {}, Li1/i;->z()Li1/h;

    move-result-object v2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->c()V

    iget-object v3, v2, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    check-cast v3, Li1/i;

    invoke-static {v3, v0}, Li1/i;->n(Li1/i;Z)V

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->a()Landroidx/datastore/preferences/protobuf/z;

    move-result-object v0

    check-cast v0, Li1/i;

    goto/16 :goto_1

    :cond_0
    instance-of v2, v0, Ljava/lang/Float;

    if-eqz v2, :cond_1

    invoke-static {}, Li1/i;->z()Li1/h;

    move-result-object v2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->c()V

    iget-object v3, v2, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    check-cast v3, Li1/i;

    invoke-static {v3, v0}, Li1/i;->o(Li1/i;F)V

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->a()Landroidx/datastore/preferences/protobuf/z;

    move-result-object v0

    check-cast v0, Li1/i;

    goto/16 :goto_1

    :cond_1
    instance-of v2, v0, Ljava/lang/Double;

    if-eqz v2, :cond_2

    invoke-static {}, Li1/i;->z()Li1/h;

    move-result-object v2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->c()V

    iget-object v0, v2, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    check-cast v0, Li1/i;

    invoke-static {v0, v3, v4}, Li1/i;->l(Li1/i;D)V

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->a()Landroidx/datastore/preferences/protobuf/z;

    move-result-object v0

    check-cast v0, Li1/i;

    goto/16 :goto_1

    :cond_2
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_3

    invoke-static {}, Li1/i;->z()Li1/h;

    move-result-object v2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->c()V

    iget-object v3, v2, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    check-cast v3, Li1/i;

    invoke-static {v3, v0}, Li1/i;->p(Li1/i;I)V

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->a()Landroidx/datastore/preferences/protobuf/z;

    move-result-object v0

    check-cast v0, Li1/i;

    goto :goto_1

    :cond_3
    instance-of v2, v0, Ljava/lang/Long;

    if-eqz v2, :cond_4

    invoke-static {}, Li1/i;->z()Li1/h;

    move-result-object v2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->c()V

    iget-object v0, v2, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    check-cast v0, Li1/i;

    invoke-static {v0, v3, v4}, Li1/i;->i(Li1/i;J)V

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->a()Landroidx/datastore/preferences/protobuf/z;

    move-result-object v0

    check-cast v0, Li1/i;

    goto :goto_1

    :cond_4
    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_5

    invoke-static {}, Li1/i;->z()Li1/h;

    move-result-object v2

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->c()V

    iget-object v3, v2, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    check-cast v3, Li1/i;

    invoke-static {v3, v0}, Li1/i;->j(Li1/i;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->a()Landroidx/datastore/preferences/protobuf/z;

    move-result-object v0

    check-cast v0, Li1/i;

    goto :goto_1

    :cond_5
    instance-of v2, v0, Ljava/util/Set;

    if-eqz v2, :cond_6

    invoke-static {}, Li1/i;->z()Li1/h;

    move-result-object v2

    invoke-static {}, Li1/g;->m()Li1/f;

    move-result-object v3

    check-cast v0, Ljava/util/Set;

    invoke-virtual {v3}, Landroidx/datastore/preferences/protobuf/w;->c()V

    iget-object v4, v3, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    check-cast v4, Li1/g;

    invoke-static {v4, v0}, Li1/g;->j(Li1/g;Ljava/util/Set;)V

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->c()V

    iget-object v0, v2, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    check-cast v0, Li1/i;

    invoke-static {v0, v3}, Li1/i;->k(Li1/i;Li1/f;)V

    invoke-virtual {v2}, Landroidx/datastore/preferences/protobuf/w;->a()Landroidx/datastore/preferences/protobuf/z;

    move-result-object v0

    check-cast v0, Li1/i;

    :goto_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroidx/datastore/preferences/protobuf/w;->c()V

    iget-object v2, p1, Landroidx/datastore/preferences/protobuf/w;->h:Landroidx/datastore/preferences/protobuf/z;

    check-cast v2, Li1/e;

    invoke-static {v2}, Li1/e;->j(Li1/e;)Landroidx/datastore/preferences/protobuf/o0;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroidx/datastore/preferences/protobuf/o0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "PreferencesSerializer does not support type: "

    invoke-static {p1, p2}, Lgi/k;->U(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    invoke-virtual {p1}, Landroidx/datastore/preferences/protobuf/w;->a()Landroidx/datastore/preferences/protobuf/z;

    move-result-object p0

    check-cast p0, Li1/e;

    invoke-virtual {p0}, Landroidx/datastore/preferences/protobuf/z;->a()I

    move-result p1

    sget-object v0, Landroidx/datastore/preferences/protobuf/o;->d:Ljava/util/logging/Logger;

    const/16 v0, 0x1000

    if-le p1, v0, :cond_8

    move p1, v0

    :cond_8
    new-instance v0, Landroidx/datastore/preferences/protobuf/n;

    invoke-direct {v0, p2, p1}, Landroidx/datastore/preferences/protobuf/n;-><init>(Lg1/q;I)V

    invoke-virtual {p0, v0}, Landroidx/datastore/preferences/protobuf/z;->c(Landroidx/datastore/preferences/protobuf/o;)V

    iget p0, v0, Landroidx/datastore/preferences/protobuf/n;->h:I

    if-lez p0, :cond_9

    invoke-virtual {v0}, Landroidx/datastore/preferences/protobuf/n;->e0()V

    :cond_9
    return-void
.end method

.method public a(Landroidx/lifecycle/MutableLiveData;Ljava/lang/String;Ljava/lang/CharSequence;)V
    .locals 2

    const-string p0, "descriptionData"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "format"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "label"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    new-array v0, p0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    invoke-static {v0, p0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "format(format, *args)"

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public b(Lfc/f;Lfc/i;)V
    .locals 0

    return-void
.end method

.method public c(Ll4/b;F)Ljava/lang/Object;
    .locals 11

    invoke-virtual {p1}, Ll4/b;->f0()I

    move-result p0

    const/4 p2, 0x1

    if-ne p0, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    invoke-virtual {p1}, Ll4/b;->N()V

    :cond_1
    invoke-virtual {p1}, Ll4/b;->c0()D

    move-result-wide v0

    invoke-virtual {p1}, Ll4/b;->c0()D

    move-result-wide v2

    invoke-virtual {p1}, Ll4/b;->c0()D

    move-result-wide v4

    invoke-virtual {p1}, Ll4/b;->f0()I

    move-result p0

    const/4 v6, 0x7

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    if-ne p0, v6, :cond_2

    invoke-virtual {p1}, Ll4/b;->c0()D

    move-result-wide v9

    goto :goto_1

    :cond_2
    move-wide v9, v7

    :goto_1
    if-eqz p2, :cond_3

    invoke-virtual {p1}, Ll4/b;->Y()V

    :cond_3
    cmpg-double p0, v0, v7

    if-gtz p0, :cond_4

    cmpg-double p0, v2, v7

    if-gtz p0, :cond_4

    cmpg-double p0, v4, v7

    if-gtz p0, :cond_4

    const-wide p0, 0x406fe00000000000L    # 255.0

    mul-double/2addr v0, p0

    mul-double/2addr v2, p0

    mul-double/2addr v4, p0

    cmpg-double p2, v9, v7

    if-gtz p2, :cond_4

    mul-double/2addr v9, p0

    :cond_4
    double-to-int p0, v9

    double-to-int p1, v0

    double-to-int p2, v2

    double-to-int v0, v4

    invoke-static {p0, p1, p2, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public d(Lfc/i;Lcom/honeyspace/sdk/source/entity/AppItem;)V
    .locals 0

    const-string p0, "item"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public e()V
    .locals 0

    return-void
.end method

.method public f(Ljava/util/ArrayList;Ljc/c;)V
    .locals 0

    return-void
.end method

.method public g(Landroidx/databinding/ViewStubProxy;Landroidx/lifecycle/LifecycleOwner;Lum/c;)V
    .locals 0

    const-string p0, "lifecycleOwner"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "inflatedSetter"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lie/t0;

    invoke-direct {p0, p2, p3}, Lie/t0;-><init>(Landroidx/lifecycle/LifecycleOwner;Lum/c;)V

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewStubProxy;->setOnInflateListener(Landroid/view/ViewStub$OnInflateListener;)V

    return-void
.end method

.method public h(ILandroid/view/View;)V
    .locals 2

    const-string p0, "taskLock"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of v0, p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_1

    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-virtual {p2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    instance-of p0, p2, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    if-eqz p0, :cond_2

    move-object v1, p2

    check-cast v1, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1, p1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setCustomSize(I)V

    :cond_3
    return-void
.end method

.method public i()Ljava/lang/String;
    .locals 0

    const-string p0, ""

    return-object p0
.end method

.method public j(Ljava/util/List;Ljava/util/List;ZZZZLum/a;Lg1/r;)V
    .locals 0

    const-string p0, "removed"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "updated"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public k(Lha/e;Lcom/honeyspace/sdk/source/entity/AppItem;)V
    .locals 0

    const-string p0, "item"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public l(Lfc/i;Lum/a;)V
    .locals 0

    return-void
.end method

.method public m(Ljava/util/List;)V
    .locals 0

    const-string p0, "positions"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public n(Landroid/view/View;)F
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result v0

    add-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x2

    int-to-float p0, v0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result v0

    add-float/2addr v0, p0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type android.view.View"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p0, p1

    sub-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    div-float/2addr p1, p0

    const/4 p0, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, p0, v0}, Lk9/c;->j(FFF)F

    move-result p0

    return p0
.end method

.method public o(Lha/e;Lr9/p;)V
    .locals 0

    return-void
.end method

.method public p()V
    .locals 0

    return-void
.end method

.method public r(Lk3/d;)Lk3/f;
    .locals 6

    new-instance p0, Ll3/g;

    iget-object v1, p1, Lk3/d;->a:Landroid/content/Context;

    iget-object v2, p1, Lk3/d;->b:Ljava/lang/String;

    iget-object v3, p1, Lk3/d;->c:Lf3/i0;

    iget-boolean v4, p1, Lk3/d;->d:Z

    iget-boolean v5, p1, Lk3/d;->e:Z

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ll3/g;-><init>(Landroid/content/Context;Ljava/lang/String;Lf3/i0;ZZ)V

    return-object p0
.end method

.method public t(ZLeb/c4;ZZ)Leb/b4;
    .locals 7

    sget-object p0, Leb/m3;->s:Leb/m3;

    sget-object v0, Leb/k3;->s:Leb/k3;

    sget-object v1, Leb/w3;->s:Leb/w3;

    const/4 v2, 0x0

    const-string v3, "Array contains no element matching the predicate."

    if-eqz p1, :cond_8

    if-eqz p4, :cond_0

    invoke-virtual {v0, p2}, Leb/k3;->J(Leb/c4;)Lmm/f;

    move-result-object p0

    goto :goto_1

    :cond_0
    if-eqz p3, :cond_1

    invoke-virtual {p0, p2}, Leb/m3;->J(Leb/c4;)Lmm/f;

    move-result-object p0

    goto :goto_1

    :cond_1
    invoke-static {}, Leb/x3;->values()[Leb/x3;

    move-result-object p0

    array-length p1, p0

    move v0, v2

    :goto_0
    if-ge v0, p1, :cond_7

    aget-object v4, p0, v0

    iget-object v5, v4, Leb/x3;->e:Ltm/a;

    invoke-virtual {v5, p2}, Ltm/a;->Y(Leb/c4;)Z

    move-result v5

    if-eqz v5, :cond_6

    iget-object p0, v4, Leb/x3;->e:Ltm/a;

    invoke-virtual {p0, p2}, Ltm/a;->J(Leb/c4;)Lmm/f;

    move-result-object p0

    :goto_1
    if-eqz p4, :cond_2

    invoke-virtual {v1, p2}, Leb/w3;->J(Leb/c4;)Lmm/f;

    move-result-object p1

    goto :goto_3

    :cond_2
    if-eqz p3, :cond_3

    sget-object p1, Leb/v3;->s:Leb/v3;

    invoke-virtual {p1, p2}, Leb/v3;->J(Leb/c4;)Lmm/f;

    move-result-object p1

    goto :goto_3

    :cond_3
    invoke-static {}, Leb/y3;->values()[Leb/y3;

    move-result-object p1

    array-length p3, p1

    :goto_2
    if-ge v2, p3, :cond_5

    aget-object p4, p1, v2

    iget-object v0, p4, Leb/y3;->e:Ltm/a;

    invoke-virtual {v0, p2}, Ltm/a;->Y(Leb/c4;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p1, p4, Leb/y3;->e:Ltm/a;

    invoke-virtual {p1, p2}, Ltm/a;->J(Leb/c4;)Lmm/f;

    move-result-object p1

    :goto_3
    new-instance p2, Leb/b4;

    iget-object p3, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    iget-object p4, p0, Lmm/f;->e:Ljava/lang/Object;

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    iget-object p1, p1, Lmm/f;->h:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-direct {p2, p1, p3, p4, p0}, Leb/b4;-><init>(FIIF)V

    goto/16 :goto_8

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0, v3}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_7
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0, v3}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    if-eqz p4, :cond_9

    invoke-virtual {v1, p2}, Leb/w3;->J(Leb/c4;)Lmm/f;

    move-result-object p1

    goto :goto_5

    :cond_9
    invoke-static {}, Leb/a4;->values()[Leb/a4;

    move-result-object p1

    array-length v1, p1

    move v4, v2

    :goto_4
    if-ge v4, v1, :cond_f

    aget-object v5, p1, v4

    iget-object v6, v5, Leb/a4;->e:Ltm/a;

    invoke-virtual {v6, p2}, Ltm/a;->Y(Leb/c4;)Z

    move-result v6

    if-eqz v6, :cond_e

    iget-object p1, v5, Leb/a4;->e:Ltm/a;

    invoke-virtual {p1, p2}, Ltm/a;->J(Leb/c4;)Lmm/f;

    move-result-object p1

    :goto_5
    if-eqz p4, :cond_a

    invoke-virtual {v0, p2}, Leb/k3;->J(Leb/c4;)Lmm/f;

    move-result-object p0

    goto :goto_7

    :cond_a
    if-eqz p3, :cond_b

    invoke-virtual {p0, p2}, Leb/m3;->J(Leb/c4;)Lmm/f;

    move-result-object p0

    goto :goto_7

    :cond_b
    invoke-static {}, Leb/z3;->values()[Leb/z3;

    move-result-object p0

    array-length p3, p0

    :goto_6
    if-ge v2, p3, :cond_d

    aget-object p4, p0, v2

    iget-object v0, p4, Leb/z3;->e:Ltm/a;

    invoke-virtual {v0, p2}, Ltm/a;->Y(Leb/c4;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object p0, p4, Leb/z3;->e:Ltm/a;

    invoke-virtual {p0, p2}, Ltm/a;->J(Leb/c4;)Lmm/f;

    move-result-object p0

    :goto_7
    new-instance p2, Leb/b4;

    iget-object p3, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    iget-object p4, p0, Lmm/f;->e:Ljava/lang/Object;

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    iget-object p1, p1, Lmm/f;->h:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-direct {p2, p1, p3, p4, p0}, Leb/b4;-><init>(FIIF)V

    :goto_8
    return-object p2

    :cond_c
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_d
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0, v3}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_f
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0, v3}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public z(Ljava/io/FileInputStream;)Lj1/a;
    .locals 5

    :try_start_0
    invoke-static {p1}, Li1/e;->m(Ljava/io/FileInputStream;)Li1/e;

    move-result-object p0
    :try_end_0
    .catch Landroidx/datastore/preferences/protobuf/d0; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x0

    new-array v0, p1, [Lj1/e;

    new-instance v1, Lj1/a;

    invoke-direct {v1, p1}, Lj1/a;-><init>(Z)V

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lj1/e;

    const-string v2, "pairs"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lj1/a;->b()V

    array-length v2, v0

    if-gtz v2, :cond_2

    invoke-virtual {p0}, Li1/e;->k()Ljava/util/Map;

    move-result-object p0

    const-string p1, "preferencesProto.preferencesMap"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Li1/i;

    const-string v2, "name"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "value"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Li1/i;->y()I

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, -0x1

    goto :goto_1

    :cond_0
    sget-object v3, Lj1/h;->a:[I

    invoke-static {v2}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v2

    aget v2, v3, v2

    :goto_1
    packed-switch v2, :pswitch_data_0

    :pswitch_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :pswitch_1
    new-instance p0, Lg1/a;

    const-string p1, "Value not set."

    invoke-direct {p0, p1}, Lg1/a;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_2
    new-instance v2, Lj1/d;

    invoke-direct {v2, v0}, Lj1/d;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Li1/i;->x()Li1/g;

    move-result-object p1

    invoke-virtual {p1}, Li1/g;->l()Landroidx/datastore/preferences/protobuf/a0;

    move-result-object p1

    const-string v0, "value.stringSet.stringsList"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lnm/m;->a1(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lj1/a;->e(Lj1/d;Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_3
    new-instance v2, Lj1/d;

    invoke-direct {v2, v0}, Lj1/d;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Li1/i;->w()Ljava/lang/String;

    move-result-object p1

    const-string v0, "value.string"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2, p1}, Lj1/a;->e(Lj1/d;Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_4
    new-instance v2, Lj1/d;

    invoke-direct {v2, v0}, Lj1/d;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Li1/i;->v()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lj1/a;->e(Lj1/d;Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_5
    invoke-static {v0}, Ltm/a;->S(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    invoke-virtual {p1}, Li1/i;->u()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Lj1/a;->e(Lj1/d;Ljava/lang/Object;)V

    goto/16 :goto_0

    :pswitch_6
    new-instance v2, Lj1/d;

    invoke-direct {v2, v0}, Lj1/d;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Li1/i;->s()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lj1/a;->e(Lj1/d;Ljava/lang/Object;)V

    goto/16 :goto_0

    :pswitch_7
    new-instance v2, Lj1/d;

    invoke-direct {v2, v0}, Lj1/d;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Li1/i;->t()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lj1/a;->e(Lj1/d;Ljava/lang/Object;)V

    goto/16 :goto_0

    :pswitch_8
    invoke-static {v0}, Ltm/a;->b(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    invoke-virtual {p1}, Li1/i;->q()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Lj1/a;->e(Lj1/d;Ljava/lang/Object;)V

    goto/16 :goto_0

    :pswitch_9
    new-instance p0, Lg1/a;

    const-string p1, "Value case is null."

    invoke-direct {p0, p1}, Lg1/a;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Lj1/a;

    iget-object p1, v1, Lj1/a;->a:Ljava/util/Map;

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    const-string v0, "unmodifiableMap(preferencesMap)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lnm/u;->B0(Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lj1/a;-><init>(Ljava/util/Map;Z)V

    return-object p0

    :cond_2
    aget-object p0, v0, p1

    const/4 p0, 0x0

    throw p0

    :catch_0
    move-exception p0

    new-instance p1, Lg1/a;

    invoke-direct {p1, p0}, Lg1/a;-><init>(Landroidx/datastore/preferences/protobuf/d0;)V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
