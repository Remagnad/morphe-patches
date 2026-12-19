.class public final synthetic Landroidx/picker/widget/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/picker/widget/a;
.implements Landroidx/window/extensions/core/util/function/Consumer;
.implements Landroidx/appcompat/widget/e2;
.implements Ls2/i;
.implements Lw3/m;
.implements Lwh/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/picker/widget/g;->e:I

    iput-object p2, p0, Landroidx/picker/widget/g;->h:Ljava/lang/Object;

    iput-object p3, p0, Landroidx/picker/widget/g;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;F)V
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/g;->h:Ljava/lang/Object;

    check-cast v0, Lfd/k;

    iget-object p0, p0, Landroidx/picker/widget/g;->i:Ljava/lang/Object;

    check-cast p0, Lfd/j;

    const-string v1, "this$0"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$animInfo"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lfd/k;->i:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v2, v0, Lfd/k;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->n()Landroid/util/Size;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iget p0, p0, Lfd/j;->h:I

    sub-int/2addr v1, p0

    int-to-float p0, v1

    mul-float/2addr p0, p2

    iget-boolean p2, v0, Lfd/k;->k:Z

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    neg-float p0, p0

    :goto_0
    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/g;->h:Ljava/lang/Object;

    check-cast v0, Ly3/l;

    iget-object p0, p0, Landroidx/picker/widget/g;->i:Ljava/lang/Object;

    check-cast p0, Ly3/i;

    check-cast p1, Ljava/util/List;

    const-string v1, "$embeddingCallback"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "this$0"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "splitInfoList"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ly3/i;->b:Ly3/e;

    invoke-virtual {p0, p1}, Ly3/e;->a(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {v0, p0}, Ly3/l;->a(Ljava/util/ArrayList;)V

    return-void
.end method

.method public final c(Landroidx/preference/Preference;Ljava/io/Serializable;)Z
    .locals 8

    iget-object v0, p0, Landroidx/picker/widget/g;->h:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    iget-object p0, p0, Landroidx/picker/widget/g;->i:Ljava/lang/Object;

    check-cast p0, Landroidx/preference/SwitchPreferenceCompat;

    sget v1, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->G:I

    const-string v1, "this$0"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$it"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "<anonymous parameter 0>"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p2, Ljava/lang/Boolean;

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->t()Landroidx/preference/PreferenceCategory;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/preference/PreferenceGroup;->a0()I

    move-result v2

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->t()Landroidx/preference/PreferenceCategory;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroidx/preference/PreferenceGroup;->Z(I)Landroidx/preference/Preference;

    move-result-object v4

    const-string v5, "prefsCategoryApps.getPreference(i)"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v5, v4, Landroidx/preference/SwitchPreferenceCompat;

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Landroidx/preference/Preference;->n()Z

    move-result v5

    if-eqz v5, :cond_1

    check-cast v4, Landroidx/preference/SwitchPreferenceCompat;

    iget-object v5, v4, Landroidx/preference/Preference;->s:Ljava/lang/String;

    const-string v6, "pref_search_locations"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    iget-boolean v5, v4, Landroidx/preference/TwoStatePreference;->d0:Z

    if-eq v5, p1, :cond_1

    if-eqz p1, :cond_0

    iget-object v5, v4, Landroidx/preference/Preference;->s:Ljava/lang/String;

    const-string v6, "WEB_SEARCH"

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/d0;

    move-result-object v5

    const-string v6, "requireActivity()"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, La2/c;

    const/16 v7, 0xe

    invoke-direct {v6, v7, v4, v0}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    sget-object v4, Lf9/y1;->s:Lf9/y1;

    invoke-static {v5, v6, v4}, Laa/p;->c(Landroid/content/Context;Lum/c;Lum/a;)V

    goto :goto_1

    :cond_0
    invoke-virtual {v4, p1}, Landroidx/preference/TwoStatePreference;->X(Z)V

    invoke-virtual {v0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->u()Lf9/p1;

    move-result-object v5

    iget-object v4, v4, Landroidx/preference/Preference;->s:Ljava/lang/String;

    const-string v6, "preference.key"

    invoke-static {v4, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v4, p1}, Lf9/p1;->setSearchableEnable(Ljava/lang/String;Z)V

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    sget-object p1, Li9/c;->e:Li9/c;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "502"

    const-string v2, "all_apps"

    invoke-static {p1, p2, v2}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    :cond_3
    invoke-virtual {v0, p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->x(Landroidx/preference/SwitchPreferenceCompat;)V

    return v1
.end method

.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 12

    iget v0, p0, Landroidx/picker/widget/g;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "this$0"

    iget-object v4, p0, Landroidx/picker/widget/g;->i:Ljava/lang/Object;

    iget-object p0, p0, Landroidx/picker/widget/g;->h:Ljava/lang/Object;

    const/4 v5, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Ls9/i0;

    check-cast v4, Ljava/lang/String;

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "$informantKey"

    invoke-static {v4, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "context"

    iget-object v0, p0, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {v0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "pref_search_locations"

    invoke-virtual {v0, p1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "context.getSharedPrefere\u2026)\n                .edit()"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Ls9/i0;->j:Lf9/p1;

    invoke-virtual {p1, v4, v2}, Lf9/p1;->setSearchableEnable(Ljava/lang/String;Z)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Ls9/f0;

    invoke-direct {v9, p0, v4, v1}, Ls9/f0;-><init>(Ls9/i0;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p0, Li9/c;->e:Li9/c;

    const-string p1, "312"

    invoke-virtual {p0, p1, v4}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    return v5

    :goto_0
    check-cast p0, Landroidx/appcompat/widget/f2;

    check-cast v4, Lra/g0;

    const-string v0, "$this_apply"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/appcompat/widget/f2;->a()V

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p0

    const p1, 0x7f0a039e

    if-ne p0, p1, :cond_4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Loa/e;

    if-eqz p0, :cond_8

    iget-object p0, v4, Lra/g0;->F:Loa/c;

    if-eqz p0, :cond_1

    iget-object p0, p0, Loa/c;->h:Loa/s;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    move-object v1, p0

    goto :goto_2

    :cond_1
    :goto_1
    iget-object p0, v4, Lra/g0;->G:Loa/a;

    if-eqz p0, :cond_2

    iget-object p0, p0, Loa/a;->j:Loa/q;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    :cond_2
    :goto_2
    if-nez v1, :cond_3

    goto/16 :goto_3

    :cond_3
    invoke-virtual {v4, v1}, Lra/g0;->c(Landroid/view/View;)V

    goto/16 :goto_3

    :cond_4
    const p1, 0x7f0a039b

    const-string v0, "201"

    if-ne p0, p1, :cond_6

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    instance-of p0, p0, Landroid/app/Activity;

    const-string p1, ""

    const-string v3, "2011"

    if-eqz p0, :cond_5

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v6, "com.honeyspace.data.prefs"

    invoke-virtual {p0, v6, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "CleanUpPageAlert"

    invoke-interface {p0, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/app/Activity;

    new-instance v1, Lra/s;

    const/4 v2, 0x2

    invoke-direct {v1, v4, v2}, Lra/s;-><init>(Lra/g0;I)V

    sget-object v2, Lcom/honeyspace/ui/honeypots/appscreen/presentation/CleanUpPageConfirmDialog;->e:Lum/c;

    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object p0

    new-instance v2, Lcom/honeyspace/ui/honeypots/appscreen/presentation/CleanUpPageConfirmDialog;

    invoke-direct {v2}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/CleanUpPageConfirmDialog;-><init>()V

    const-string v6, "CleanUpPageConfirmDialog"

    invoke-virtual {p0, v2, v6}, Landroid/app/FragmentTransaction;->add(Landroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    invoke-virtual {p0}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    sput-object v1, Lcom/honeyspace/ui/honeypots/appscreen/presentation/CleanUpPageConfirmDialog;->e:Lum/c;

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/CleanUpPageConfirmDialog;->h:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Lra/g0;->f()Lta/d;

    move-result-object p0

    sget-object v1, Lta/d;->e:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {p0, v0, v3, p1}, Lta/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lra/c0;

    invoke-direct {v9, v4, v1}, Lra/c0;-><init>(Lra/g0;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v4}, Lra/g0;->f()Lta/d;

    move-result-object p0

    sget-object v1, Lta/d;->e:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {p0, v0, v3, p1}, Lta/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    const p1, 0x7f0a039d

    if-ne p0, p1, :cond_7

    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "com.android.homescreen.settings.HomeScreenSettingsActivity"

    invoke-virtual {p0, p1, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    const p1, 0x8000

    invoke-virtual {p0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    iget-object p1, v4, Lra/g0;->r:Lcom/honeyspace/sdk/HoneyState;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->setPreviousState(Lcom/honeyspace/sdk/HoneyState;)V

    invoke-virtual {v4}, Lra/g0;->f()Lta/d;

    move-result-object p0

    const-string p1, "2012"

    const-string v1, "1"

    invoke-virtual {p0, v0, p1, v1}, Lta/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    const p1, 0x7f0a039c

    if-ne p0, p1, :cond_8

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getAPPS_SUPPORT_DISCOVER_TAB()Z

    move-result p0

    if-eqz p0, :cond_8

    sget-object p0, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/util/PackageUtils;->startDiscoverSettingsActivity(Landroid/content/Context;)V

    :cond_8
    :goto_3
    return v5

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method
