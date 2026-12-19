.class public final Lcom/honeyspace/common/utils/BroadcastDispatcher;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/utils/BroadcastDispatcher$Companion;,
        Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/utils/BroadcastDispatcher$Companion;

.field private static final MAX_SECTION_LEN:I


# instance fields
.field private final broadcasts:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lmm/f;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final receivers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;",
            ">;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/utils/BroadcastDispatcher$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/BroadcastDispatcher$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->Companion:Lcom/honeyspace/common/utils/BroadcastDispatcher$Companion;

    const/16 v0, 0x64

    sput v0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->MAX_SECTION_LEN:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string p1, "BroadcastDispatcher"

    iput-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->tag:Ljava/lang/String;

    const/4 p1, 0x0

    const/4 p2, 0x6

    const/16 p3, 0x40

    const/4 v0, 0x0

    invoke-static {p3, v0, p1, p2, p1}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->broadcasts:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->receivers:Ljava/util/Map;

    return-void
.end method

.method public static final synthetic access$addToken(Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/common/utils/BroadcastToken;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->addToken(Lcom/honeyspace/common/utils/BroadcastToken;)V

    return-void
.end method

.method public static final synthetic access$getBroadcasts$p(Lcom/honeyspace/common/utils/BroadcastDispatcher;)Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->broadcasts:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/common/utils/BroadcastDispatcher;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getMAX_SECTION_LEN$cp()I
    .locals 1

    sget v0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->MAX_SECTION_LEN:I

    return v0
.end method

.method public static final synthetic access$removeToken(Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/common/utils/BroadcastToken;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->removeToken(Lcom/honeyspace/common/utils/BroadcastToken;)Z

    move-result p0

    return p0
.end method

.method private final addToken(Lcom/honeyspace/common/utils/BroadcastToken;)V
    .locals 6

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/BroadcastToken;->getActions()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget-object v4, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->receivers:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_0

    new-instance v5, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;

    invoke-direct {v5, p0, v3}, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;-><init>(Lcom/honeyspace/common/utils/BroadcastDispatcher;Ljava/lang/String;)V

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    check-cast v5, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;

    invoke-virtual {v5, p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher$Receiver;->addToken(Lcom/honeyspace/common/utils/BroadcastToken;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private final removeToken(Lcom/honeyspace/common/utils/BroadcastToken;)Z
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->receivers:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/common/utils/BroadcastDispatcher$removeToken$1;

    invoke-direct {v0, p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher$removeToken$1;-><init>(Lcom/honeyspace/common/utils/BroadcastToken;)V

    const-string p1, "<this>"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    move p1, v2

    goto :goto_0

    :cond_1
    return p1
.end method


# virtual methods
.method public final getBroadcasts(Lcom/honeyspace/common/utils/BroadcastToken;)Lkotlinx/coroutines/flow/Flow;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/utils/BroadcastToken;",
            ")",
            "Lkotlinx/coroutines/flow/Flow<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation

    const-string v0, "token"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->broadcasts:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v1, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$$inlined$filter$1;

    invoke-direct {v1, v0, p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$$inlined$filter$1;-><init>(Lkotlinx/coroutines/flow/Flow;Lcom/honeyspace/common/utils/BroadcastToken;)V

    new-instance v0, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$$inlined$map$1;

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$$inlined$map$1;-><init>(Lkotlinx/coroutines/flow/Flow;)V

    new-instance v1, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;-><init>(Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/common/utils/BroadcastToken;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onStart(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$4;

    invoke-direct {v1, p0, p1, v2}, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$4;-><init>(Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/common/utils/BroadcastToken;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onCompletion(Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final varargs invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lkotlinx/coroutines/flow/Flow<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation

    const-string v0, "actions"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/common/utils/BroadcastToken;

    array-length v1, p1

    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-direct {v0, p1}, Lcom/honeyspace/common/utils/BroadcastToken;-><init>([Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->getBroadcasts(Lcom/honeyspace/common/utils/BroadcastToken;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method
