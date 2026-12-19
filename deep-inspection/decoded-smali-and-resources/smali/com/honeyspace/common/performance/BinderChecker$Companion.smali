.class public final Lcom/honeyspace/common/performance/BinderChecker$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/performance/BinderChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/common/performance/BinderChecker$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$getCallers(Lcom/honeyspace/common/performance/BinderChecker$Companion;ILjava/lang/String;Lcom/honeyspace/common/performance/BinderChecker$Item;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/performance/BinderChecker$Companion;->getCallers(ILjava/lang/String;Lcom/honeyspace/common/performance/BinderChecker$Item;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$isHoneySpacePackage(Lcom/honeyspace/common/performance/BinderChecker$Companion;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/performance/BinderChecker$Companion;->isHoneySpacePackage(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private final areSamePackages(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const-string p0, "."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p2, v0

    :cond_0
    return p2
.end method

.method private final getCaller([Ljava/lang/StackTraceElement;I)Ljava/lang/String;
    .locals 1

    add-int/lit8 p2, p2, 0x9

    array-length p0, p1

    if-lt p2, p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    aget-object p0, p1, p2

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final getCallers(ILjava/lang/String;Lcom/honeyspace/common/performance/BinderChecker$Item;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "summary"

    const/4 v3, 0x0

    if-ltz p1, :cond_9

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const-string v6, "callStack"

    invoke-static {v0, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, v5}, Lcom/honeyspace/common/performance/BinderChecker$Companion;->getCaller([Ljava/lang/StackTraceElement;I)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_0

    goto/16 :goto_4

    :cond_0
    const-string v7, "\n"

    invoke-static {p2, v6, v7}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v5, :cond_1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v3, v6

    goto :goto_3

    :cond_1
    const-string v8, "all"

    invoke-static {p4, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_3

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/honeyspace/common/performance/BinderChecker$Item;->getMainCaller()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    :cond_2
    move v9, v4

    :goto_1
    if-eqz v9, :cond_8

    invoke-direct {p0, v7}, Lcom/honeyspace/common/performance/BinderChecker$Companion;->isHoneySpacePackage(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-virtual {p3, v7}, Lcom/honeyspace/common/performance/BinderChecker$Item;->setMainCaller(Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    invoke-static {p4, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    if-eqz v3, :cond_7

    invoke-direct {p0, v3, v6}, Lcom/honeyspace/common/performance/BinderChecker$Companion;->areSamePackages(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    goto :goto_3

    :cond_4
    invoke-direct {p0, v6}, Lcom/honeyspace/common/performance/BinderChecker$Companion;->isHoneySpacePackage(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {p3, v7}, Lcom/honeyspace/common/performance/BinderChecker$Item;->setMainCaller(Ljava/lang/String;)V

    goto :goto_4

    :cond_5
    invoke-virtual {p3}, Lcom/honeyspace/common/performance/BinderChecker$Item;->getMainCaller()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_6

    goto :goto_2

    :cond_6
    move v9, v4

    :goto_2
    if-eqz v9, :cond_8

    invoke-virtual {p3, v7}, Lcom/honeyspace/common/performance/BinderChecker$Item;->setMainCaller(Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Required value was null."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    :goto_3
    if-eq v5, p1, :cond_9

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_9
    :goto_4
    invoke-static {p4, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    invoke-virtual {p3}, Lcom/honeyspace/common/performance/BinderChecker$Item;->getMainCaller()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/honeyspace/common/performance/BinderChecker$Item;->setStackTrace(Ljava/lang/String;)V

    return-object v3
.end method

.method private final isHoneySpacePackage(Ljava/lang/String;)Z
    .locals 1

    const/4 p0, 0x0

    const-string v0, "com.honeyspace"

    invoke-static {p1, v0, p0}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    return p0
.end method
