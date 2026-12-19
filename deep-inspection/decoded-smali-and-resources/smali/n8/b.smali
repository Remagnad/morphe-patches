.class public final Ln8/b;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Ln8/b;->e:I

    iput-object p2, p0, Ln8/b;->h:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/honeyspace/ui/common/widget/WidgetListData;Lcom/honeyspace/ui/common/widget/WidgetListData;)Ljava/lang/Integer;
    .locals 3

    iget v0, p0, Ln8/b;->e:I

    const-string v1, "b"

    const-string v2, "a"

    iget-object p0, p0, Ln8/b;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_3

    .line 1
    :pswitch_0
    check-cast p0, Ldf/f;

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "suggestion"

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 5
    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.samsung.android.smartsuggestions"

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :goto_0
    const/4 p0, -0x1

    goto :goto_2

    .line 6
    :cond_2
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :goto_1
    const/4 p0, 0x1

    goto :goto_2

    .line 7
    :cond_3
    iget-object p0, p0, Ldf/f;->n:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->compareLabel(Lcom/honeyspace/ui/common/widget/WidgetListData;Lcom/honeyspace/ui/common/widget/WidgetListData;)I

    move-result p0

    .line 8
    :goto_2
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 9
    :goto_3
    check-cast p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getLabel()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getLabel()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/text/Collator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    .line 12
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    sget-object v1, Lmm/n;->a:Lmm/n;

    iget v2, v0, Ln8/b;->e:I

    const-string v3, "view"

    const-string v4, "<anonymous parameter 1>"

    const-string v5, "<anonymous parameter 0>"

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    iget-object v9, v0, Ln8/b;->h:Ljava/lang/Object;

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_9

    .line 13
    :pswitch_0
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    move-object/from16 v2, p2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    .line 14
    check-cast v9, Lof/n2;

    .line 15
    iget-object v3, v9, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    .line 16
    iget-object v4, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    .line 17
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Llf/i0;

    invoke-virtual {v10}, Llf/i0;->getId()I

    move-result v10

    if-ne v10, v0, :cond_1

    move v10, v7

    goto :goto_0

    :cond_1
    move v10, v6

    :goto_0
    if-eqz v10, :cond_0

    move-object v8, v9

    :cond_2
    check-cast v8, Llf/i0;

    if-eqz v8, :cond_3

    .line 18
    iget-object v0, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v0, Ljf/q;

    const-string v3, "stacked widget broken"

    invoke-virtual {v0, v8, v3}, Ljf/q;->i(Llf/i0;Ljava/lang/String;)V

    .line 19
    invoke-virtual {v4, v8}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    if-eqz v2, :cond_3

    .line 20
    new-instance v3, Llf/h0;

    .line 21
    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v10

    .line 22
    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getAppWidgetId()I

    move-result v11

    .line 23
    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getComponent()Ljava/lang/String;

    move-result-object v12

    .line 24
    invoke-virtual {v8}, Llf/i0;->getSpanX()I

    move-result v13

    .line 25
    invoke-virtual {v8}, Llf/i0;->getSpanY()I

    move-result v14

    .line 26
    invoke-virtual {v8}, Llf/i0;->c()I

    move-result v15

    .line 27
    invoke-virtual {v8}, Llf/i0;->d()I

    move-result v16

    .line 28
    invoke-virtual {v8}, Llf/i0;->e()I

    move-result v17

    .line 29
    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getUser()Landroid/os/UserHandle;

    move-result-object v18

    .line 30
    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getRestored()I

    move-result v19

    move-object v9, v3

    .line 31
    invoke-direct/range {v9 .. v19}, Llf/h0;-><init>(IILjava/lang/String;IIIIILandroid/os/UserHandle;I)V

    .line 32
    invoke-virtual {v0, v3}, Ljf/q;->D(Llf/i0;)V

    .line 33
    invoke-virtual {v4, v3}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    return-object v1

    .line 34
    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, Lcom/honeyspace/ui/common/widget/WidgetListData;

    move-object/from16 v2, p2

    check-cast v2, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v0, v1, v2}, Ln8/b;->invoke(Lcom/honeyspace/ui/common/widget/WidgetListData;Lcom/honeyspace/ui/common/widget/WidgetListData;)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 35
    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, Lcom/honeyspace/ui/common/widget/WidgetListData;

    move-object/from16 v2, p2

    check-cast v2, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v0, v1, v2}, Ln8/b;->invoke(Lcom/honeyspace/ui/common/widget/WidgetListData;Lcom/honeyspace/ui/common/widget/WidgetListData;)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 36
    :pswitch_3
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    move-object/from16 v1, p2

    check-cast v1, Landroid/view/View;

    .line 37
    invoke-static {v1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    check-cast v9, Lie/f;

    invoke-virtual {v9, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.viewholder.TaskViewHolder"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lse/r;

    return-object v0

    .line 39
    :pswitch_4
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/String;

    const-string v2, "packageName"

    .line 40
    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "className"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    check-cast v9, Lmd/r;

    .line 42
    iget-object v2, v9, Lmd/r;->l:Ljava/util/ArrayList;

    .line 43
    new-instance v3, Landroid/content/ComponentName;

    invoke-direct {v3, v0, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-wide/16 v0, 0x1

    .line 44
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 45
    :pswitch_5
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    if-eqz v0, :cond_7

    .line 46
    check-cast v9, Loc/s;

    .line 47
    iget-object v0, v9, Loc/s;->u:Llc/a;

    if-eqz v0, :cond_6

    .line 48
    iget-object v3, v0, Llc/a;->k:Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainerView;

    invoke-static {v9, v3, v2}, Loc/s;->b(Loc/s;Landroid/view/View;F)V

    .line 49
    iget-object v3, v0, Llc/a;->e:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    .line 50
    iget-boolean v4, v9, Loc/s;->v:Z

    if-eqz v4, :cond_5

    .line 51
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v4, 0x4

    if-ne v0, v4, :cond_4

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 52
    :cond_4
    invoke-static {v9, v3, v2}, Loc/s;->b(Loc/s;Landroid/view/View;F)V

    goto :goto_1

    .line 53
    :cond_5
    iget-object v0, v0, Llc/a;->i:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 54
    invoke-static {v9, v0, v2}, Loc/s;->b(Loc/s;Landroid/view/View;F)V

    goto :goto_1

    :cond_6
    const-string v0, "overlayAppsBinding"

    .line 55
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_7
    :goto_1
    return-object v1

    .line 56
    :pswitch_6
    move-object/from16 v0, p1

    check-cast v0, Landroid/view/View;

    move-object/from16 v2, p2

    check-cast v2, Llb/a;

    .line 57
    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "item"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    check-cast v9, Lnb/l;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onClicked "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 59
    iget-object v3, v9, Lnb/l;->taskbarTips:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    if-eqz v3, :cond_b

    .line 60
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->hide()V

    .line 61
    invoke-virtual {v9}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v3

    .line 62
    invoke-virtual {v3, v0, v2}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->c(Landroid/view/View;Llb/a;)V

    .line 63
    invoke-virtual {v9}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v0

    .line 64
    iget-boolean v2, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->C:Z

    if-eqz v2, :cond_8

    goto :goto_2

    .line 65
    :cond_8
    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->z:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 66
    iget v4, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->D:I

    add-int/2addr v4, v7

    iput v4, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->D:I

    const-string v5, "recent_click_count"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 67
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 68
    iget v3, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->D:I

    const/16 v4, 0xa

    if-lt v3, v4, :cond_a

    .line 69
    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->taskbarRecentTips:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    if-eqz v3, :cond_9

    const v4, 0x7f1303e0

    .line 70
    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->e:Landroid/content/Context;

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v6, "context.getString(R.stri\u2026askbar_recent_tips_title)"

    invoke-static {v4, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->setTitle(Ljava/lang/String;)V

    const v4, 0x7f1303de

    .line 71
    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v6, "context.getString(R.stri\u2026bar_recent_tips_contents)"

    invoke-static {v4, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->setContents(Ljava/lang/String;)V

    const v4, 0x7f1303df

    .line 72
    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "context.getString(R.stri\u2026bar_recent_tips_settings)"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->setButton(Ljava/lang/String;)V

    .line 73
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->show()V

    .line 74
    iput-boolean v7, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->C:Z

    .line 75
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "is_recent_tips_shown"

    .line 76
    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    :cond_9
    const-string v0, "taskbarRecentTips"

    .line 77
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    .line 78
    :cond_a
    :goto_2
    sget-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    .line 79
    iget-object v3, v9, Lnb/l;->e:Lcom/honeyspace/sdk/HoneySharedData;

    .line 80
    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyCloseOverlayApps(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;)V

    return-object v1

    :cond_b
    const-string v0, "taskbarTips"

    .line 81
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    .line 82
    :pswitch_7
    move-object/from16 v0, p1

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const-string v3, "appItem"

    .line 83
    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, " "

    if-eqz v2, :cond_f

    .line 84
    check-cast v9, Lhb/i0;

    invoke-virtual {v9}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Package added [REMOVED]: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 85
    iget-object v2, v9, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    .line 86
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcb/n;

    .line 87
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v5

    invoke-virtual {v4}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    if-ne v5, v4, :cond_d

    move v4, v7

    goto :goto_3

    :cond_d
    move v4, v6

    :goto_3
    if-eqz v4, :cond_c

    move-object v8, v3

    :cond_e
    check-cast v8, Lcb/n;

    if-eqz v8, :cond_10

    .line 88
    iget-object v0, v9, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    .line 89
    invoke-virtual {v0, v8}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    .line 90
    invoke-virtual {v9}, Lhb/i0;->R()Ldb/a;

    move-result-object v0

    const-string v2, "remove promise item when package add"

    invoke-interface {v0, v8, v2}, Ldb/a;->c(Lcb/n;Ljava/lang/String;)V

    .line 91
    invoke-static {v8}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v9, v0}, Lhb/i0;->Z0(Lhb/i0;Ljava/util/List;)V

    goto :goto_4

    .line 92
    :cond_f
    check-cast v9, Lhb/i0;

    invoke-virtual {v9}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Package added [ADDED]: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 93
    invoke-virtual {v9}, Lhb/i0;->V()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->updatePromiseItem(Lcom/honeyspace/sdk/database/HoneyDataSource;)V

    .line 94
    invoke-static {v9}, Lhb/i0;->d(Lhb/i0;)V

    :cond_10
    :goto_4
    return-object v1

    .line 95
    :pswitch_8
    move-object/from16 v0, p1

    check-cast v0, Lcom/honeyspace/ui/common/drag/DropTarget;

    move-object/from16 v2, p2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragInfo;

    const-string v3, "dropTarget"

    .line 96
    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "dragView"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    check-cast v9, Leb/m2;

    .line 98
    iget-object v3, v9, Leb/m2;->e:Lhb/i0;

    .line 99
    invoke-virtual {v3, v0, v2}, Lhb/i0;->u(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-object v1

    .line 100
    :pswitch_9
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    move-object/from16 v2, p2

    check-cast v2, Ljava/util/List;

    .line 101
    invoke-static {v0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemsInPage"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 102
    new-instance v0, Lk0/i;

    const/16 v3, 0x13

    invoke-direct {v0, v3}, Lk0/i;-><init>(I)V

    invoke-static {v2, v0}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 103
    check-cast v9, Ljava/util/ArrayList;

    .line 104
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v6

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    if-ltz v2, :cond_16

    check-cast v3, Lha/e;

    .line 105
    invoke-virtual {v3}, Lha/e;->e()I

    move-result v5

    if-eq v5, v2, :cond_15

    .line 106
    invoke-virtual {v3, v2}, Lha/e;->h(I)V

    .line 107
    instance-of v2, v9, Ljava/util/Collection;

    if-eqz v2, :cond_11

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11

    goto :goto_7

    .line 108
    :cond_11
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_14

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lha/e;

    .line 109
    invoke-virtual {v5}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    invoke-virtual {v3}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v10

    invoke-interface {v10}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v10

    if-ne v5, v10, :cond_13

    move v5, v7

    goto :goto_6

    :cond_13
    move v5, v6

    :goto_6
    if-eqz v5, :cond_12

    move v2, v7

    goto :goto_8

    :cond_14
    :goto_7
    move v2, v6

    :goto_8
    if-nez v2, :cond_15

    .line 110
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_15
    move v2, v4

    goto :goto_5

    .line 111
    :cond_16
    invoke-static {}, Luh/a;->k0()V

    throw v8

    :cond_17
    return-object v1

    .line 112
    :pswitch_a
    move-object/from16 v0, p1

    check-cast v0, Landroid/content/Context;

    move-object/from16 v2, p2

    check-cast v2, Landroid/content/Intent;

    .line 113
    invoke-static {v0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    check-cast v9, Ln8/e;

    const-string v0, "naviMode update: overlay changed"

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 115
    iget-object v2, v9, Ln8/e;->e:Lkotlinx/coroutines/CoroutineScope;

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 116
    new-instance v5, Ln8/a;

    invoke-direct {v5, v9, v8}, Ln8/a;-><init>(Ln8/e;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v1

    .line 117
    :goto_9
    move-object/from16 v0, p1

    check-cast v0, Landroid/view/View;

    move-object/from16 v2, p2

    check-cast v2, Landroid/app/PendingIntent;

    .line 118
    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "pendingIntent"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    check-cast v9, Lhj/z;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "startActivityByCocktail "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 120
    invoke-virtual {v9, v0, v2}, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;->performOnClickInCocktailBar(Landroid/view/View;Landroid/app/PendingIntent;)Z

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
