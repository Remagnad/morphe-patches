.class public final synthetic Lfd/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/Observer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lfd/d0;->a:I

    iput-object p2, p0, Lfd/d0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lfd/d0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Object;)V
    .locals 5

    iget v0, p0, Lfd/d0;->a:I

    const-string v1, "this$0"

    iget-object v2, p0, Lfd/d0;->c:Ljava/lang/Object;

    iget-object p0, p0, Lfd/d0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    check-cast p0, Lof/b5;

    check-cast v2, Lkf/m;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$this_bindViews"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WorkspacePotViewBinding.bindViews() : pageLoadCount = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    iget-object v1, p0, Lof/b5;->s:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v1, v3, v4, v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->useCoverData$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lof/b5;->x:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v0, :cond_1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getDefaultCoverHomePage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v3

    goto :goto_0

    :cond_1
    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getDefaultHomePage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_0
    const-string v1, "it"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_1
    iget-object v1, v2, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    if-ge v3, p1, :cond_3

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->notifyPageInserted(I)V

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lof/b5;->j()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;

    move-result-object p0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;->j:I

    const/4 p1, -0x1

    if-ne p0, p1, :cond_4

    goto :goto_2

    :cond_4
    move v0, p0

    :goto_2
    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->setUpPage(I)V

    return-void

    :pswitch_1
    check-cast p0, Lfd/h;

    check-cast v2, Lfd/v0;

    check-cast p1, Ljava/lang/Boolean;

    const-string p1, "$editAdapter"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual {v2}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    invoke-virtual {p0, p1, v0}, Lfd/h;->d(Ljava/util/ArrayList;Lcd/g;)V

    return-void

    :goto_3
    check-cast p0, Ly1/a;

    check-cast v2, Landroid/content/Context;

    check-cast p1, Lrh/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_9

    iget-object v0, p1, Lrh/a;->a:Ljava/lang/String;

    if-nez v0, :cond_5

    goto :goto_4

    :cond_5
    iget-object v1, p0, Ly1/a;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvh/c;

    if-nez v1, :cond_6

    const-string p0, "empty client for "

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "CommandLiveHost"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :cond_6
    iget-object v0, v1, Lvh/c;->a:Lwh/b;

    if-nez v0, :cond_7

    new-instance v0, Lwh/b;

    invoke-direct {v0, v2}, Lwh/b;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lvh/c;->a:Lwh/b;

    :cond_7
    iget-object v0, v1, Lvh/c;->a:Lwh/b;

    invoke-virtual {p0, p1}, Ly1/a;->c(Lrh/a;)Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-virtual {v0, p1}, Lwh/b;->setCommand(Lrh/a;)V

    :cond_8
    iget-object v0, v1, Lvh/c;->a:Lwh/b;

    iget-object v1, v1, Lvh/c;->c:Lo9/e;

    invoke-virtual {p0, v0, p1, v1}, Ly1/a;->a(Lwh/b;Lrh/a;Lo9/e;)V

    :cond_9
    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
