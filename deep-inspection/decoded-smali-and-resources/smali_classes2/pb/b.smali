.class public final Lpb/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lpb/b;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lpb/b;

    iget-object p0, p0, Lpb/b;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    invoke-direct {v0, p0, p2}, Lpb/b;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Lpb/b;->e:I

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lpb/b;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpb/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpb/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Lpb/b;->e:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-object p0, p0, Lpb/b;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    iget-boolean p1, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->A:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->A:Z

    const-wide/16 v0, 0x0

    const-string p1, "TaskBarFirstLoad"

    invoke-virtual {p0, p1, v0, v1}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->d(Ljava/lang/String;J)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    const/4 v0, 0x2

    const-wide/16 v1, 0xc8

    invoke-static {p0, v1, v2, p1, v0}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->e(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;JLjava/lang/String;I)V

    :cond_1
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
