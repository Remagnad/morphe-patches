.class public final Lxf/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lxf/p;

.field public final synthetic h:Ljava/util/List;

.field public final synthetic i:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic j:Landroid/content/res/Configuration;

.field public final synthetic k:I

.field public final synthetic l:Z


# direct methods
.method public constructor <init>(Lxf/p;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Landroid/content/res/Configuration;IZ)V
    .locals 0

    iput-object p1, p0, Lxf/k;->e:Lxf/p;

    iput-object p2, p0, Lxf/k;->h:Ljava/util/List;

    iput-object p3, p0, Lxf/k;->i:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lxf/k;->j:Landroid/content/res/Configuration;

    iput p5, p0, Lxf/k;->k:I

    iput-boolean p6, p0, Lxf/k;->l:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "configurationChanged() finished. postLoadingScreen="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lxf/k;->h:Ljava/util/List;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lxf/k;->e:Lxf/p;

    invoke-static {p2, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p1

    new-instance p2, Lxf/j;

    iget v1, p0, Lxf/k;->k:I

    iget-boolean v2, p0, Lxf/k;->l:Z

    iget-object v3, p0, Lxf/k;->j:Landroid/content/res/Configuration;

    invoke-direct {p2, v0, v3, v1, v2}, Lxf/j;-><init>(Ljava/util/List;Landroid/content/res/Configuration;IZ)V

    invoke-interface {p1, p2}, Lcom/honeyspace/sdk/HoneySystemController;->runTheRest(Ljava/lang/Runnable;)V

    const/4 p1, 0x1

    const/4 p2, 0x0

    iget-object p0, p0, Lxf/k;->i:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, p2, p1, p2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
