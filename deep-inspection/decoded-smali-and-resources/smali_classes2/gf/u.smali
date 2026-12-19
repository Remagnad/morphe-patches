.class public final Lgf/u;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lgf/a0;


# direct methods
.method public synthetic constructor <init>(Lgf/a0;I)V
    .locals 0

    iput p2, p0, Lgf/u;->e:I

    iput-object p1, p0, Lgf/u;->h:Lgf/a0;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;)V
    .locals 8

    iget v0, p0, Lgf/u;->e:I

    iget-object p0, p0, Lgf/u;->h:Lgf/a0;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lgf/a0;->h(Ljava/util/ArrayList;)Lgf/h;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "observeWidgetData: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lgf/a0;->p:Lef/g0;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lgf/a0;->e()Lgf/f;

    move-result-object v4

    iget-object v1, v0, Lef/g0;->l:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ExpandedWidgetViewTablet;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v0, Lef/g0;->j:Lef/c0;

    iget-object v3, v2, Lef/c0;->e:Lef/i;

    iget-object v5, v0, Lef/g0;->o:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    move-object v6, v3

    check-cast v6, Lef/j;

    iput-object v5, v6, Lef/i;->h:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iget-object v0, v0, Lef/g0;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-virtual {v3, v0}, Lef/i;->c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    iget-object v0, v2, Lef/c0;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    const-string v3, "this.listExpand"

    iget-object v5, v2, Lef/c0;->e:Lef/i;

    invoke-static {v5, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x0

    new-instance v7, Lgf/a;

    const/4 v2, 0x1

    invoke-direct {v7, v2, v1}, Lgf/a;-><init>(ILjava/lang/Object;)V

    move-object v1, v0

    move-object v2, p1

    move-object v3, v5

    move v5, v6

    move-object v6, v7

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->c(Ljava/util/ArrayList;Lef/i;Lgf/f;ILum/a;)V

    goto :goto_1

    :cond_0
    const-string p0, "listViewBindingTablet"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "observeSelectedWidgetData: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lgf/u;->e:I

    iget-object v2, p0, Lgf/u;->h:Lgf/a0;

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lgf/u;->a(Ljava/util/ArrayList;)V

    return-object v0

    :pswitch_1
    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lgf/u;->a(Ljava/util/ArrayList;)V

    return-object v0

    :pswitch_2
    check-cast p1, Ljava/lang/String;

    iget-object p0, v2, Lgf/a0;->n:Lgf/h;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p0

    const-string v1, "it"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "this as java.lang.String).toUpperCase(Locale.ROOT)"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lhf/h;

    invoke-direct {v8, p0, v1, v3}, Lhf/h;-><init>(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const-string p0, "observeSearchData: "

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-object v0

    :goto_1
    check-cast p1, Landroidx/activity/result/a;

    if-eqz p1, :cond_1

    iget p0, p1, Landroidx/activity/result/a;->e:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_2

    :cond_1
    move-object p0, v3

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "resultCallback: code = "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_2

    iget p0, p1, Landroidx/activity/result/a;->e:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_3

    :cond_2
    move-object p0, v3

    :goto_3
    if-nez p0, :cond_3

    goto :goto_5

    :cond_3
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v4, -0x1

    if-ne v1, v4, :cond_9

    invoke-virtual {v2}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    if-eqz p1, :cond_4

    iget-object v1, p1, Landroidx/activity/result/a;->h:Landroid/content/Intent;

    if-eqz v1, :cond_4

    const-string v4, "android.speech.extra.RESULTS"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_4

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_4

    goto :goto_4

    :cond_4
    iget-object p1, p1, Landroidx/activity/result/a;->h:Landroid/content/Intent;

    if-eqz p1, :cond_5

    sget v1, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;->n:I

    const-string v1, "samsung.honeyboard.extra.RESULTS"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_5
    move-object v1, v3

    :goto_4
    invoke-virtual {p0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->p:Z

    if-eqz p0, :cond_7

    iget-object p0, v2, Lgf/a0;->p:Lef/g0;

    if-eqz p0, :cond_6

    iget-object p0, p0, Lef/g0;->i:Lef/i0;

    iget-object p0, p0, Lef/i0;->i:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/view/View;->clearFocus()V

    goto :goto_6

    :cond_6
    const-string p0, "listViewBindingTablet"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    iget-object p0, v2, Lgf/a0;->o:Lef/e0;

    if-eqz p0, :cond_8

    iget-object p0, p0, Lef/e0;->i:Lef/i0;

    iget-object p0, p0, Lef/i0;->i:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/view/View;->clearFocus()V

    goto :goto_6

    :cond_8
    const-string p0, "listViewBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_9
    :goto_5
    if-nez p0, :cond_a

    goto :goto_6

    :cond_a
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    :goto_6
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
