.class public final Lg1/l;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p3, p0, Lg1/l;->e:I

    iput-object p1, p0, Lg1/l;->h:Ljava/lang/Object;

    iput-object p2, p0, Lg1/l;->i:Ljava/lang/Object;

    iput-object p4, p0, Lg1/l;->j:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lg1/l;->e:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    iget-object v4, p0, Lg1/l;->j:Ljava/lang/Object;

    iget-object v5, p0, Lg1/l;->i:Ljava/lang/Object;

    iget-object v6, p0, Lg1/l;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_6

    .line 12
    :pswitch_1
    check-cast p1, Ljava/lang/Integer;

    .line 13
    check-cast v6, Lkotlin/jvm/internal/x;

    iget p0, v6, Lkotlin/jvm/internal/x;->e:I

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne p0, v1, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    if-eqz p1, :cond_4

    .line 14
    check-cast v5, Lie/q1;

    check-cast v4, Lde/k;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 15
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "adapterType: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 16
    iput p0, v6, Lkotlin/jvm/internal/x;->e:I

    .line 17
    iget-object p1, v5, Lie/q1;->B:Lie/f;

    const-string v1, "recentsView"

    if-eqz p1, :cond_3

    .line 18
    invoke-virtual {p1}, Lie/f;->u()V

    .line 19
    iget-object p1, v4, Lde/k;->i:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    .line 20
    iget-object v2, v5, Lie/q1;->B:Lie/f;

    if-eqz v2, :cond_2

    .line 21
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 22
    iget-object p1, v4, Lde/k;->e:Lde/a;

    const-string v1, "clearAllContainer"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v4, Lde/k;->h:Lde/e;

    const-string v2, "emptyMessageContainer"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-virtual {v5, p1, v1, p0}, Lie/q1;->h(Lde/a;Lde/e;I)V

    .line 24
    invoke-virtual {v5}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p0

    const/4 p1, 0x0

    const/4 v1, 0x3

    .line 25
    invoke-static {p0, v3, p1, v1}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->l(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Ljava/util/List;II)V

    goto :goto_1

    .line 26
    :cond_2
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    .line 27
    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_4
    :goto_1
    return-object v0

    .line 28
    :pswitch_2
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lg1/l;->invoke(Ljava/lang/String;)V

    return-object v0

    .line 29
    :pswitch_3
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 30
    check-cast v6, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    check-cast v5, Landroid/view/View;

    check-cast v4, Lhb/i0;

    sget p1, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->j:I

    .line 31
    invoke-virtual {v6, v5, p0, v4, v2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->d(Landroid/view/View;ILhb/i0;Z)V

    return-object v0

    .line 32
    :pswitch_4
    check-cast p1, Landroid/view/View;

    const-string p0, "v"

    .line 33
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    check-cast v6, Lc9/i0;

    check-cast v5, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "v.context"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ls9/i0;

    .line 35
    iget-object p1, v4, Ls9/i0;->i:Ls9/e;

    .line 36
    invoke-static {v6, v5, p0, p1}, Luh/a;->N(Lc9/i0;Landroid/content/Intent;Landroid/content/Context;Ls9/e;)V

    return-object v0

    .line 37
    :pswitch_5
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_4

    .line 38
    :cond_5
    check-cast v6, Lkotlin/jvm/internal/z;

    check-cast v5, Landroidx/picker/loader/select/SelectableItem;

    iput-object v5, v6, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    .line 39
    check-cast v4, Ljava/util/List;

    .line 40
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 41
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroidx/picker/loader/select/SelectableItem;

    .line 42
    iget-object v4, v6, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    xor-int/2addr v3, v2

    if-eqz v3, :cond_6

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 43
    :cond_7
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/picker/loader/select/SelectableItem;

    .line 44
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v1}, Landroidx/picker/features/observable/ObservableProperty;->setValue(Ljava/lang/Object;)V

    goto :goto_3

    .line 45
    :cond_8
    iget-object p0, v6, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p0, Landroidx/picker/loader/select/SelectableItem;

    if-eqz p0, :cond_9

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Landroidx/picker/features/observable/ObservableProperty;->setValueSilence(Ljava/lang/Object;)V

    :cond_9
    :goto_4
    return-object v0

    .line 46
    :pswitch_6
    move-object v1, p1

    check-cast v1, Ljava/lang/Throwable;

    .line 47
    check-cast v6, Lum/c;

    invoke-interface {v6, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    check-cast v5, Lw8/h0;

    .line 49
    iget-object p0, v5, Lw8/h0;->c:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/channels/Channel;

    .line 50
    invoke-interface {p0, v1}, Lkotlinx/coroutines/channels/SendChannel;->close(Ljava/lang/Throwable;)Z

    .line 51
    :cond_a
    iget-object p0, v5, Lw8/h0;->c:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/channels/Channel;

    .line 52
    invoke-interface {p0}, Lkotlinx/coroutines/channels/ReceiveChannel;->tryReceive-PtdJZtk()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/channels/ChannelResult;->getOrNull-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_b

    move-object p0, v3

    goto :goto_5

    :cond_b
    move-object p1, v4

    check-cast p1, Lum/e;

    .line 53
    invoke-interface {p1, p0, v1}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p0, v0

    :goto_5
    if-nez p0, :cond_a

    return-object v0

    .line 54
    :goto_6
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lg1/l;->invoke(Ljava/lang/String;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 5

    iget v0, p0, Lg1/l;->e:I

    iget-object v1, p0, Lg1/l;->j:Ljava/lang/Object;

    const-string v2, "child"

    iget-object v3, p0, Lg1/l;->i:Ljava/lang/Object;

    iget-object p0, p0, Lg1/l;->h:Ljava/lang/Object;

    const-string v4, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    check-cast p0, Ldc/m;

    .line 3
    iget-object v0, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    .line 4
    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-static {v3, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "invalid shortcut in folder - "

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v3, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    .line 5
    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    const-string p1, "final item folder in hotseat"

    .line 6
    iget-object p0, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, v1, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void

    .line 7
    :goto_0
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    check-cast p0, Ljf/q;

    .line 9
    iget-object p1, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    .line 10
    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-static {v3, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "invalid shortcut in folder"

    invoke-interface {p1, v3, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    .line 11
    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    const-string p1, "final item folder in workspace"

    iget-object p0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, v1, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method
