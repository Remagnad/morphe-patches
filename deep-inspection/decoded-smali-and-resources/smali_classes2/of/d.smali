.class public final Lof/d;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V
    .locals 0

    iput p2, p0, Lof/d;->e:I

    iput-object p1, p0, Lof/d;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 8

    iget v0, p0, Lof/d;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Lof/d;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->b(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)Lkf/a;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object v1, p0, Lkf/a;->m:Lcom/honeyspace/ui/common/util/VibratorUtil;

    :cond_0
    return-object v1

    :pswitch_1
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->f(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->e(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->e(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "init pageId, rank = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", pageId = "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0

    :pswitch_2
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->b(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)Lkf/a;

    move-result-object p0

    if-eqz p0, :cond_2

    iget-object v1, p0, Lkf/a;->l:Lcom/honeyspace/sdk/HoneySharedData;

    :cond_2
    return-object v1

    :pswitch_3
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->b(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)Lkf/a;

    move-result-object p0

    if-eqz p0, :cond_3

    iget-object v1, p0, Lkf/a;->k:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    :cond_3
    return-object v1

    :pswitch_4
    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->findBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lkf/a;

    return-object p0

    :pswitch_5
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->d(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)I

    move-result v0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lof/j;

    invoke-direct {v5, p0, v0, v1}, Lof/j;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;ILkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :goto_1
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->b(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)Lkf/a;

    move-result-object p0

    if-eqz p0, :cond_4

    iget-object v1, p0, Lkf/a;->j:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    :cond_4
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
