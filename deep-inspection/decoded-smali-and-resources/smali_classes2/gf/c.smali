.class public final Lgf/c;
.super Lgf/b;
.source "SourceFile"


# instance fields
.field public final e:Lef/o;

.field public final h:Lum/a;


# direct methods
.method public constructor <init>(Lef/o;Lgf/o;)V
    .locals 2

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "binding.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lgf/b;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lgf/c;->e:Lef/o;

    iput-object p2, p0, Lgf/c;->h:Lum/a;

    return-void
.end method


# virtual methods
.method public final q(Landroidx/recyclerview/widget/k1;Ljava/util/ArrayList;Lgf/f;I)V
    .locals 6

    const-string v0, "adapter"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "widgetListData"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "bindingPool"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lgf/c;->e:Lef/o;

    iget-object v0, p1, Lef/o;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iget-object v1, p1, Lef/o;->e:Lef/i;

    iget-object v2, p1, Lef/o;->i:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    move-object v3, v1

    check-cast v3, Lef/j;

    iput-object v2, v3, Lef/i;->h:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iget-object v2, p1, Lef/o;->j:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-virtual {v1, v2}, Lef/i;->c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    iget-object v2, p1, Lef/o;->e:Lef/i;

    const-string p1, "binding.listExpand"

    invoke-static {v2, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Lgf/c;->h:Lum/a;

    move-object v1, p2

    move-object v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->c(Ljava/util/ArrayList;Lef/i;Lgf/f;ILum/a;)V

    return-void
.end method
