.class public final synthetic Lie/f0;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I


# direct methods
.method public constructor <init>(ILjava/lang/Object;)V
    .locals 13

    iput p1, p0, Lie/f0;->e:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    const/4 v2, 0x1

    const-class v4, Lie/j0;

    const-string v5, "superFling"

    const-string v6, "superFling(I)Z"

    move-object v1, p0

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v8, 0x1

    const-class v10, Lie/u0;

    const-string v11, "isLockedTask"

    const-string v12, "isLockedTask(I)Z"

    move-object v7, p0

    move-object v9, p2

    invoke-direct/range {v7 .. v12}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x1

    const-class v3, Lie/u0;

    const-string v4, "onItemSwipeHorizontally"

    const-string v5, "onItemSwipeHorizontally(I)V"

    move-object v0, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 v7, 0x1

    const-class v9, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    const-string v10, "handleSubViewsFullscreenProgress"

    const-string v11, "handleSubViewsFullscreenProgress(F)V"

    move-object v6, p0

    move-object v8, p2

    invoke-direct/range {v6 .. v11}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    const/4 v1, 0x1

    const-class v3, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const-string v4, "handleTaskLaunchProgress"

    const-string v5, "handleTaskLaunchProgress(F)V"

    move-object v0, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    const/4 v7, 0x1

    const-class v9, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const-string v10, "setContentDescription"

    const-string v11, "setContentDescription(Ljava/lang/CharSequence;)V"

    move-object v6, p0

    move-object v8, p2

    invoke-direct/range {v6 .. v11}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(I)Ljava/lang/Boolean;
    .locals 1

    iget v0, p0, Lie/f0;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lie/j0;

    invoke-virtual {p0, p1}, Lie/f;->z(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :goto_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lie/u0;

    invoke-virtual {p0, p1}, Lie/u0;->c(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(F)V
    .locals 1

    iget v0, p0, Lie/f0;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    sget v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->v:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getRecentsView()Lie/f;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lie/f;->b(F)V

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->c(F)V

    :cond_1
    return-void

    :goto_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->c(F)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lie/f0;->e:I

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lie/u0;

    iget-object v1, p0, Lie/u0;->o:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lee/b;

    iget-object v2, v2, Lee/b;->a:Ljava/util/List;

    const/4 v3, 0x1

    iget-object v4, p0, Lie/u0;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    invoke-virtual {v4, v2, v3}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->n(Ljava/util/List;Z)V

    iget-object v2, p0, Lie/u0;->k:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isAccessibilityEnabled()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lee/b;

    iget-object v2, v2, Lee/b;->a:Ljava/util/List;

    invoke-virtual {p0, v2}, Lie/u0;->b(Ljava/util/List;)V

    :cond_0
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->notifyItemRemoved(I)V

    const/4 p1, 0x0

    invoke-virtual {p0}, Lie/u0;->getItemCount()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroidx/recyclerview/widget/k1;->notifyItemRangeChanged(II)V

    iget-object p1, p0, Lie/u0;->p:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->invalidateItemDecorations()V

    invoke-virtual {p0}, Lie/u0;->getItemCount()I

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lie/u0;->d()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p0, p0, Lie/u0;->x:Lum/a;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_1
    const-string p0, "finishRecentsScreen"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_0
    return-object v0

    :cond_3
    const-string p0, "recentsView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :pswitch_1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lie/f0;->b(F)V

    return-object v0

    :pswitch_2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lie/f0;->b(F)V

    return-object v0

    :pswitch_3
    check-cast p1, Ljava/lang/CharSequence;

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-object v0

    :pswitch_4
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lie/f0;->a(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :goto_1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lie/f0;->a(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
