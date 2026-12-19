.class final Lcom/honeyspace/gesture/session/InputSession$2$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/session/InputSession;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;Ljava/util/List;Lcom/honeyspace/gesture/session/ActionListener;Lcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/entity/DeviceState;IZLcom/honeyspace/gesture/session/SettledListener;Lcom/honeyspace/common/utils/UserUnlockSource;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/session/InputSession;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/session/InputSession;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method

.method public static synthetic a(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/gesture/session/InputSession$2$1;->invoke$lambda$4(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static final invoke$lambda$4(Lum/c;Ljava/lang/Object;)Z
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/session/InputSession$2$1;->invoke(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)V
    .locals 7

    const-string v0, "activated"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/InputSession;->access$getActivatedConsumer$p(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    invoke-static {}, Lcom/honeyspace/gesture/session/InputSession;->access$getNOT_SET$cp()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 3
    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "inputConsumer activated: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-static {v0, p1}, Lcom/honeyspace/gesture/session/InputSession;->access$needPilferPointers(Lcom/honeyspace/gesture/session/InputSession;Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5
    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/InputSession;->access$getInputMonitor$p(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;->pilferPointers()V

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-static {v0, p1}, Lcom/honeyspace/gesture/session/InputSession;->access$setActivatedConsumer$p(Lcom/honeyspace/gesture/session/InputSession;Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)V

    .line 7
    iget-object p1, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-static {p1, v1}, Lcom/honeyspace/gesture/session/InputSession;->access$setNeedToFilterChildConsumer$p(Lcom/honeyspace/gesture/session/InputSession;Z)V

    .line 8
    iget-object p1, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-static {p1}, Lcom/honeyspace/gesture/session/InputSession;->access$getInputConsumers$p(Lcom/honeyspace/gesture/session/InputSession;)Ljava/util/List;

    move-result-object p1

    .line 9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 10
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    .line 11
    invoke-virtual {v3}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result v3

    xor-int/2addr v3, v1

    if-eqz v3, :cond_1

    .line 12
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 13
    :cond_2
    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    .line 14
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    .line 15
    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setCancelByActivated(Z)V

    .line 16
    invoke-static {p0}, Lcom/honeyspace/gesture/session/InputSession;->access$getActivatedConsumer$p(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SearcleInputConsumer"

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 17
    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->finishTaskMoveAnimation()V

    goto :goto_1

    .line 18
    :cond_4
    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/InputSession;->access$getInputConsumers$p(Lcom/honeyspace/gesture/session/InputSession;)Ljava/util/List;

    move-result-object v0

    iget-object v2, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    .line 19
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 20
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    .line 21
    invoke-static {v2}, Lcom/honeyspace/gesture/session/InputSession;->access$getActivatedConsumer$p(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 22
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 23
    :cond_6
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    .line 24
    invoke-virtual {v2, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setDelegateActivated(Z)V

    goto :goto_3

    :cond_7
    const-string v0, "RecentsScreen"

    const-string v2, "OtherActivity"

    const-string v3, "HomeScreen"

    .line 25
    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 26
    new-instance v2, Lcom/honeyspace/gesture/session/InputSession$2$1$5;

    iget-object v3, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-static {v3}, Lcom/honeyspace/gesture/session/InputSession;->access$getActivatedConsumer$p(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/honeyspace/gesture/session/InputSession$2$1$5;-><init>(Ljava/lang/Object;)V

    new-instance v3, Lcom/honeyspace/gesture/session/a;

    invoke-direct {v3, v2}, Lcom/honeyspace/gesture/session/a;-><init>(Lum/c;)V

    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 27
    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getTag()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/InputSession;->access$getActivatedConsumer$p(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 28
    iget-object p1, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-static {p1}, Lcom/honeyspace/gesture/session/InputSession;->access$getActivatedConsumer$p(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setCancelByActivated(Z)V

    .line 29
    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession$2$1;->this$0:Lcom/honeyspace/gesture/session/InputSession;

    invoke-static {p0}, Lcom/honeyspace/gesture/session/InputSession;->access$getActivatedConsumer$p(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->finishTaskMoveAnimation()V

    :cond_8
    return-void
.end method
