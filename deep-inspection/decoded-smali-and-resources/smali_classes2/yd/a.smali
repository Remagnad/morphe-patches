.class public final synthetic Lyd/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/common/log/LogTag;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;I)V
    .locals 0

    iput p2, p0, Lyd/a;->e:I

    iput-object p1, p0, Lyd/a;->h:Lcom/honeyspace/common/log/LogTag;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 4

    iget p1, p0, Lyd/a;->e:I

    const/4 v0, 0x1

    iget-object p0, p0, Lyd/a;->h:Lcom/honeyspace/common/log/LogTag;

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    check-cast p0, Lyd/b;

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lyd/c;->i:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    iget-object v1, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Z:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->f0:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-eq v2, v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->p:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lyd/b;->x:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_3

    :goto_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    iget-object v2, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->K:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-ne v2, v0, :cond_4

    invoke-virtual {p0}, Lyd/b;->d()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lyd/c;->l:Lyd/d;

    check-cast v2, Lgl/q;

    invoke-virtual {v2}, Lgl/q;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v2

    const-string v3, "IsTaskbarStashed"

    invoke-static {v2, v3}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    xor-int/2addr v2, v0

    invoke-virtual {p1, v2}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->m(Z)V

    if-eqz v2, :cond_4

    iget-boolean v2, p0, Lyd/b;->t:Z

    if-nez v2, :cond_4

    invoke-virtual {p0}, Lyd/b;->d()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p0}, Lyd/b;->c()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->j()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p1, v0, :cond_4

    invoke-virtual {p0}, Lyd/c;->a()Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->show()V

    iget-object p1, p0, Lyd/b;->q:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "is_task_bar_stash_tips_shown"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iput-boolean v0, p0, Lyd/b;->t:Z

    :cond_4
    :goto_1
    return v0

    :goto_2
    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->c(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
