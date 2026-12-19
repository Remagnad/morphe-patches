.class public final Lcom/honeyspace/common/performance/BinderChecker;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/performance/BinderChecker$Companion;,
        Lcom/honeyspace/common/performance/BinderChecker$Item;,
        Lcom/honeyspace/common/performance/BinderChecker$ProxyHandler;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final CLASS_BINDER:Ljava/lang/String; = "android.os.Binder"

.field public static final CLASS_PROXY_TRANSACT_LISTENER:Ljava/lang/String; = "android.os.Binder$ProxyTransactListener"

.field public static final Companion:Lcom/honeyspace/common/performance/BinderChecker$Companion;

.field public static final LINE_PREFIX:Ljava/lang/String; = "  "

.field public static final MAX_DEPTH:I = 0x14

.field public static final METHOD_SET_PROXY_TRANSACT_LISTENER:Ljava/lang/String; = "setProxyTransactListener"

.field private static final NANO:J = 0xf4240L

.field public static final ON_TRANSACTION_ENDED:Ljava/lang/String; = "onTransactEnded"

.field public static final ON_TRANSACTION_STARTED:Ljava/lang/String; = "onTransactStarted"

.field public static final START_DEPTH:I = 0x9

.field private static sTraceBinderCallCount:I


# instance fields
.field private allowList:[Ljava/lang/String;

.field private binderOption:Ljava/lang/String;

.field private collector:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private enabled:Z

.field private level:Lcom/honeyspace/common/performance/Level;

.field private proxy:Ljava/lang/Object;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/performance/BinderChecker$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/performance/BinderChecker$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/performance/BinderChecker;->Companion:Lcom/honeyspace/common/performance/BinderChecker$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/performance/BinderChecker;->context:Landroid/content/Context;

    const-string p1, "BinderChecker"

    iput-object p1, p0, Lcom/honeyspace/common/performance/BinderChecker;->tag:Ljava/lang/String;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/performance/BinderChecker;->collector:Ljava/util/HashMap;

    sget-object p1, Lcom/honeyspace/common/performance/Level;->LOG:Lcom/honeyspace/common/performance/Level;

    iput-object p1, p0, Lcom/honeyspace/common/performance/BinderChecker;->level:Lcom/honeyspace/common/performance/Level;

    const-string p1, "summary"

    iput-object p1, p0, Lcom/honeyspace/common/performance/BinderChecker;->binderOption:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$collect(Lcom/honeyspace/common/performance/BinderChecker;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/performance/BinderChecker;->collect(Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

.method public static final synthetic access$getBinderOption$p(Lcom/honeyspace/common/performance/BinderChecker;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/performance/BinderChecker;->binderOption:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getEnabled$p(Lcom/honeyspace/common/performance/BinderChecker;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/common/performance/BinderChecker;->enabled:Z

    return p0
.end method

.method public static final synthetic access$getSTraceBinderCallCount$cp()I
    .locals 1

    sget v0, Lcom/honeyspace/common/performance/BinderChecker;->sTraceBinderCallCount:I

    return v0
.end method

.method public static final synthetic access$isContainsAllowList(Lcom/honeyspace/common/performance/BinderChecker;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/performance/BinderChecker;->isContainsAllowList(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$setSTraceBinderCallCount$cp(I)V
    .locals 0

    sput p0, Lcom/honeyspace/common/performance/BinderChecker;->sTraceBinderCallCount:I

    return-void
.end method

.method private final addProxyTransactListener()V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/common/performance/BinderChecker;->proxy:Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "android.os.Binder"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "android.os.Binder$ProxyTransactListener"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/Class;

    const-string v7, "setProxyTransactListener"

    invoke-virtual {v0, v7, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    new-instance v6, Lcom/honeyspace/common/performance/BinderChecker$ProxyHandler;

    invoke-direct {v6, p0}, Lcom/honeyspace/common/performance/BinderChecker$ProxyHandler;-><init>(Lcom/honeyspace/common/performance/BinderChecker;)V

    invoke-static {v2, v4, v6}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/common/performance/BinderChecker;->proxy:Ljava/lang/Object;

    new-array p0, v3, [Ljava/lang/Object;

    aput-object v2, p0, v5

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final collect(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 2

    sget-object v0, Lcom/honeyspace/common/performance/BinderChecker;->Companion:Lcom/honeyspace/common/performance/BinderChecker$Companion;

    invoke-static {v0, p1}, Lcom/honeyspace/common/performance/BinderChecker$Companion;->access$isHoneySpacePackage(Lcom/honeyspace/common/performance/BinderChecker$Companion;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_3

    move-object p1, p2

    :goto_0
    invoke-static {p1}, Ldn/n;->K0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/honeyspace/common/performance/BinderChecker;->collector:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    iget-object p0, p0, Lcom/honeyspace/common/performance/BinderChecker;->collector:Ljava/util/HashMap;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/common/performance/BinderChecker;->collector:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    add-long/2addr v0, p3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Required value was null."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "lastCaller is null"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final dump()V
    .locals 7

    iget-boolean v0, p0, Lcom/honeyspace/common/performance/BinderChecker;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/common/performance/BinderChecker;->collector:Ljava/util/HashMap;

    invoke-direct {p0, v0}, Lcom/honeyspace/common/performance/BinderChecker;->sortMapByKey(Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v0

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-wide/32 v3, 0xf4240

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    div-long/2addr v5, v3

    const-wide/16 v3, 0x0

    cmp-long v3, v5, v3

    if-lez v3, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    div-long/2addr v5, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "ms "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/common/performance/BinderChecker;->collector:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method private final isContainsAllowList(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/common/performance/BinderChecker;->allowList:[Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    array-length v0, v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v0, v2

    goto :goto_2

    :cond_2
    :goto_1
    move v0, v1

    :goto_2
    if-nez v0, :cond_8

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    move v0, v2

    goto :goto_4

    :cond_4
    :goto_3
    move v0, v1

    :goto_4
    if-eqz v0, :cond_5

    goto :goto_7

    :cond_5
    iget-object p0, p0, Lcom/honeyspace/common/performance/BinderChecker;->allowList:[Ljava/lang/String;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    array-length v0, p0

    move v3, v2

    :goto_5
    if-ge v3, v0, :cond_8

    aget-object v4, p0, v3

    invoke-static {p1, v4, v2}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_7

    invoke-static {p2, v4, v2}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_6

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_7
    :goto_6
    return v1

    :cond_8
    :goto_7
    return v2
.end method

.method private final sortMapByKey(Ljava/util/Map;)Ljava/util/LinkedHashMap;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    new-instance p0, Ljava/util/LinkedList;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    new-instance p1, Lcom/honeyspace/common/performance/BinderChecker$sortMapByKey$$inlined$sortByDescending$1;

    invoke-direct {p1}, Lcom/honeyspace/common/performance/BinderChecker$sortMapByKey$$inlined$sortByDescending$1;-><init>()V

    invoke-static {p0, p1}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_0
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method private final updateAllowList()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/common/performance/BinderChecker;->allowList:[Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    array-length v0, v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    iget-object v0, p0, Lcom/honeyspace/common/performance/BinderChecker;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/common/R$array;->binder_call_allow_list:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/common/performance/BinderChecker;->allowList:[Ljava/lang/String;

    :cond_3
    return-void
.end method


# virtual methods
.method public final disable()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/common/performance/BinderChecker;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/common/performance/BinderChecker;->dump()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/common/performance/BinderChecker;->enabled:Z

    return-void
.end method

.method public final enable(Lcom/honeyspace/common/performance/Level;Ljava/lang/String;)V
    .locals 1

    const-string v0, "level"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "binderOption"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/performance/BinderChecker;->level:Lcom/honeyspace/common/performance/Level;

    iput-object p2, p0, Lcom/honeyspace/common/performance/BinderChecker;->binderOption:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/common/performance/BinderChecker;->enabled:Z

    invoke-direct {p0}, Lcom/honeyspace/common/performance/BinderChecker;->updateAllowList()V

    invoke-direct {p0}, Lcom/honeyspace/common/performance/BinderChecker;->addProxyTransactListener()V

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/performance/BinderChecker;->tag:Ljava/lang/String;

    return-object p0
.end method
