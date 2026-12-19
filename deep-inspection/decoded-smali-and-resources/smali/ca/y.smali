.class public final synthetic Lca/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lca/y;->e:I

    iput-object p2, p0, Lca/y;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    iget p2, p0, Lca/y;->e:I

    const-string v0, "this$0"

    iget-object p0, p0, Lca/y;->h:Ljava/lang/Object;

    packed-switch p2, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/DeletePairAppActivity;

    sget p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/DeletePairAppActivity;->o:I

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :pswitch_1
    check-cast p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;

    sget p2, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;->o:I

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    sget-object p1, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "com.sec.android.app.samsungapps"

    invoke-virtual {p1, p2, v0}, Lcom/honeyspace/ui/common/util/PackageUtils;->isAppEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;->m:Landroid/content/Intent;

    invoke-virtual {p1, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void

    :pswitch_2
    check-cast p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;

    sget p2, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->F:I

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lf9/t0;->n(Z)V

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Lf9/t0;->i(Z)V

    invoke-virtual {p2, v0}, Lf9/t0;->j(Z)V

    invoke-virtual {p2, v0}, Lf9/t0;->k(Z)V

    invoke-virtual {p2, v0}, Lf9/t0;->h(Z)V

    invoke-virtual {p2, v0}, Lf9/t0;->m(Z)V

    invoke-virtual {p2, v0}, Lf9/t0;->l(Z)V

    invoke-virtual {p2, v0}, Lf9/t0;->g(Z)V

    iget-object p2, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->historyManager:Lf9/y;

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lf9/w;

    invoke-direct {v5, p2, v0}, Lf9/w;-><init>(Lf9/y;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p2, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->searchableManager:Lf9/p1;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lf9/p1;->initSearchableState()V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_1
    return-void

    :cond_2
    const-string p0, "searchableManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_3
    const-string p0, "historyManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :goto_0
    check-cast p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->o:Landroid/app/AlertDialog;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
