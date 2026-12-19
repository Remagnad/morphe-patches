.class public final Lof/h0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;I)V
    .locals 0

    iput p2, p0, Lof/h0;->e:I

    iput-object p1, p0, Lof/h0;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lof/h0;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Lof/h0;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v0, Lof/a0;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "resources"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lof/j0;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p0}, Lof/j0;-><init>(ILjava/lang/Object;)V

    invoke-direct {v0, v1, v2}, Lof/a0;-><init>(Landroid/content/res/Resources;Lof/j0;)V

    return-object v0

    :pswitch_1
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->f(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    :pswitch_2
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->e(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lkf/k;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object v1, p0, Lkf/k;->n:Lcom/honeyspace/ui/common/entity/HoneyPot;

    :cond_0
    const-string p0, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot"

    invoke-static {v1, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1

    :pswitch_3
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->e(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lkf/k;

    move-result-object p0

    if-eqz p0, :cond_1

    iget-object v1, p0, Lkf/k;->k:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    :cond_1
    const-string p0, "null cannot be cast to non-null type com.honeyspace.ui.common.pagereorder.PageReorder"

    invoke-static {v1, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1

    :pswitch_4
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v1

    :cond_2
    const-string p0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel"

    invoke-static {v1, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    return-object v1

    :pswitch_5
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->h(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object p0

    return-object p0

    :pswitch_6
    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->findBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lkf/k;

    return-object p0

    :goto_0
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->e(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lkf/k;

    move-result-object p0

    if-eqz p0, :cond_3

    iget-object v1, p0, Lkf/k;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    :cond_3
    const-string p0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel"

    invoke-static {v1, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
