.class public final synthetic Ln0/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ls2/i;
.implements Lz0/d;
.implements Lcom/google/api/client/http/HttpRequestInitializer;
.implements Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$OnComputeInsetsListener;
.implements Landroidx/appcompat/widget/d2;
.implements Landroidx/appcompat/widget/e2;
.implements Lcom/android/systemui/shared/launcher/RemoteCallbackCompat$OnResultListener;
.implements Landroidx/activity/result/b;
.implements Lqj/d;
.implements Landroidx/picker3/widget/k;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Ln0/f;->e:I

    iput-object p2, p0, Ln0/f;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object p0, p0, Ln0/f;->h:Ljava/lang/Object;

    check-cast p0, Lra/g0;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lra/g0;->x:Landroidx/appcompat/widget/f2;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lra/g0;->g()Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->C:Z

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lra/g0;->x:Landroidx/appcompat/widget/f2;

    return-void
.end method

.method public final b(Ljava/lang/Object;)V
    .locals 3

    iget v0, p0, Ln0/f;->e:I

    const-string v1, "Activity Result: code = "

    const-string v2, "this$0"

    iget-object p0, p0, Ln0/f;->h:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    check-cast p0, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    check-cast p1, Landroidx/activity/result/a;

    invoke-static {p0, p1}, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->h(Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;Landroidx/activity/result/a;)V

    return-void

    :sswitch_1
    check-cast p0, Lqk/c;

    check-cast p1, Landroidx/activity/result/a;

    sget-object v0, Lqk/c;->u:[Lbn/o;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p1, Landroidx/activity/result/a;->e:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lqk/c;->t:Ljc/q1;

    invoke-virtual {p0, p1}, Ljc/q1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :sswitch_2
    check-cast p0, Loj/k;

    check-cast p1, Landroidx/activity/result/a;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p1, Landroidx/activity/result/a;->e:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Loj/k;->v:Ljc/q1;

    invoke-virtual {p0, p1}, Ljc/q1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :goto_0
    check-cast p0, Lcom/sec/android/app/launcher/search/SearchActivity;

    check-cast p1, Landroidx/activity/result/a;

    sget v0, Lcom/sec/android/app/launcher/search/SearchActivity;->t:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "searchLauncher: result="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/android/app/launcher/search/SearchActivity;->j:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/sec/android/app/launcher/search/SearchActivity;->m:Lum/c;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0xd -> :sswitch_2
        0x12 -> :sswitch_1
        0x13 -> :sswitch_0
    .end sparse-switch
.end method

.method public final c(Landroidx/preference/Preference;Ljava/io/Serializable;)Z
    .locals 6

    iget v0, p0, Ln0/f;->e:I

    const/4 v1, 0x0

    const-string v2, "null cannot be cast to non-null type kotlin.Boolean"

    const-string v3, "this$0"

    const/4 v4, 0x0

    iget-object p0, p0, Ln0/f;->h:Ljava/lang/Object;

    const/4 v5, 0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_5

    :sswitch_0
    check-cast p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    sget v0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->G:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preference"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->v()Lf9/k2;

    move-result-object v0

    invoke-virtual {v0}, Lf9/k2;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->v()Lf9/k2;

    move-result-object v0

    iget-object v0, v0, Lf9/k2;->a:Landroid/content/Context;

    const-string v2, "pref_default"

    invoke-virtual {v0, v2, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "key_oem_pregrant_confirmed"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v5, v4

    :goto_0
    if-eqz v5, :cond_2

    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->searchBranchManager:Lca/m;

    if-eqz v0, :cond_1

    const-string v1, "verifyIfBranchServiceIsDisabled"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lca/m;->h:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2

    new-instance v2, Lca/l;

    invoke-direct {v2, v0}, Lca/l;-><init>(Lca/m;)V

    invoke-static {v1, v2}, Lfm/m;->a(Ljava/lang/String;Lfm/p;)V

    goto :goto_1

    :cond_1
    const-string p0, "searchBranchManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->s()Landroidx/preference/SwitchPreference;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroidx/preference/TwoStatePreference;->X(Z)V

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_5

    new-instance v1, Landroidx/compose/ui/platform/e;

    const/16 v2, 0x19

    invoke-direct {v1, v2, p0}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    new-instance v2, Lr9/b;

    const/4 v3, 0x2

    invoke-direct {v2, v3, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {v0, v1, v2}, Lk9/c;->q(Landroid/content/Context;Lum/c;Lum/a;)Landroid/app/AlertDialog;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    :cond_3
    sget-object p0, Li9/c;->e:Li9/c;

    const-string v0, "1004"

    const-string v1, "TNC_AGREE"

    invoke-virtual {p0, v0, v1}, Li9/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->s()Landroidx/preference/SwitchPreference;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroidx/preference/TwoStatePreference;->X(Z)V

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->v()Lf9/k2;

    move-result-object v0

    invoke-virtual {v0, v4}, Lf9/k2;->b(Z)V

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->u()Lf9/p1;

    move-result-object p0

    const-string v0, "BRANCH"

    invoke-virtual {p0, v0, v4}, Lf9/p1;->setSearchableEnable(Ljava/lang/String;Z)V

    :cond_5
    :goto_2
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    sget-object p2, Li9/c;->e:Li9/c;

    iget-object p1, p1, Landroidx/preference/Preference;->s:Ljava/lang/String;

    const-string v0, "preference.key"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p2, "502"

    invoke-static {p2, p0, p1}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    return v4

    :sswitch_1
    check-cast p0, Lcom/android/quickstep/RecentsSettingsFragment;

    sget v0, Lcom/android/quickstep/RecentsSettingsFragment;->A:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "<anonymous parameter 0>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_6

    const-string v0, "com.honeyspace.recents.data.prefs"

    invoke-virtual {p1, v0, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-static {p2, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const-string v3, "pref_overview_recommended_apps"

    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6
    invoke-static {p2, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p1, p2

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    goto :goto_3

    :cond_7
    move-object v2, v1

    :goto_3
    const-string v3, "task_changer_key_suggested_apps"

    invoke-static {v2, v3, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-eq v0, v2, :cond_9

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    goto :goto_4

    :cond_8
    move-object v2, v1

    :goto_4
    invoke-static {v2, v3, v0}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-eqz v0, :cond_9

    const-string v2, "content://settings/secure/task_changer_key_suggested_apps"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    :cond_9
    instance-of p2, p2, Ljava/lang/Boolean;

    if-eqz p2, :cond_a

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string p2, "requireContext()"

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-array p2, v5, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p2, v4

    new-instance p1, Ltf/d;

    invoke-direct {p1, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p0, Ltf/a;

    invoke-direct {p0}, Ltf/a;-><init>()V

    const-string v0, "Suggested apps setting"

    iput-object v0, p0, Ltf/a;->a:Ljava/lang/String;

    iput-object p2, p0, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {p1, p0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    :cond_a
    return v5

    :goto_5
    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;

    sget p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->S:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->P:I

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->q()V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->x:Landroid/content/Context;

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->P:I

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setEdgeShowScreen showScreen : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p2, "Edge.SettingProviderUtils"

    invoke-static {p1, p2, v0}, Loc/a;->D(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Landroid/content/ContentValues;

    invoke-direct {p2}, Landroid/content/ContentValues;-><init>()V

    const-string v0, "edge_show_screen_key"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p2, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->s:Landroid/net/Uri;

    invoke-virtual {p0, p1, p2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    return v5

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x4 -> :sswitch_0
    .end sparse-switch
.end method

.method public final d(Ljava/lang/String;Lsh/c;)V
    .locals 2

    iget-object p0, p0, Ln0/f;->h:Ljava/lang/Object;

    check-cast p0, Lwh/b;

    sget v0, Lwh/b;->o:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroidx/emoji2/text/l;

    const/16 v1, 0x8

    invoke-direct {v0, p0, p1, v1, p2}, Landroidx/emoji2/text/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    const-string p1, "CommandView"

    const-string p2, "ViewHolderListener: click command"

    invoke-static {p1, p2}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    iget-object p0, p0, Lwh/b;->m:Ly0/g;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    const-wide/16 v0, 0xc8

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public final e(I)V
    .locals 2

    iget-object p0, p0, Ln0/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "Edge.ColorSelectorPreference"

    const-string v1, "Color changed Listener"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->i0:Ljava/lang/Integer;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    const/4 v0, 0x0

    check-cast p0, Lqj/e;

    invoke-virtual {p0, p1, v0}, Lqj/e;->c(IZ)V

    return-void
.end method

.method public final initialize(Lcom/google/api/client/http/HttpRequest;)V
    .locals 1

    iget-object p0, p0, Ln0/f;->h:Ljava/lang/Object;

    check-cast p0, Lg9/k3;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p0, p0, Lg9/k3;->l:I

    invoke-virtual {p1, p0}, Lcom/google/api/client/http/HttpRequest;->setReadTimeout(I)Lcom/google/api/client/http/HttpRequest;

    invoke-virtual {p1, p0}, Lcom/google/api/client/http/HttpRequest;->setConnectTimeout(I)Lcom/google/api/client/http/HttpRequest;

    return-void
.end method

.method public final onComputeInsets(Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$InsetsInfo;)V
    .locals 0

    iget-object p0, p0, Ln0/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->a(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$InsetsInfo;)V

    return-void
.end method

.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 7

    const/4 v0, 0x0

    iget v1, p0, Ln0/f;->e:I

    const v2, 0x8000

    const/4 v3, 0x1

    const-string v4, "this$0"

    iget-object p0, p0, Ln0/f;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    check-cast p0, Lxb/a;

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "item"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v1, 0x7f0a0163

    if-ne p1, v1, :cond_1

    iget-object p0, p0, Lxb/a;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    if-eqz p0, :cond_0

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    goto/16 :goto_0

    :cond_0
    const-string p0, "honeyScreenManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    const v1, 0x7f0a0165

    const/4 v4, 0x0

    const-string v5, "null cannot be cast to non-null type android.app.Activity"

    iget-object v6, p0, Lxb/a;->e:Landroid/content/Context;

    if-ne p1, v1, :cond_3

    sget-object p1, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    const-string v0, "com.samsung.android.app.dressroom"

    invoke-virtual {p1, v6, v0}, Lcom/honeyspace/ui/common/util/PackageUtils;->isPackageExist(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_0

    :cond_2
    invoke-static {v6, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Landroid/app/Activity;

    new-instance p1, Landroid/content/Intent;

    const-string v0, "com.samsung.intent.action.WALLPAPER_SETTING"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const v0, 0x10008000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/16 v0, 0xa

    const v1, 0x7f130034

    :try_start_0
    invoke-virtual {v6, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-static {v6, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Launcher does not have the permission to launch "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ". Make sure to create a MAIN intent-filter for the corresponding activity or use the exported attribute for this activity."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    invoke-static {v6, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_3
    const v1, 0x7f0a0166

    if-ne p1, v1, :cond_5

    iget-object p0, p0, Lxb/a;->k:Lum/c;

    if-eqz p0, :cond_4

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$WidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$WidgetList;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    const-string p0, "showWidgetList"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5
    const p0, 0x7f0a0164

    if-ne p1, p0, :cond_6

    invoke-static {v6, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p0, v6

    check-cast p0, Landroid/app/Activity;

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.android.homescreen.settings.HomeScreenSettingsActivity"

    invoke-virtual {p1, v6, v0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_6
    move v3, v4

    :goto_0
    return v3

    :goto_1
    check-cast p0, Lvc/i;

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lvc/i;->o:Landroidx/appcompat/widget/f2;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroidx/appcompat/widget/f2;->a()V

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x7f0a0306

    if-ne p1, v0, :cond_7

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.android.quickstep.RecentsSettingsActivity"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "Intent().setClassName(co\u2026ASS_NAME_RECENTS_SETTING)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "context"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ltf/d;

    invoke-direct {p1, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p0, Ltf/a;

    invoke-direct {p0}, Ltf/a;-><init>()V

    const-string v0, "More Settings"

    iput-object v0, p0, Ltf/a;->a:Ljava/lang/String;

    invoke-static {p1, p0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    :cond_7
    return v3

    :cond_8
    const-string p0, "popupMenu"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public final onResult(Landroid/os/Bundle;)V
    .locals 6

    iget-object p0, p0, Ln0/f;->h:Ljava/lang/Object;

    check-cast p0, Lue/i;

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lue/i;->e:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lue/g;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lue/g;-><init>(Lue/i;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
