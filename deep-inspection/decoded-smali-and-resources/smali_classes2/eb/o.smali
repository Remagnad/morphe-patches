.class public final Leb/o;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Leb/o0;


# direct methods
.method public constructor <init>(Leb/o0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/o;->e:Leb/o0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Leb/o;

    iget-object p0, p0, Leb/o;->e:Leb/o0;

    invoke-direct {p1, p0, p2}, Leb/o;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/content/Intent;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/o;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/o;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Leb/o;->e:Leb/o0;

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "observerScreenOff: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    iget-boolean v0, p1, Lhb/i0;->j0:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    iget-boolean p1, p1, Lhb/i0;->k0:Z

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p1

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v3

    const-string v4, "context"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "accessibilityUtils"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Leb/w2;->i()Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    iget-object v4, p1, Leb/w2;->j:Lhb/i0;

    const-string v5, "folderViewModel"

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lhb/i0;->e0()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p1, v0, v3, v2}, Leb/w2;->e(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)V

    goto :goto_0

    :cond_1
    iget-object p1, p1, Leb/w2;->j:Lhb/i0;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lhb/i0;->x0()V

    :goto_0
    invoke-virtual {p0}, Leb/o0;->m()Lj8/m0;

    iget-object p1, p0, Leb/o0;->n:Lbb/g;

    new-instance v0, Leb/g;

    const/4 v3, 0x2

    invoke-direct {v0, p0, v3}, Leb/g;-><init>(Leb/o0;I)V

    const/4 v3, 0x1

    invoke-static {p1, v3, v0}, Lj8/m0;->h(Lbb/g;ZLum/c;)V

    goto :goto_1

    :cond_2
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    :goto_1
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    iput-boolean v2, p1, Lhb/i0;->k0:Z

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->x:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->clear()V

    iget-object p0, p0, Leb/o0;->lockOperator:Lcom/honeyspace/ui/common/folderlock/LockOperator;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->clearTemporaryUnlocked()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_5
    const-string p0, "lockOperator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
