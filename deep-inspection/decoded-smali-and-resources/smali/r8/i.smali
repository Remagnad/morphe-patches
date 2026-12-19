.class public final Lr8/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# instance fields
.field public final synthetic e:Lr8/n;

.field public final synthetic h:Lcom/honeyspace/sdk/HoneyScreen$Name;

.field public final synthetic i:Lcom/honeyspace/sdk/HoneyState;

.field public final synthetic j:Lcom/honeyspace/sdk/HoneyScreen;


# direct methods
.method public constructor <init>(Lr8/n;Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyScreen;)V
    .locals 0

    iput-object p1, p0, Lr8/i;->e:Lr8/n;

    iput-object p2, p0, Lr8/i;->h:Lcom/honeyspace/sdk/HoneyScreen$Name;

    iput-object p3, p0, Lr8/i;->i:Lcom/honeyspace/sdk/HoneyState;

    iput-object p4, p0, Lr8/i;->j:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 9

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "gotoScreenWithAnimation shouldOpen doOnEnd: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lr8/i;->h:Lcom/honeyspace/sdk/HoneyScreen$Name;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lr8/i;->e:Lr8/n;

    invoke-static {v1, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p1, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    iget-object v2, p0, Lr8/i;->i:Lcom/honeyspace/sdk/HoneyState;

    if-eq v0, p1, :cond_0

    sget-object v3, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne v0, v3, :cond_1

    :cond_0
    invoke-virtual {v1, v2}, Lr8/n;->setPreviousState(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_1
    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Lr8/n;->a(Lcom/honeyspace/sdk/HoneyScreen$Name;Z)V

    iget-object v4, v1, Lr8/n;->h:Ljava/util/HashMap;

    iget-object p0, p0, Lr8/i;->j:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_2

    const-string p0, "changed honey screen "

    invoke-static {v1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v3, v1, Lr8/n;->t:Z

    iget-object p0, v1, Lr8/n;->k:Lr8/o;

    iput-object v5, p0, Lr8/o;->c:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object v5, p0, Lr8/o;->d:Landroid/animation/ValueAnimator;

    goto :goto_1

    :cond_2
    iget-object v4, v1, Lr8/n;->i:Ljava/util/Stack;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    const/4 v7, 0x1

    xor-int/2addr v6, v7

    if-eqz v6, :cond_4

    iget-object v6, v1, Lr8/n;->k:Lr8/o;

    iget-object v6, v6, Lr8/o;->c:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyState;->getScreenName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v2

    if-ne p1, v2, :cond_3

    goto :goto_0

    :cond_3
    move v7, v3

    :goto_0
    invoke-virtual {v1, v7}, Lr8/n;->c(Z)V

    :cond_4
    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v2

    if-ne v2, p1, :cond_5

    invoke-virtual {v4}, Ljava/util/AbstractCollection;->clear()V

    :cond_5
    invoke-virtual {v4, p0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result p1

    if-eqz p1, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "[HS] OpenScreen::"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget v0, v1, Lr8/n;->s:I

    invoke-static {p1, v0}, Landroid/os/Trace;->endAsyncSection(Ljava/lang/String;I)V

    :cond_6
    iput-boolean v3, v1, Lr8/n;->t:Z

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->onShown()V

    iget-object p0, v1, Lr8/n;->k:Lr8/o;

    iput-object v5, p0, Lr8/o;->c:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object v5, p0, Lr8/o;->d:Landroid/animation/ValueAnimator;

    :goto_1
    return-void
.end method

.method public final onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
