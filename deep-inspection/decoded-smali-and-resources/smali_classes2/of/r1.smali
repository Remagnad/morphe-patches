.class public final Lof/r1;
.super Lof/n1;
.source "SourceFile"


# instance fields
.field public final h:Lkf/k;


# direct methods
.method public constructor <init>(Lof/n2;Lkf/k;)V
    .locals 2

    invoke-virtual {p2}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "binding.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lof/n1;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lof/r1;->h:Lkf/k;

    iget-object p0, p1, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object p2, p2, Lkf/k;->e:Lkf/a;

    invoke-virtual {p2, p0}, Lkf/a;->c(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    move-object p0, p2

    check-cast p0, Lkf/b;

    iget-object v0, p1, Lof/n2;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    iput-object v0, p0, Lkf/a;->k:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    iget-object v0, p1, Lof/n2;->j:Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {p2, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p2, p1, Lof/n2;->v:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p2, p0, Lkf/a;->l:Lcom/honeyspace/sdk/HoneySharedData;

    iget-object p1, p1, Lof/n2;->u:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iput-object p1, p0, Lkf/a;->m:Lcom/honeyspace/ui/common/util/VibratorUtil;

    return-void
.end method
