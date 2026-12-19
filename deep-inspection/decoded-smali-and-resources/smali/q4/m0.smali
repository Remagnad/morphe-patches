.class public final synthetic Lq4/m0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/android/homescreen/settings/SettingsFragment;

.field public final synthetic i:Landroid/view/ViewGroup;

.field public final synthetic j:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/ViewGroup;Landroid/widget/LinearLayout;Lcom/android/homescreen/settings/SettingsFragment;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, Lq4/m0;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/m0;->i:Landroid/view/ViewGroup;

    iput-object p2, p0, Lq4/m0;->j:Landroid/view/View;

    iput-object p3, p0, Lq4/m0;->h:Lcom/android/homescreen/settings/SettingsFragment;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/android/homescreen/settings/SettingsFragment;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, Lq4/m0;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/m0;->h:Lcom/android/homescreen/settings/SettingsFragment;

    iput-object p2, p0, Lq4/m0;->i:Landroid/view/ViewGroup;

    iput-object p3, p0, Lq4/m0;->j:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 8

    const-string p1, "<get-sharedPrefs>(...)"

    iget v0, p0, Lq4/m0;->e:I

    const/4 v1, 0x0

    const-string v2, "home_setting_show_easy_mode_tips"

    iget-object v3, p0, Lq4/m0;->h:Lcom/android/homescreen/settings/SettingsFragment;

    const-string v4, "this$0"

    iget-object v5, p0, Lq4/m0;->j:Landroid/view/View;

    const-string v6, "$easyModeSettingLayout"

    iget-object p0, p0, Lq4/m0;->i:Landroid/view/ViewGroup;

    const-string v7, "$root"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget v0, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {p0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object p0, v3, Lcom/android/homescreen/settings/SettingsFragment;->L:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :goto_0
    sget v0, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "Failed to start EasyMode activity. error : "

    iget-object v4, v3, Lcom/android/homescreen/settings/SettingsFragment;->C:Ljava/lang/String;

    :try_start_0
    invoke-virtual {v3}, Lcom/android/homescreen/settings/SettingsFragment;->y()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/d0;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v6

    invoke-virtual {v6}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :catch_1
    move-exception v6

    invoke-virtual {v6}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object p0, v3, Lcom/android/homescreen/settings/SettingsFragment;->L:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
