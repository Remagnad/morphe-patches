.class public final Lgf/p;
.super Lgf/h;
.source "SourceFile"


# instance fields
.field public final e:Ljava/util/ArrayList;

.field public final h:Lef/e0;

.field public final i:Lgf/f;

.field public final j:Landroid/content/Context;

.field public final k:Lmm/j;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Lef/e0;Lgf/f;Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lgf/h;-><init>()V

    iput-object p1, p0, Lgf/p;->e:Ljava/util/ArrayList;

    iput-object p2, p0, Lgf/p;->h:Lef/e0;

    iput-object p3, p0, Lgf/p;->i:Lgf/f;

    iput-object p4, p0, Lgf/p;->j:Landroid/content/Context;

    new-instance p1, Lgf/o;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lgf/o;-><init>(Lgf/p;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lgf/p;->k:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a()Lgf/f;
    .locals 0

    iget-object p0, p0, Lgf/p;->i:Lgf/f;

    return-object p0
.end method

.method public final b()Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lgf/p;->e:Ljava/util/ArrayList;

    return-object p0
.end method

.method public final c(Lcom/honeyspace/ui/common/widget/WidgetListData;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
    .locals 12

    const-string v0, "viewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lgf/p;->e:Ljava/util/ArrayList;

    invoke-static {v0, p1}, Lnm/m;->K0(Ljava/util/ArrayList;Ljava/lang/Object;)I

    move-result p1

    add-int/lit8 v1, p1, 0x1

    iput v1, p2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const-string v2, "widgetListData[indexOfData]"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, p1

    check-cast v3, Lcom/honeyspace/ui/common/widget/WidgetListData;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x3f

    const/4 v11, 0x0

    invoke-static/range {v3 .. v11}, Lcom/honeyspace/ui/common/widget/WidgetListData;->copy$default(Lcom/honeyspace/ui/common/widget/WidgetListData;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Ljava/util/ArrayList;Ljava/util/ArrayList;IILjava/lang/Object;)Lcom/honeyspace/ui/common/widget/WidgetListData;

    move-result-object p1

    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Lcom/honeyspace/ui/common/widget/WidgetListData;->setType(I)V

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget p1, p2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->notifyItemInserted(I)V

    return-void
.end method

.method public final d(Ljava/lang/String;Z)V
    .locals 11

    iget-object v0, p0, Lgf/p;->k:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/common/log/SALogging;

    iget-object v2, p0, Lgf/p;->j:Landroid/content/Context;

    const-string v3, "501"

    if-eqz p2, :cond_0

    const-string p0, "4010"

    goto :goto_0

    :cond_0
    const-string p0, "4011"

    :goto_0
    move-object v4, p0

    const-wide/16 v5, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x28

    const/4 v10, 0x0

    move-object v7, p1

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 4

    const-string v0, "parent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x4

    iget-object v1, p0, Lgf/p;->h:Lef/e0;

    const/4 v2, 0x0

    if-ne p2, v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lef/o;->k:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    const v3, 0x7f0d009c

    invoke-static {p2, v3, p1, v2, v0}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lef/o;

    iget-object p2, v1, Lef/e0;->k:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-virtual {p1, p2}, Lef/o;->c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    iget-object p2, v1, Lef/e0;->l:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    move-object v0, p1

    check-cast v0, Lef/p;

    iput-object p2, v0, Lef/o;->i:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    new-instance p2, Lgf/c;

    new-instance v0, Lgf/o;

    invoke-direct {v0, p0, v2}, Lgf/o;-><init>(Lgf/p;I)V

    invoke-direct {p2, p1, v0}, Lgf/c;-><init>(Lef/o;Lgf/o;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lef/q;->p:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    const v3, 0x7f0d009d

    invoke-static {p2, v3, p1, v2, v0}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lef/q;

    iget-object p2, v1, Lef/e0;->k:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-virtual {p1, p2}, Lef/q;->d(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p2

    new-instance v0, Lv1/d;

    const/16 v1, 0x14

    invoke-direct {v0, v1, p0, p1}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Lgf/g;

    invoke-direct {p2, p1}, Lgf/g;-><init>(Lef/q;)V

    :goto_0
    return-object p2
.end method
