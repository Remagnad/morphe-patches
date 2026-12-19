.class public final synthetic Lq4/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/android/homescreen/settings/BnrSetupActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/android/homescreen/settings/BnrSetupActivity;I)V
    .locals 0

    iput p2, p0, Lq4/k;->e:I

    iput-object p1, p0, Lq4/k;->h:Lcom/android/homescreen/settings/BnrSetupActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 13

    iget p1, p0, Lq4/k;->e:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object p0, p0, Lq4/k;->h:Lcom/android/homescreen/settings/BnrSetupActivity;

    const-string v2, "this$0"

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    sget p1, Lcom/android/homescreen/settings/BnrSetupActivity;->A:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/android/homescreen/settings/BnrSetupActivity;->l(Z)V

    return-void

    :pswitch_1
    sget p1, Lcom/android/homescreen/settings/BnrSetupActivity;->A:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/android/homescreen/settings/BnrSetupActivity;->l(Z)V

    return-void

    :pswitch_2
    sget p1, Lcom/android/homescreen/settings/BnrSetupActivity;->A:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/android/homescreen/settings/BnrSetupActivity;->l(Z)V

    return-void

    :pswitch_3
    sget p1, Lcom/android/homescreen/settings/BnrSetupActivity;->A:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string p1, "applicationContext"

    invoke-static {v4, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "702"

    const-string v6, "7108"

    const-wide/16 v7, 0x0

    iget-boolean p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->x:Z

    if-eqz p1, :cond_0

    const-string p1, "2"

    goto :goto_0

    :cond_0
    const-string p1, "1"

    :goto_0
    move-object v9, p1

    const/4 v10, 0x0

    const/16 v11, 0x28

    const/4 v12, 0x0

    invoke-static/range {v3 .. v12}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    iget-boolean p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->x:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setHomeOnlySharedPreference : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "com.honeyspace.data.prefs"

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "ios_home_mode"

    invoke-interface {v2, v3, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v2, "com.sec.android.app.launcher.prefs.sa"

    invoke-virtual {p1, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->x:Z

    if-eqz v1, :cond_1

    const/4 v0, 0x2

    :cond_1
    const-string v1, "0025"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setResult(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_2
    const-string p0, "saLogging"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :goto_1
    sget p1, Lcom/android/homescreen/settings/BnrSetupActivity;->A:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/android/homescreen/settings/BnrSetupActivity;->l(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
