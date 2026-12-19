.class public final Lgf/q;
.super Lgf/h;
.source "SourceFile"


# instance fields
.field public final e:Ljava/util/ArrayList;

.field public final h:Lef/g0;

.field public final i:Lgf/f;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Lef/g0;Lgf/f;)V
    .locals 0

    invoke-direct {p0}, Lgf/h;-><init>()V

    iput-object p1, p0, Lgf/q;->e:Ljava/util/ArrayList;

    iput-object p2, p0, Lgf/q;->h:Lef/g0;

    iput-object p3, p0, Lgf/q;->i:Lgf/f;

    return-void
.end method


# virtual methods
.method public final a()Lgf/f;
    .locals 0

    iget-object p0, p0, Lgf/q;->i:Lgf/f;

    return-object p0
.end method

.method public final b()Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lgf/q;->e:Ljava/util/ArrayList;

    return-object p0
.end method

.method public final c(Lcom/honeyspace/ui/common/widget/WidgetListData;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
    .locals 2

    const-string v0, "viewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lgf/q;->e:Ljava/util/ArrayList;

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput v1, p2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/widget/WidgetListData;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->setType(I)V

    if-eqz p1, :cond_1

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->h(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    :cond_1
    iget p1, p2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->notifyItemInserted(I)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 3

    const-string p2, "parent"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lef/q;->p:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    const v1, 0x7f0d009d

    const/4 v2, 0x0

    invoke-static {p2, v1, p1, v2, v0}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lef/q;

    iget-object p2, p0, Lgf/q;->h:Lef/g0;

    iget-object v0, p2, Lef/g0;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-virtual {p1, v0}, Lef/q;->d(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    invoke-virtual {p2}, Landroidx/databinding/ViewDataBinding;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p2

    new-instance v0, Lv1/d;

    const/16 v1, 0x15

    invoke-direct {v0, v1, p0, p1}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p0, Lgf/g;

    invoke-direct {p0, p1}, Lgf/g;-><init>(Lef/q;)V

    return-object p0
.end method
