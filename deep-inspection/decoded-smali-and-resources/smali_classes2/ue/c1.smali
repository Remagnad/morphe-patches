.class public final Lue/c1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Z

.field public final synthetic h:Ljava/lang/Runnable;

.field public final synthetic i:Lcom/android/systemui/shared/recents/model/Task;

.field public final synthetic j:Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;


# direct methods
.method public constructor <init>(ZLjava/lang/Runnable;Lcom/android/systemui/shared/recents/model/Task;Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-boolean p1, p0, Lue/c1;->e:Z

    iput-object p2, p0, Lue/c1;->h:Ljava/lang/Runnable;

    iput-object p3, p0, Lue/c1;->i:Lcom/android/systemui/shared/recents/model/Task;

    iput-object p4, p0, Lue/c1;->j:Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lue/c1;

    iget-boolean v1, p0, Lue/c1;->e:Z

    iget-object v2, p0, Lue/c1;->h:Ljava/lang/Runnable;

    iget-object v3, p0, Lue/c1;->i:Lcom/android/systemui/shared/recents/model/Task;

    iget-object v4, p0, Lue/c1;->j:Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lue/c1;-><init>(ZLjava/lang/Runnable;Lcom/android/systemui/shared/recents/model/Task;Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lue/c1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lue/c1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lue/c1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lue/c1;->e:Z

    if-eqz p1, :cond_0

    iget-object p0, p0, Lue/c1;->h:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lue/c1;->j:Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "info.targetView.context"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lge/b;->a:Ljava/lang/String;

    const-string v0, "<this>"

    iget-object p0, p0, Lue/c1;->i:Lcom/android/systemui/shared/recents/model/Task;

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget-object v0, p0, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->baseIntent:Landroid/content/Intent;

    iget p0, p0, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to launch task (task="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " userId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lge/b;->a(Ljava/lang/String;)V

    const p0, 0x7f130033

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
