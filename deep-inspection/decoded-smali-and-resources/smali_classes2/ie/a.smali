.class public final synthetic Lie/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lie/f;

.field public final synthetic c:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Lie/f;Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;II)V
    .locals 0

    iput p4, p0, Lie/a;->a:I

    iput-object p1, p0, Lie/a;->b:Lie/f;

    iput-object p2, p0, Lie/a;->c:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    iput p3, p0, Lie/a;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 10

    const/4 v0, 0x0

    iget v1, p0, Lie/a;->d:I

    iget-object v2, p0, Lie/a;->c:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    iget v3, p0, Lie/a;->a:I

    iget-object p0, p0, Lie/a;->b:Lie/f;

    const-string v4, "this$0"

    packed-switch v3, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "apkRemoved"

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "apkRemoved = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0, v2, v1, v0}, Lie/f;->i(Landroid/view/View;IZ)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p1

    new-instance v0, Lie/a;

    const/4 v3, 0x1

    invoke-direct {v0, p0, v2, v1, v3}, Lie/a;-><init>(Lie/f;Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;II)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    iget-object v5, p1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->n:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v6, 0x0

    new-instance v7, Lue/i0;

    const/4 p0, 0x0

    invoke-direct {v7, p1, v1, v0, p0}, Lue/i0;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILjava/util/function/Consumer;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    return-void

    :goto_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "taskRemoved"

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "taskRemoved = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0, v2, v1, v0}, Lie/f;->i(Landroid/view/View;IZ)V

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
