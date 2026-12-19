.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation


# instance fields
.field final synthetic $jankStarted:Lkotlin/jvm/internal/v;

.field final synthetic $prevScrolling:Lkotlin/jvm/internal/v;

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/v;Lkotlin/jvm/internal/v;Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;->$prevScrolling:Lkotlin/jvm/internal/v;

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;->$jankStarted:Lkotlin/jvm/internal/v;

    iput-object p3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$State;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$State;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$State;->component1()Z

    move-result p2

    invoke-virtual {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$State;->component2()Z

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$State;->component3()Z

    move-result p1

    .line 2
    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;->$prevScrolling:Lkotlin/jvm/internal/v;

    iget-boolean v1, v1, Lkotlin/jvm/internal/v;->e:Z

    if-nez v1, :cond_0

    if-eqz p2, :cond_0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;->$jankStarted:Lkotlin/jvm/internal/v;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lkotlin/jvm/internal/v;->e:Z

    .line 4
    sget-object p1, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    sget-object v1, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->QUICK_SWITCH:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p1, v0, v1}, Lcom/honeyspace/common/performance/JankWrapper;->begin(Landroid/view/View;Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    if-eqz p2, :cond_1

    if-nez v0, :cond_1

    .line 5
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;->$jankStarted:Lkotlin/jvm/internal/v;

    iget-boolean v2, v0, Lkotlin/jvm/internal/v;->e:Z

    if-eqz v2, :cond_1

    .line 6
    iput-boolean p1, v0, Lkotlin/jvm/internal/v;->e:Z

    .line 7
    sget-object p1, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->QUICK_SWITCH:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p1, v0}, Lcom/honeyspace/common/performance/JankWrapper;->cancel(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    if-nez p2, :cond_2

    .line 8
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;->$jankStarted:Lkotlin/jvm/internal/v;

    iget-boolean v1, v0, Lkotlin/jvm/internal/v;->e:Z

    if-eqz v1, :cond_2

    .line 9
    iput-boolean p1, v0, Lkotlin/jvm/internal/v;->e:Z

    .line 10
    sget-object p1, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->QUICK_SWITCH:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p1, v0}, Lcom/honeyspace/common/performance/JankWrapper;->end(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    .line 11
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;->$prevScrolling:Lkotlin/jvm/internal/v;

    iput-boolean p2, p0, Lkotlin/jvm/internal/v;->e:Z

    .line 12
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 13
    check-cast p1, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$State;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;->emit(Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$State;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
