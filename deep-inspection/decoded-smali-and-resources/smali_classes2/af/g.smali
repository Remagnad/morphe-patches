.class public final Laf/g;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

.field public final h:Ljava/lang/String;

.field public i:Ljava/util/List;

.field public final j:Landroidx/recyclerview/widget/g;

.field public k:Landroidx/recyclerview/widget/RecyclerView;

.field public l:I

.field public m:Z


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;)V
    .locals 2

    const-string v0, "viewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    iput-object p1, p0, Laf/g;->e:Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

    const-string p1, "TaskSwitcherListAdapter"

    iput-object p1, p0, Laf/g;->h:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Laf/g;->i:Ljava/util/List;

    new-instance p1, Landroidx/recyclerview/widget/g;

    new-instance v0, Lnb/a;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lnb/a;-><init>(I)V

    invoke-direct {p1, p0, v0}, Landroidx/recyclerview/widget/g;-><init>(Landroidx/recyclerview/widget/k1;Lnb/a;)V

    iput-object p1, p0, Laf/g;->j:Landroidx/recyclerview/widget/g;

    const/4 p1, -0x1

    iput p1, p0, Laf/g;->l:I

    return-void
.end method


# virtual methods
.method public final a(Laf/e;)V
    .locals 2

    iget-object v0, p1, Laf/e;->e:Lxe/a;

    iget-object v0, v0, Lxe/a;->j:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t2;->getAbsoluteAdapterPosition()I

    move-result v0

    iput v0, p0, Laf/g;->l:I

    iget-object p1, p1, Laf/e;->e:Lxe/a;

    iget-object v0, p1, Lxe/a;->l:Lye/a;

    iget-object p0, p0, Laf/g;->e:Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

    if-eqz v0, :cond_0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->j:Lye/a;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_0
    iget-object p0, p1, Lxe/a;->k:Landroidx/constraintlayout/widget/ConstraintLayout;

    const p1, 0x7f080115

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    return-void
.end method

.method public final getItemCount()I
    .locals 0

    iget-object p0, p0, Laf/g;->i:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Laf/g;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Laf/g;->k:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 9

    check-cast p1, Laf/e;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Laf/g;->i:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lye/a;

    iget-object v1, p1, Laf/e;->e:Lxe/a;

    invoke-virtual {v1, v0}, Lxe/a;->c(Lye/a;)V

    iget-object v2, p0, Laf/g;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static {v2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Laf/f;

    iget-object v1, v1, Lxe/a;->e:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-direct {v6, p0, v1, v0, v2}, Laf/f;-><init>(Laf/g;Landroid/widget/ImageView;Lye/a;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    new-instance v1, Laf/c;

    const/4 v3, 0x0

    invoke-direct {v1, p0, p1, v3}, Laf/c;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object v0, p0, Laf/g;->e:Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getVisibleTasks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    :cond_0
    const-string v0, "com.sec.android.app.launcher"

    invoke-static {v2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Laf/g;->getItemCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    if-ne p2, v1, :cond_1

    iget-boolean p2, p0, Laf/g;->m:Z

    if-nez p2, :cond_1

    iput-boolean v1, p0, Laf/g;->m:Z

    iget-object p2, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    invoke-virtual {p0, p1}, Laf/g;->a(Laf/e;)V

    :cond_1
    iget-object p2, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    new-instance v0, Laf/d;

    invoke-direct {v0, p0, p1, v3}, Laf/d;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;I)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 2

    const-string p0, "parent"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    sget p2, Lxe/a;->n:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object p2

    const v0, 0x7f0d022d

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1, p2}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lxe/a;

    const-string p1, "inflate(\n            Lay\u2026          false\n        )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->setFocusable(I)V

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    new-instance p1, Laf/e;

    invoke-direct {p1, p0}, Laf/e;-><init>(Lxe/a;)V

    return-object p1
.end method

.method public final onViewAttachedToWindow(Landroidx/recyclerview/widget/t2;)V
    .locals 2

    check-cast p1, Laf/e;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/k1;->onViewAttachedToWindow(Landroidx/recyclerview/widget/t2;)V

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t2;->getAbsoluteAdapterPosition()I

    move-result v0

    iget v1, p0, Laf/g;->l:I

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t2;->getAbsoluteAdapterPosition()I

    move-result v0

    iget-object p0, p0, Laf/g;->e:Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

    iget v1, p0, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->m:I

    if-ne v0, v1, :cond_0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->n:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    :cond_1
    iget-object p0, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_2
    return-void
.end method
