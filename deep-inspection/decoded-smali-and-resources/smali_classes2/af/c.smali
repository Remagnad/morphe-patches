.class public final synthetic Laf/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/common/log/LogTag;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Laf/c;->e:I

    iput-object p1, p0, Laf/c;->h:Lcom/honeyspace/common/log/LogTag;

    iput-object p2, p0, Laf/c;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 7

    iget p1, p0, Laf/c;->e:I

    const/16 v0, 0x16

    const/16 v1, 0x3d

    const/16 v2, 0x15

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, "this$0"

    iget-object v6, p0, Laf/c;->i:Ljava/lang/Object;

    iget-object p0, p0, Laf/c;->h:Lcom/honeyspace/common/log/LogTag;

    packed-switch p1, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    check-cast p0, Laf/g;

    check-cast v6, Laf/e;

    invoke-static {p0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "$holder"

    invoke-static {v6, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Laf/g;->getItemCount()I

    move-result p1

    if-eq p1, v4, :cond_6

    if-eq p2, v0, :cond_0

    if-eq p2, v1, :cond_0

    if-eq p2, v2, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v6}, Landroidx/recyclerview/widget/t2;->getAbsoluteAdapterPosition()I

    move-result p1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {p0}, Laf/g;->getItemCount()I

    move-result v3

    iget-object v5, p0, Laf/g;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object p0, p0, Laf/g;->e:Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v6, 0x2

    if-eq p2, v2, :cond_4

    if-eq p2, v0, :cond_3

    if-eq p2, v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_2
    move v6, v4

    :goto_0
    invoke-virtual {p0, p1, v3, v6, v5}, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->b(IIILandroidx/recyclerview/widget/RecyclerView;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p0, p1, v3, v4, v5}, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->b(IIILandroidx/recyclerview/widget/RecyclerView;)V

    goto :goto_1

    :cond_4
    invoke-virtual {p0, p1, v3, v6, v5}, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->b(IIILandroidx/recyclerview/widget/RecyclerView;)V

    :cond_5
    :goto_1
    move v3, v4

    :cond_6
    :goto_2
    return v3

    :goto_3
    check-cast p0, Laf/j;

    check-cast v6, Lxe/c;

    invoke-static {p0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Laf/j;->a()Laf/g;

    move-result-object p1

    invoke-virtual {p1}, Laf/g;->getItemCount()I

    move-result p1

    if-eq p1, v4, :cond_9

    if-eq p2, v0, :cond_7

    if-eq p2, v1, :cond_7

    if-eq p2, v2, :cond_7

    goto :goto_4

    :cond_7
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, v6, Lxe/c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Laf/j;->a()Laf/g;

    move-result-object p0

    iget p0, p0, Laf/g;->l:I

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    :cond_8
    move v3, v4

    :cond_9
    :goto_4
    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
