.class public final Lcom/honeyspace/common/utils/CoroutineUtilKt$awaitEnd$2$listener$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/CoroutineUtilKt;->awaitEnd(Landroid/animation/Animator;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $cont:Lkotlinx/coroutines/CancellableContinuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/CancellableContinuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation
.end field

.field private endedSuccessfully:Z


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CancellableContinuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CancellableContinuation<",
            "-",
            "Lmm/n;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/CoroutineUtilKt$awaitEnd$2$listener$1;->$cont:Lkotlinx/coroutines/CancellableContinuation;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/common/utils/CoroutineUtilKt$awaitEnd$2$listener$1;->endedSuccessfully:Z

    return-void
.end method


# virtual methods
.method public final getEndedSuccessfully()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/common/utils/CoroutineUtilKt$awaitEnd$2$listener$1;->endedSuccessfully:Z

    return p0
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/honeyspace/common/utils/CoroutineUtilKt$awaitEnd$2$listener$1;->endedSuccessfully:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/animation/Animator;->removeListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-boolean p1, p0, Lcom/honeyspace/common/utils/CoroutineUtilKt$awaitEnd$2$listener$1;->endedSuccessfully:Z

    iget-object p0, p0, Lcom/honeyspace/common/utils/CoroutineUtilKt$awaitEnd$2$listener$1;->$cont:Lkotlinx/coroutines/CancellableContinuation;

    if-eqz p1, :cond_0

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-interface {p0, p1}, Lkotlin/coroutines/Continuation;->resumeWith(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-static {p0, v0, p1, v0}, Lkotlinx/coroutines/CancellableContinuation$DefaultImpls;->cancel$default(Lkotlinx/coroutines/CancellableContinuation;Ljava/lang/Throwable;ILjava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public final setEndedSuccessfully(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/common/utils/CoroutineUtilKt$awaitEnd$2$listener$1;->endedSuccessfully:Z

    return-void
.end method
