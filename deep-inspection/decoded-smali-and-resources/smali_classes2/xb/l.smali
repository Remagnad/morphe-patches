.class public final Lxb/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# instance fields
.field public final synthetic e:Lxb/m0;

.field public final synthetic h:Lkotlin/jvm/internal/z;

.field public final synthetic i:Z

.field public final synthetic j:I


# direct methods
.method public constructor <init>(Lxb/m0;Lkotlin/jvm/internal/z;ZI)V
    .locals 0

    iput-object p1, p0, Lxb/l;->e:Lxb/m0;

    iput-object p2, p0, Lxb/l;->h:Lkotlin/jvm/internal/z;

    iput-boolean p3, p0, Lxb/l;->i:Z

    iput p4, p0, Lxb/l;->j:I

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
    .locals 5

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lxb/l;->e:Lxb/m0;

    iget-object v0, p1, Lxb/m0;->A:Lxb/h;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v2, v0, Lxb/h;->d:Z

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    move v1, v3

    :cond_0
    iget-object v2, p0, Lxb/l;->h:Lkotlin/jvm/internal/z;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_1

    iget-object v0, v0, Lxb/h;->b:Lcom/honeyspace/sdk/HoneyState;

    if-nez v0, :cond_3

    :cond_1
    iget-object v0, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/HoneyState;

    goto :goto_0

    :cond_2
    iget-object v0, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/HoneyState;

    :cond_3
    :goto_0
    iget-boolean v1, p0, Lxb/l;->i:Z

    if-eqz v1, :cond_4

    iget-object v2, p1, Lxb/m0;->z:Lcom/honeyspace/sdk/HoneyState;

    goto :goto_1

    :cond_4
    move-object v2, v0

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "doOnEnd "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v1, :cond_5

    iget-object v1, p1, Lxb/m0;->z:Lcom/honeyspace/sdk/HoneyState;

    goto :goto_2

    :cond_5
    move-object v1, v0

    :goto_2
    invoke-virtual {p1, v1}, Lxb/m0;->doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V

    sget-object p1, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "[HS] EnterEditMode"

    iget p0, p0, Lxb/l;->j:I

    invoke-static {p1, p0}, Landroid/os/Trace;->endAsyncSection(Ljava/lang/String;I)V

    :cond_6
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
