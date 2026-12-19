.class public final Lpb/c;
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

    iput-object p1, p0, Lpb/c;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lpb/c;

    iget-object p0, p0, Lpb/c;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    invoke-direct {v0, p0, p2}, Lpb/c;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lpb/c;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpb/c;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpb/c;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpb/c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lpb/c;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    iget-object p0, p0, Lpb/c;->h:Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    iget v0, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->x:I

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->x:I

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->z:Landroid/content/SharedPreferences;

    const-string v1, "task_bark_recent_max_count"

    const/4 v2, 0x2

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iget v3, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->x:I

    const/4 v4, 0x1

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget v3, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->x:I

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    iget-boolean v1, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->C:Z

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iput-boolean v4, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->C:Z

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "is_recent_tips_shown"

    invoke-interface {p1, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_0
    iget-boolean p1, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->E:Z

    sget-object v1, Lmm/n;->a:Lmm/n;

    if-nez p1, :cond_2

    iput-boolean v4, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->E:Z

    return-object v1

    :cond_2
    iget p1, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->x:I

    if-le v0, p1, :cond_3

    const-string p1, "RecentCountDecreased"

    goto :goto_1

    :cond_3
    const-string p1, "Update"

    :goto_1
    const-wide/16 v2, 0x0

    invoke-static {p0, v2, v3, p1, v4}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->e(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;JLjava/lang/String;I)V

    return-object v1
.end method
