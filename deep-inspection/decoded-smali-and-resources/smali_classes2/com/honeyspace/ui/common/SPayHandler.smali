.class public final Lcom/honeyspace/ui/common/SPayHandler;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/SPayHandler$Companion;
    }
.end annotation


# static fields
.field private static final ACTION_UPDATE_SPAY_HANDLER:Ljava/lang/String; = "com.sec.android.app.launcher.intent.action.UPDATE_SPAY_HANDLER"

.field public static final Companion:Lcom/honeyspace/ui/common/SPayHandler$Companion;

.field private static final EXTRA_DEFAULT_PAGE_SPAY_HANDLER:Ljava/lang/String; = "com.sec.android.app.launcher.intent.extra.CURRENT_DEFAULT_PAGE"

.field private static final EXTRA_UPDATE_SPAY_HANDLER:Ljava/lang/String; = "com.sec.android.app.launcher.intent.extra.SPAY_HANDLER_STATE"


# instance fields
.field private final context:Landroid/content/Context;

.field private currentHoneyState:Lcom/honeyspace/sdk/HoneyState;

.field private currentIndex:I

.field private final defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private defaultIndex:I

.field private final honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private lastCurrentDefaultPage:Z

.field private lastShow:Z

.field private paused:Z

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/SPayHandler$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/SPayHandler$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/SPayHandler;->Companion:Lcom/honeyspace/ui/common/SPayHandler$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneyScreenManager;)V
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

    const-string v0, "defaultDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyScreenManager"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/SPayHandler;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/SPayHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/ui/common/SPayHandler;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p4, p0, Lcom/honeyspace/ui/common/SPayHandler;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    const-string p1, "SPayHandler"

    iput-object p1, p0, Lcom/honeyspace/ui/common/SPayHandler;->tag:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/ui/common/SPayHandler;->defaultIndex:I

    iput p1, p0, Lcom/honeyspace/ui/common/SPayHandler;->currentIndex:I

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    iput-object p1, p0, Lcom/honeyspace/ui/common/SPayHandler;->currentHoneyState:Lcom/honeyspace/sdk/HoneyState;

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/SPayHandler;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/SPayHandler;->context:Landroid/content/Context;

    return-object p0
.end method

.method private final isCurrentDefaultPage()Z
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/SPayHandler;->currentIndex:I

    iget p0, p0, Lcom/honeyspace/ui/common/SPayHandler;->defaultIndex:I

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isNormalState()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/SPayHandler;->currentHoneyState:Lcom/honeyspace/sdk/HoneyState;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final updateSpayHandler(ZZZ)V
    .locals 9

    .line 6
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/SPayHandler;->paused:Z

    if-eqz v0, :cond_0

    if-nez p3, :cond_0

    .line 7
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "updateSpayHandler launcher activity is paused "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 8
    invoke-direct {p0}, Lcom/honeyspace/ui/common/SPayHandler;->isNormalState()Z

    move-result p3

    if-nez p3, :cond_1

    const-string p1, "CurrentStage is not Home, can\'t show spayHandler"

    .line 9
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    .line 10
    :cond_1
    iget-boolean p3, p0, Lcom/honeyspace/ui/common/SPayHandler;->lastShow:Z

    if-ne p3, p1, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/ui/common/SPayHandler;->lastCurrentDefaultPage:Z

    if-ne p3, p2, :cond_2

    .line 11
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "same state show="

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " currentDefaultPage="

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    .line 12
    :cond_2
    iput-boolean p1, p0, Lcom/honeyspace/ui/common/SPayHandler;->lastShow:Z

    .line 13
    iput-boolean p2, p0, Lcom/honeyspace/ui/common/SPayHandler;->lastCurrentDefaultPage:Z

    .line 14
    iget p3, p0, Lcom/honeyspace/ui/common/SPayHandler;->currentIndex:I

    iget v0, p0, Lcom/honeyspace/ui/common/SPayHandler;->defaultIndex:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "currentIndex : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", defaultIndex : "

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 15
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-string p3, "com.sec.android.app.launcher.intent.action.UPDATE_SPAY_HANDLER"

    .line 16
    invoke-virtual {v2, p3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string p3, "com.sec.android.app.launcher.intent.extra.SPAY_HANDLER_STATE"

    .line 17
    invoke-virtual {v2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p3, "com.sec.android.app.launcher.intent.extra.CURRENT_DEFAULT_PAGE"

    .line 18
    invoke-virtual {v2, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 19
    iget-object p3, p0, Lcom/honeyspace/ui/common/SPayHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v6, p0, Lcom/honeyspace/ui/common/SPayHandler;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v7, 0x0

    new-instance v8, Lcom/honeyspace/ui/common/SPayHandler$updateSpayHandler$1;

    const/4 v5, 0x0

    move-object v0, v8

    move-object v1, p0

    move v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/SPayHandler$updateSpayHandler$1;-><init>(Lcom/honeyspace/ui/common/SPayHandler;Landroid/content/Intent;ZZLkotlin/coroutines/Continuation;)V

    const/4 p0, 0x2

    const/4 p1, 0x0

    move-object v3, p3

    move-object v4, v6

    move-object v5, v7

    move-object v6, v8

    move v7, p0

    move-object v8, p1

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic updateSpayHandler$default(Lcom/honeyspace/ui/common/SPayHandler;ZZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler(ZZ)V

    return-void
.end method


# virtual methods
.method public final getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/SPayHandler;->currentHoneyState:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public final getCurrentIndex()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/SPayHandler;->currentIndex:I

    return p0
.end method

.method public final getDefaultIndex()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/SPayHandler;->defaultIndex:I

    return p0
.end method

.method public final getPaused()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/SPayHandler;->paused:Z

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/SPayHandler;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setCurrentHoneyState(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/SPayHandler;->currentHoneyState:Lcom/honeyspace/sdk/HoneyState;

    return-void
.end method

.method public final setCurrentIndex(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/SPayHandler;->currentIndex:I

    return-void
.end method

.method public final setDefaultIndex(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/SPayHandler;->defaultIndex:I

    return-void
.end method

.method public final setPaused(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/SPayHandler;->paused:Z

    return-void
.end method

.method public final updateSpayHandler()V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/SPayHandler;->paused:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    .line 2
    iget-object v2, p0, Lcom/honeyspace/ui/common/SPayHandler;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v2

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 3
    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/SPayHandler;->isCurrentDefaultPage()Z

    move-result v2

    .line 4
    invoke-direct {p0, v0, v2, v1}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler(ZZZ)V

    return-void
.end method

.method public final updateSpayHandler(ZZ)V
    .locals 1

    .line 5
    invoke-direct {p0}, Lcom/honeyspace/ui/common/SPayHandler;->isCurrentDefaultPage()Z

    move-result v0

    invoke-direct {p0, p1, v0, p2}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler(ZZZ)V

    return-void
.end method
