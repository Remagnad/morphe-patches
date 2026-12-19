.class public final Lof/b;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V
    .locals 0

    iput p2, p0, Lof/b;->e:I

    iput-object p1, p0, Lof/b;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lof/b;->e:I

    iget-object v2, p0, Lof/b;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    .line 105
    :pswitch_0
    invoke-virtual {p0}, Lof/b;->invoke()V

    return-object v0

    .line 106
    :pswitch_1
    iget-object p0, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->V:Lmm/j;

    .line 107
    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 108
    invoke-static {p0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    return-object p0

    .line 109
    :pswitch_2
    iget-object p0, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz p0, :cond_0

    .line 110
    iget-object p0, p0, Llf/s;->m:Llf/r;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    return-object p0

    .line 111
    :pswitch_3
    invoke-virtual {p0}, Lof/b;->invoke()V

    return-object v0

    .line 112
    :goto_1
    invoke-virtual {p0}, Lof/b;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 18

    move-object/from16 v0, p0

    iget v1, v0, Lof/b;->e:I

    iget-object v0, v0, Lof/b;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    .line 1
    :sswitch_0
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->y0()V

    return-void

    .line 2
    :sswitch_1
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v2

    const-string v3, "601"

    const-string v4, "6010"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    .line 3
    invoke-static/range {v2 .. v9}, Lpf/k;->e(Lpf/k;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/LinkedHashMap;I)V

    return-void

    .line 4
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 6
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 7
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 8
    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    .line 9
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 10
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Llf/i0;

    .line 11
    instance-of v8, v8, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v8, :cond_0

    .line 12
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 13
    :cond_1
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Llf/i0;

    .line 14
    invoke-virtual {v0, v7, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->x(Llf/i0;Ljava/util/ArrayList;)V

    goto :goto_2

    .line 15
    :cond_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 16
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_3
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v8, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Llf/i0;

    .line 17
    invoke-virtual {v11}, Llf/i0;->c()I

    move-result v11

    invoke-virtual {v0, v11}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z(I)I

    move-result v11

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P()I

    move-result v12

    if-ne v11, v12, :cond_4

    goto :goto_4

    :cond_4
    move v9, v10

    :goto_4
    if-eqz v9, :cond_3

    .line 18
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 19
    :cond_5
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Llf/i0;

    .line 20
    invoke-virtual {v0, v7, v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->x(Llf/i0;Ljava/util/ArrayList;)V

    goto :goto_5

    .line 21
    :cond_6
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 22
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7
    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, Llf/g0;

    if-eqz v8, :cond_7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 23
    :cond_8
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v5

    .line 24
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Llf/g0;

    .line 25
    invoke-virtual {v0, v7, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->x(Llf/i0;Ljava/util/ArrayList;)V

    goto :goto_7

    .line 26
    :cond_9
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v6

    .line 27
    invoke-static {v1}, Lpf/k;->a(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "0048"

    const/4 v11, 0x2

    .line 28
    invoke-static {v6, v8, v10, v7, v11}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    .line 29
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v6

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-string v7, "0054"

    const/4 v8, 0x0

    const/4 v12, 0x4

    .line 30
    invoke-static {v6, v7, v1, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    .line 31
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v1

    .line 32
    invoke-static {v2}, Lpf/k;->a(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "0051"

    .line 33
    invoke-static {v1, v7, v10, v6, v11}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    .line 34
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v1

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const-string v6, "0022"

    .line 35
    invoke-static {v1, v6, v2, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    .line 36
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v1

    .line 37
    invoke-static {v3}, Lpf/k;->a(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "003A"

    .line 38
    invoke-static {v1, v6, v10, v2, v11}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    .line 39
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v1

    const-string v2, "003B"

    .line 40
    invoke-static {v1, v2, v5, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    .line 41
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v1

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const-string v3, "003C"

    .line 42
    invoke-static {v1, v3, v2, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    .line 43
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Llf/i0;

    .line 44
    instance-of v5, v3, Llf/h0;

    if-eqz v5, :cond_c

    .line 45
    check-cast v3, Llf/h0;

    .line 46
    iget-object v3, v3, Llf/h0;->o:Ljava/lang/String;

    .line 47
    invoke-static {v3}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_b

    invoke-virtual {v3}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 48
    sget-object v5, Lcom/honeyspace/sdk/ComponentConstants;->INSTANCE:Lcom/honeyspace/sdk/ComponentConstants;

    const-string v6, "Y29tLmdvb2dsZS5hbmRyb2lkLmdvb2dsZXF1aWNrc2VhcmNoYm94LlNlYXJjaFdpZGdldFByb3ZpZGVy"

    invoke-virtual {v5, v6}, Lcom/honeyspace/sdk/ComponentConstants;->getComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 49
    invoke-static {v3, v5, v9}, Ldn/n;->j0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-ne v3, v9, :cond_b

    move v3, v9

    goto :goto_8

    :cond_b
    move v3, v10

    :goto_8
    if-eqz v3, :cond_c

    move v3, v9

    goto :goto_9

    :cond_c
    move v3, v10

    :goto_9
    if-eqz v3, :cond_a

    goto :goto_a

    :cond_d
    move-object v2, v8

    .line 50
    :goto_a
    check-cast v2, Llf/i0;

    if-eqz v2, :cond_e

    .line 51
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v1

    invoke-virtual {v2}, Llf/i0;->getSpanX()I

    move-result v3

    invoke-virtual {v2}, Llf/i0;->c()I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z(I)I

    move-result v5

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v6

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v2

    .line 52
    new-instance v7, Lcom/honeyspace/ui/common/widget/WidgetLoggingHelper;

    iget-object v13, v1, Lpf/k;->e:Landroid/content/Context;

    invoke-static {v13}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v13

    invoke-direct {v7, v13}, Lcom/honeyspace/ui/common/widget/WidgetLoggingHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/widget/WidgetLoggingHelper;->getClickCount()I

    move-result v7

    const-string v13, "0058"

    .line 53
    invoke-static {v1, v13, v7, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    const-string v7, "0059"

    .line 54
    invoke-static {v1, v7, v3, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    const-string v3, "0060"

    .line 55
    invoke-static {v1, v3, v5, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    .line 56
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "["

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "0061"

    invoke-static {v1, v3, v10, v2, v11}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    .line 57
    :cond_e
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v1

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0xb

    if-nez v2, :cond_f

    move v11, v9

    goto :goto_10

    :cond_f
    if-gt v9, v2, :cond_10

    if-ge v2, v3, :cond_10

    move v5, v9

    goto :goto_b

    :cond_10
    move v5, v10

    :goto_b
    if-eqz v5, :cond_11

    goto :goto_10

    :cond_11
    const/16 v5, 0x15

    if-gt v3, v2, :cond_12

    if-ge v2, v5, :cond_12

    move v6, v9

    goto :goto_c

    :cond_12
    move v6, v10

    :goto_c
    if-eqz v6, :cond_13

    const/4 v11, 0x3

    goto :goto_10

    :cond_13
    const/16 v6, 0x1f

    if-gt v5, v2, :cond_14

    if-ge v2, v6, :cond_14

    move v5, v9

    goto :goto_d

    :cond_14
    move v5, v10

    :goto_d
    if-eqz v5, :cond_15

    move v11, v12

    goto :goto_10

    :cond_15
    const/16 v5, 0x29

    if-gt v6, v2, :cond_16

    if-ge v2, v5, :cond_16

    move v6, v9

    goto :goto_e

    :cond_16
    move v6, v10

    :goto_e
    if-eqz v6, :cond_17

    const/4 v11, 0x5

    goto :goto_10

    :cond_17
    if-gt v5, v2, :cond_18

    const/16 v5, 0x33

    if-ge v2, v5, :cond_18

    move v2, v9

    goto :goto_f

    :cond_18
    move v2, v10

    :goto_f
    if-eqz v2, :cond_19

    const/4 v11, 0x6

    goto :goto_10

    :cond_19
    const/4 v11, 0x7

    :goto_10
    const-string v2, "0032"

    .line 58
    invoke-static {v1, v2, v11, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    .line 59
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v10

    move v5, v2

    move v6, v5

    move v7, v6

    move v11, v7

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_29

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Llf/i0;

    .line 60
    instance-of v14, v13, Llf/b0;

    if-eqz v14, :cond_1a

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 61
    :cond_1a
    instance-of v14, v13, Llf/d0;

    if-eqz v14, :cond_25

    .line 62
    check-cast v13, Llf/d0;

    .line 63
    iget-object v14, v13, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

    .line 64
    invoke-virtual {v14}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getUseCustomColor()Z

    move-result v14

    if-eqz v14, :cond_1b

    add-int/lit8 v5, v5, 0x1

    .line 65
    :cond_1b
    iget-object v13, v13, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

    .line 66
    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v13

    .line 67
    instance-of v14, v13, Ljava/util/Collection;

    if-eqz v14, :cond_1c

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_1c

    move/from16 v16, v10

    goto :goto_14

    .line 68
    :cond_1c
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    move/from16 v16, v10

    :goto_12
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1f

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v10, v17

    check-cast v10, Lcom/honeyspace/sdk/source/entity/IconItem;

    .line 69
    instance-of v10, v10, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v10, :cond_1e

    add-int/lit8 v16, v16, 0x1

    if-ltz v16, :cond_1d

    goto :goto_13

    .line 70
    :cond_1d
    invoke-static {}, Luh/a;->j0()V

    throw v8

    :cond_1e
    :goto_13
    const/4 v10, 0x0

    goto :goto_12

    :cond_1f
    :goto_14
    add-int v11, v11, v16

    if-eqz v14, :cond_20

    .line 71
    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_20

    const/4 v13, 0x0

    goto :goto_17

    .line 72
    :cond_20
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v13, 0x0

    :cond_21
    :goto_15
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_24

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/honeyspace/sdk/source/entity/IconItem;

    .line 73
    instance-of v15, v14, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v15, :cond_22

    check-cast v14, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isDeepShortcut()Z

    move-result v14

    if-eqz v14, :cond_22

    move v14, v9

    goto :goto_16

    :cond_22
    const/4 v14, 0x0

    :goto_16
    if-eqz v14, :cond_21

    add-int/lit8 v13, v13, 0x1

    if-ltz v13, :cond_23

    goto :goto_15

    .line 74
    :cond_23
    invoke-static {}, Luh/a;->j0()V

    throw v8

    :cond_24
    :goto_17
    add-int/2addr v7, v13

    goto :goto_18

    .line 75
    :cond_25
    instance-of v10, v13, Llf/c0;

    if-eqz v10, :cond_27

    add-int/lit8 v7, v7, 0x1

    :cond_26
    :goto_18
    const/4 v10, 0x0

    goto/16 :goto_11

    .line 76
    :cond_27
    instance-of v10, v13, Llf/f0;

    if-eqz v10, :cond_28

    add-int/lit8 v6, v6, 0x1

    goto :goto_18

    .line 77
    :cond_28
    instance-of v10, v13, Llf/e0;

    if-eqz v10, :cond_26

    add-int/lit8 v11, v11, 0x1

    goto :goto_18

    .line 78
    :cond_29
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v1

    const-string v10, "0053"

    .line 79
    invoke-static {v1, v10, v2, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    const-string v2, "0057"

    .line 80
    invoke-static {v1, v2, v5, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    const-string v2, "0055"

    .line 81
    invoke-static {v1, v2, v6, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    const-string v2, "0082"

    .line 82
    invoke-static {v1, v2, v7, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    const-string v2, "0081"

    .line 83
    invoke-static {v1, v2, v11, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    .line 84
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 85
    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v2, Ljf/q;

    invoke-virtual {v2}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    .line 86
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_19
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Llf/i0;

    .line 87
    invoke-virtual {v5}, Llf/i0;->c()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_19

    .line 88
    :cond_2a
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 89
    invoke-static {v1}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 90
    new-instance v5, Le0/g;

    invoke-direct {v5, v3, v0}, Le0/g;-><init>(ILjava/lang/Object;)V

    invoke-static {v1, v5}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 91
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 92
    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 93
    :cond_2b
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v0

    .line 94
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 95
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2c

    move-object v3, v8

    goto :goto_1c

    .line 96
    :cond_2c
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    .line 97
    :cond_2d
    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2e

    .line 98
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Comparable;

    .line 99
    invoke-interface {v3, v5}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v6

    if-gez v6, :cond_2d

    move-object v3, v5

    goto :goto_1b

    .line 100
    :cond_2e
    :goto_1c
    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_2f

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v10, v1, 0x1

    goto :goto_1d

    :cond_2f
    const/4 v10, 0x0

    .line 101
    :goto_1d
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-string v3, "0011"

    sub-int v4, v10, v1

    .line 102
    invoke-static {v0, v3, v4, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    const-string v3, "0012"

    sub-int v4, v2, v10

    .line 103
    invoke-static {v0, v3, v4, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    const-string v3, "0056"

    sub-int/2addr v2, v1

    .line 104
    invoke-static {v0, v3, v2, v8, v12}, Lpf/k;->f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_1
        0x3 -> :sswitch_0
    .end sparse-switch
.end method
