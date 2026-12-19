.class public final Lse/g;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lse/j;

.field public final synthetic i:Lee/b;


# direct methods
.method public synthetic constructor <init>(Lse/j;Lee/b;I)V
    .locals 0

    iput p3, p0, Lse/g;->e:I

    iput-object p1, p0, Lse/g;->h:Lse/j;

    iput-object p2, p0, Lse/g;->i:Lee/b;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lse/g;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 23
    :pswitch_0
    invoke-virtual {p0}, Lse/g;->invoke()V

    return-object v0

    .line 24
    :goto_0
    invoke-virtual {p0}, Lse/g;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 9

    iget v0, p0, Lse/g;->e:I

    const/4 v1, 0x1

    iget-object v2, p0, Lse/g;->h:Lse/j;

    iget-object v4, p0, Lse/g;->i:Lee/b;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    iget-object v3, v2, Lse/j;->y:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    .line 2
    iget-object v5, v2, Lse/j;->p:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    .line 3
    iget-object p0, v4, Lee/b;->a:Ljava/util/List;

    .line 4
    invoke-static {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 5
    iget-boolean v0, v4, Lee/b;->d:Z

    .line 6
    invoke-virtual {v2}, Lse/r;->v()Z

    move-result v6

    invoke-static {p0, v0, v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isFreeFormStyle(Ljava/util/List;ZZ)Z

    move-result v6

    .line 7
    new-instance v7, Lse/f;

    .line 8
    iget-object p0, v2, Lse/j;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const/4 v0, 0x0

    .line 9
    invoke-direct {v7, v0, p0}, Lse/f;-><init>(ILcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    .line 10
    instance-of p0, v2, Lse/p;

    xor-int/lit8 v8, p0, 0x1

    .line 11
    invoke-virtual/range {v3 .. v8}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;->b(Lee/b;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ZLse/f;Z)V

    return-void

    .line 12
    :goto_0
    iget-object v3, v2, Lse/j;->y:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    .line 13
    iget-object v5, v2, Lse/j;->p:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    .line 14
    iget-object p0, v4, Lee/b;->a:Ljava/util/List;

    .line 15
    invoke-static {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 16
    iget-boolean v0, v4, Lee/b;->d:Z

    .line 17
    invoke-static {p0, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isRunningFreeForm(Ljava/util/List;Z)Z

    move-result v6

    .line 18
    new-instance v7, Lse/f;

    .line 19
    iget-object p0, v2, Lse/j;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 20
    invoke-direct {v7, v1, p0}, Lse/f;-><init>(ILcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    .line 21
    instance-of p0, v2, Lse/p;

    xor-int/lit8 v8, p0, 0x1

    .line 22
    invoke-virtual/range {v3 .. v8}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;->b(Lee/b;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ZLse/f;Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
