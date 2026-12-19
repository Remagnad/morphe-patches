.class public final Li9/c;
.super Lcom/honeyspace/common/log/LoggingThread;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final e:Li9/c;

.field public static final h:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Li9/c;

    invoke-direct {v0}, Li9/c;-><init>()V

    sput-object v0, Li9/c;->e:Li9/c;

    const-string v0, "SearchSAUtils"

    sput-object v0, Li9/c;->h:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/log/LoggingThread;-><init>()V

    return-void
.end method

.method public static e(Ljava/lang/String;ILjava/lang/String;)V
    .locals 2

    const-string v0, "detail"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    int-to-long v0, p1

    invoke-static {p0, p2, v0, v1}, Li9/c;->g(Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

.method public static g(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 2

    const-string v0, "detail"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "det"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    invoke-direct {p1}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;-><init>()V

    const-string v1, "FD_"

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->setEventId(Ljava/lang/String;)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->setDimension(Ljava/util/Map;)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->setEventValue(J)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->build()Ljava/util/Map;

    move-result-object p0

    const-string p1, "EventBuilder()\n         \u2026\n                .build()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Li9/c;->h(Ljava/util/Map;)V

    return-void
.end method

.method public static h(Ljava/util/Map;)V
    .locals 1

    invoke-static {}, Lcom/samsung/context/sdk/samsunganalytics/SamsungAnalytics;->getInstance()Lcom/samsung/context/sdk/samsunganalytics/SamsungAnalytics;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/samsung/context/sdk/samsunganalytics/SamsungAnalytics;->sendLog(Ljava/util/Map;)I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "detail"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "evValue"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "det"

    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, p3, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Li9/c;->b(Ljava/lang/String;Ljava/util/HashMap;)V

    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 2

    new-instance v0, Lf/e;

    const/16 v1, 0x11

    invoke-direct {v0, v1, p1, p2}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/log/LoggingThread;->launchLogging(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final c(ILjava/lang/String;)V
    .locals 2

    int-to-long v0, p1

    new-instance p1, Li9/b;

    invoke-direct {p1, p2, v0, v1}, Li9/b;-><init>(Ljava/lang/String;J)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/log/LoggingThread;->launchLogging(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final d(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Landroidx/activity/b;

    const/16 v1, 0x14

    invoke-direct {v0, v1, p1}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/log/LoggingThread;->launchLogging(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final f(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "detail"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Li9/a;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1, p2}, Li9/a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/log/LoggingThread;->launchLogging(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Li9/c;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Li9/a;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1, p2}, Li9/a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/log/LoggingThread;->launchLogging(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final j(Landroid/content/Context;Lf9/t0;Lf9/p1;)V
    .locals 5

    const-string v0, "pref_default"

    :try_start_0
    sget-object v1, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    const-string v2, "com.sec.android.app.launcher.prefs.sa"

    invoke-virtual {v1, p1, v2}, Lcom/honeyspace/common/log/SALoggingUtils;->getShardPreferenceEditor(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "FD_key_show_suggested_apps"

    invoke-virtual {p2}, Lf9/t0;->f()Z

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "FD_suggested_apps_row"

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v4, "expand_suggestion_apps"

    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "FD_key_show_search_suggestion"

    invoke-virtual {p2}, Lf9/t0;->d()Z

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "FD_key_show_suggested_settings"

    invoke-virtual {p2}, Lf9/t0;->e()Z

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "FD_key_show_downloads_screenshots"

    invoke-virtual {p2}, Lf9/t0;->b()Z

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "FD_key_show_search_history"

    invoke-virtual {p2}, Lf9/t0;->c()Z

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "FD_key_show_hidden_apps"

    iget-object p2, p2, Lf9/t0;->a:Landroid/content/Context;

    invoke-virtual {p2, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v0, "show_hidden_apps"

    invoke-interface {p2, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "FD_key_select_search_locations"

    invoke-virtual {p3}, Lf9/p1;->isAllItemsEnabled()Z

    move-result v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "FD_com.samsung.android.app.galaxyfinder/branch"

    invoke-virtual {p3}, Lf9/p1;->isBranchEnable()Z

    move-result p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "updateSASettingsPref: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
