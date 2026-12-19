.class public final synthetic Lx4/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ls2/j;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/preference/PreferenceFragmentCompat;


# direct methods
.method public synthetic constructor <init>(Landroidx/preference/PreferenceFragmentCompat;I)V
    .locals 0

    iput p2, p0, Lx4/i;->e:I

    iput-object p1, p0, Lx4/i;->h:Landroidx/preference/PreferenceFragmentCompat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Landroidx/preference/Preference;)Z
    .locals 5

    iget v0, p0, Lx4/i;->e:I

    const/4 v1, 0x0

    const-string v2, "it"

    const-string v3, "this$0"

    iget-object p0, p0, Lx4/i;->h:Landroidx/preference/PreferenceFragmentCompat;

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    check-cast p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    sget v0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->G:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    iget-boolean v0, p1, Landroidx/preference/TwoStatePreference;->d0:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/d0;

    move-result-object v0

    const-string v2, "requireActivity()"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, La2/c;

    const/16 v3, 0xe

    invoke-direct {v2, v3, p1, p0}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    sget-object p0, Lf9/y1;->s:Lf9/y1;

    invoke-static {v0, v2, p0}, Laa/p;->c(Landroid/content/Context;Lum/c;Lum/a;)V

    invoke-virtual {p1, v1}, Landroidx/preference/TwoStatePreference;->X(Z)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->t()Landroidx/preference/PreferenceCategory;

    move-result-object p1

    const-string v1, "all_apps"

    invoke-virtual {p1, v1}, Landroidx/preference/PreferenceGroup;->Y(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->x(Landroidx/preference/SwitchPreferenceCompat;)V

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->u()Lf9/p1;

    move-result-object p0

    const-string p1, "WEB_SEARCH"

    invoke-virtual {p0, p1, v0}, Lf9/p1;->setSearchableEnable(Ljava/lang/String;Z)V

    :goto_0
    return v4

    :pswitch_1
    check-cast p0, Lcom/android/quickstep/RecentsSettingsFragment;

    sget v0, Lcom/android/quickstep/RecentsSettingsFragment;->A:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Landroid/content/Intent;

    const-string v0, "voc://view/contactUs"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v0, "packageName"

    const-string v1, "com.sec.android.app.launcher"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "appId"

    const-string v1, "lwyvkp07y7"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f130220

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "appName"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "feedbackType"

    const-string v1, "ask"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "requireContext()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ltf/d;

    invoke-direct {p1, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p0, Ltf/a;

    invoke-direct {p0}, Ltf/a;-><init>()V

    const-string v0, "More Contact us"

    iput-object v0, p0, Ltf/a;->a:Ljava/lang/String;

    invoke-static {p1, p0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    goto :goto_1

    :cond_1
    const-string p0, "RecentsSettingsFragment"

    const-string p1, "resolveActivity for contactUs is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return v4

    :goto_2
    check-cast p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;

    sget v0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->F:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lf/o;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f14038c

    invoke-direct {p1, v0, v2}, Lf/o;-><init>(Landroid/content/Context;I)V

    iget-object v0, p1, Lf/o;->h:Ljava/lang/Object;

    check-cast v0, Lf/k;

    iget-object v2, v0, Lf/k;->a:Landroid/content/Context;

    const v3, 0x7f13027a

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v0, Lf/k;->f:Ljava/lang/CharSequence;

    new-instance v0, Lca/y;

    invoke-direct {v0, v1, p0}, Lca/y;-><init>(ILjava/lang/Object;)V

    iget-object p0, p1, Lf/o;->h:Ljava/lang/Object;

    check-cast p0, Lf/k;

    iget-object v2, p0, Lf/k;->a:Landroid/content/Context;

    const v3, 0x7f130275

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, p0, Lf/k;->g:Ljava/lang/CharSequence;

    iget-object p0, p1, Lf/o;->h:Ljava/lang/Object;

    check-cast p0, Lf/k;

    iput-object v0, p0, Lf/k;->h:Landroid/content/DialogInterface$OnClickListener;

    new-instance v0, Lo9/a;

    invoke-direct {v0, v4}, Lo9/a;-><init>(I)V

    iget-object v2, p0, Lf/k;->a:Landroid/content/Context;

    const/high16 v3, 0x1040000

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, p0, Lf/k;->i:Ljava/lang/CharSequence;

    iget-object p0, p1, Lf/o;->h:Ljava/lang/Object;

    check-cast p0, Lf/k;

    iput-object v0, p0, Lf/k;->j:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p1}, Lf/o;->b()Lf/p;

    move-result-object p0

    new-instance p1, Lca/z;

    invoke-direct {p1, p0, v1}, Lca/z;-><init>(Landroid/view/View$OnCreateContextMenuListener;I)V

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return v4

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
