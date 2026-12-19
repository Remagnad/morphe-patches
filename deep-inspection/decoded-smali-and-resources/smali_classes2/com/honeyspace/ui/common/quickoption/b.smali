.class public final synthetic Lcom/honeyspace/ui/common/quickoption/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/common/log/LogTag;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, Lcom/honeyspace/ui/common/quickoption/b;->e:I

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/b;->h:Lcom/honeyspace/common/log/LogTag;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/b;->i:Ljava/lang/Object;

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/b;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 12

    iget v0, p0, Lcom/honeyspace/ui/common/quickoption/b;->e:I

    const/4 v1, 0x1

    const-string v2, "this$0"

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/b;->j:Ljava/lang/Object;

    iget-object v4, p0, Lcom/honeyspace/ui/common/quickoption/b;->i:Ljava/lang/Object;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/b;->h:Lcom/honeyspace/common/log/LogTag;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    check-cast p0, Lcom/sec/android/app/launcher/AddItemActivity;

    check-cast v4, Lcom/honeyspace/ui/common/iconview/IconView;

    check-cast v3, Landroid/content/pm/ShortcutInfo;

    sget v0, Lcom/sec/android/app/launcher/AddItemActivity;->y:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$view"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$shortcutInfo"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->s:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->q()V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Lob/a;

    invoke-direct {v0, v4, p1}, Lob/a;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Landroid/view/View;)V

    iget-object v2, p0, Lcom/sec/android/app/launcher/AddItemActivity;->t:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    invoke-virtual {v2, v4}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->setClipDataView(Landroid/view/View;)V

    const-string v2, "it"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lcom/sec/android/app/launcher/AddItemActivity;->l(Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "add_shortcut_from_add_item_activity"

    invoke-static {v3, v2}, Landroid/content/ClipData;->newIntent(Ljava/lang/CharSequence;Landroid/content/Intent;)Landroid/content/ClipData;

    move-result-object v2

    const-string v3, "newIntent(ADD_SHORTCUT_L\u2026tcutIntent(shortcutInfo))"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, v2, v0}, Lcom/sec/android/app/launcher/AddItemActivity;->r(Landroid/view/View;Landroid/content/ClipData;Lob/a;)V

    invoke-virtual {p0, v1}, Lcom/sec/android/app/launcher/AddItemActivity;->n(Z)V

    :goto_0
    return v1

    :pswitch_1
    check-cast p0, Lhc/v2;

    check-cast v4, Lyc/g;

    check-cast v3, Landroid/view/View;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$item"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$itemView"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lhc/v2;->q:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/common/log/SALogging;

    iget-object v0, p0, Lhc/v2;->i:Lhc/k3;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "900"

    const-string v8, "D012"

    iget v9, v4, Lyc/g;->o:I

    const-string v10, "RunningLocation"

    invoke-virtual {v4}, Lyc/g;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v11

    invoke-virtual/range {v5 .. v11}, Lcom/honeyspace/common/log/SALogging;->loggingForLaunchingIconDeX(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lyc/g;

    invoke-virtual {p0, v3, v0}, Lhc/v2;->b(Landroid/view/View;Lyc/g;)V

    iget-object v0, p0, Lhc/v2;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->q:Lcc/c;

    sget-object v5, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    invoke-virtual {v2, v3, v5}, Lcc/c;->b(Landroid/view/View;Lcom/honeyspace/common/data/PanelState;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->f(Lcom/honeyspace/common/data/PanelState;)V

    new-instance v0, Lp8/t;

    const/16 v2, 0xa

    invoke-direct {v0, p0, p1, v2, v4}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p0, p0, Lhc/v2;->r:Lic/w;

    invoke-virtual {p0, v0}, Lic/w;->d(Lp8/t;)V

    return v1

    :pswitch_2
    check-cast p0, Lnb/f;

    check-cast v4, Landroid/view/View;

    check-cast v3, Llb/a;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "$this_apply"

    invoke-static {v4, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lnb/f;->k:Landroidx/lifecycle/LiveData;

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lnb/f;->l:Lnb/h;

    iget-object p1, p1, Lnb/h;->b:Lla/f;

    const-string v0, "item"

    invoke-static {v3, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v4, v3}, Lla/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lnb/f;->q:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    check-cast v4, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "900"

    iget-object v2, v3, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v3, "Recents"

    invoke-virtual {p0, p1, v0, v2, v3}, Lcom/honeyspace/common/log/SALogging;->loggingForLongPressTaskbarIcon(Landroid/content/Context;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;Ljava/lang/String;)V

    :goto_1
    return v1

    :pswitch_3
    check-cast p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;

    check-cast v4, Lcom/honeyspace/ui/common/entity/HoneyPot;

    check-cast v3, Landroid/content/pm/ShortcutInfo;

    invoke-static {p0, v4, v3, p1}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->a(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/ui/common/entity/HoneyPot;Landroid/content/pm/ShortcutInfo;Landroid/view/View;)Z

    move-result p0

    return p0

    :goto_2
    check-cast p0, Lcom/sec/android/app/launcher/AddItemActivity;

    check-cast v4, Landroid/appwidget/AppWidgetProviderInfo;

    check-cast v3, Landroid/view/View;

    invoke-static {p0, v4, v3, p1}, Lcom/sec/android/app/launcher/AddItemActivity;->h(Lcom/sec/android/app/launcher/AddItemActivity;Landroid/appwidget/AppWidgetProviderInfo;Landroid/view/View;Landroid/view/View;)Z

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
