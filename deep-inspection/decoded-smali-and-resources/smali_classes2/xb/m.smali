.class public final Lxb/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# instance fields
.field public final synthetic e:Lxb/m0;

.field public final synthetic h:Z

.field public final synthetic i:Lkotlin/jvm/internal/z;

.field public final synthetic j:J

.field public final synthetic k:Z


# direct methods
.method public constructor <init>(Lxb/m0;ZLkotlin/jvm/internal/z;JZ)V
    .locals 0

    iput-object p1, p0, Lxb/m;->e:Lxb/m0;

    iput-boolean p2, p0, Lxb/m;->h:Z

    iput-object p3, p0, Lxb/m;->i:Lkotlin/jvm/internal/z;

    iput-wide p4, p0, Lxb/m;->j:J

    iput-boolean p6, p0, Lxb/m;->k:Z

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
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 5

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lxb/m;->i:Lkotlin/jvm/internal/z;

    iget-object v0, p0, Lxb/m;->e:Lxb/m0;

    iget-boolean v1, p0, Lxb/m;->h:Z

    if-eqz v1, :cond_0

    iget-object v2, v0, Lxb/m0;->z:Lcom/honeyspace/sdk/HoneyState;

    goto :goto_0

    :cond_0
    iget-object v2, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/sdk/HoneyState;

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "doOnStart "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v1, :cond_1

    iget-object p1, v0, Lxb/m0;->z:Lcom/honeyspace/sdk/HoneyState;

    goto :goto_1

    :cond_1
    iget-object p1, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/HoneyState;

    :goto_1
    iget-wide v1, p0, Lxb/m;->j:J

    iget-boolean p0, p0, Lxb/m;->k:Z

    invoke-virtual {v0, p1, v1, v2, p0}, Lxb/m0;->k(Lcom/honeyspace/sdk/HoneyState;JZ)V

    return-void
.end method
