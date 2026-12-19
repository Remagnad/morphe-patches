.class public final Lpb/a;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lpb/a;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lpb/a;

    iget-object p0, p0, Lpb/a;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    invoke-direct {v0, p0, p2}, Lpb/a;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lpb/a;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpb/a;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpb/a;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpb/a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lpb/a;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    iget-object p0, p0, Lpb/a;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->I:Lpb/l;

    if-ne p1, v0, :cond_0

    invoke-static {}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->getInstance()Lcom/android/systemui/shared/system/TaskStackChangeListeners;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->unregisterTaskStackListener(Lcom/android/systemui/shared/system/TaskStackChangeListener;)V

    invoke-static {}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->getInstance()Lcom/android/systemui/shared/system/TaskStackChangeListeners;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->registerTaskStackListener(Lcom/android/systemui/shared/system/TaskStackChangeListener;)V

    const-wide/16 v0, 0x0

    const-string p1, "TaskbarRecentEnabled"

    invoke-virtual {p0, p1, v0, v1}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->d(Ljava/lang/String;J)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->getInstance()Lcom/android/systemui/shared/system/TaskStackChangeListeners;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->unregisterTaskStackListener(Lcom/android/systemui/shared/system/TaskStackChangeListener;)V

    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
