.class public final Lie/i1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lie/q1;


# direct methods
.method public synthetic constructor <init>(Lie/q1;I)V
    .locals 0

    iput p2, p0, Lie/i1;->e:I

    iput-object p1, p0, Lie/i1;->h:Lie/q1;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 8

    iget v0, p0, Lie/i1;->e:I

    iget-object v5, p0, Lie/i1;->h:Lie/q1;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {v5}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, v0, v0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->r(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;II)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :goto_0
    new-instance p0, Lie/u0;

    invoke-virtual {v5}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->m0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v5}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v3

    iget-object v0, v5, Lie/q1;->t:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {v0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v6

    iget-object v7, v5, Lie/q1;->h:Lcom/honeyspace/recents/OverviewEventHandler;

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lie/u0;-><init>(ILcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lie/q1;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/recents/OverviewEventHandler;)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
