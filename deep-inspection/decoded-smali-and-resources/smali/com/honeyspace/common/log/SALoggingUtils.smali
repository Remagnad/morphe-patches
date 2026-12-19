.class public final Lcom/honeyspace/common/log/SALoggingUtils;
.super Lcom/honeyspace/common/log/LoggingThread;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

.field private static final INVALID_LONG_VALUE:J = -0x1L

.field private static final INVALID_STRING_VALUE:Ljava/lang/String; = ""

.field public static final SA_APPLICATION:Ljava/lang/String; = "application"

.field public static final SA_CATEGORY:Ljava/lang/String; = "category"

.field public static final SA_DETAIL:Ljava/lang/String; = "detail"

.field public static final SA_EVENT_ID:Ljava/lang/String; = "event_id"

.field public static final SA_POSITION:Ljava/lang/String; = "position"

.field public static final SA_SCREEN_ID:Ljava/lang/String; = "screen_id"

.field public static final SA_SOURCE:Ljava/lang/String; = "source"

.field public static final SA_VALUE_LONG:Ljava/lang/String; = "long"

.field private static final SERVICE_ID:Ljava/lang/String;

.field private static final TRACKING_ID:Ljava/lang/String;

.field private static final VERSION:Ljava/lang/String;

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/log/SALoggingUtils;

    invoke-direct {v0}, Lcom/honeyspace/common/log/SALoggingUtils;-><init>()V

    sput-object v0, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    const-string v0, "SALoggingUtils"

    sput-object v0, Lcom/honeyspace/common/log/SALoggingUtils;->tag:Ljava/lang/String;

    const-string v0, "4C7-399-5010210"

    sput-object v0, Lcom/honeyspace/common/log/SALoggingUtils;->TRACKING_ID:Ljava/lang/String;

    const-string v0, "exitmqobp9"

    sput-object v0, Lcom/honeyspace/common/log/SALoggingUtils;->SERVICE_ID:Ljava/lang/String;

    const-string v0, "15.0"

    sput-object v0, Lcom/honeyspace/common/log/SALoggingUtils;->VERSION:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/log/LoggingThread;-><init>()V

    return-void
.end method

.method public static synthetic a(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V
    .locals 6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p5

    move-wide v3, p2

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$lambda$2(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;JLjava/lang/String;)V

    return-void
.end method

.method public static synthetic sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V
    .locals 5

    and-int/lit8 v0, p7, 0x2

    const-string v1, ""

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    move-object v0, p2

    :goto_0
    and-int/lit8 v2, p7, 0x4

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, p3

    :goto_1
    and-int/lit8 v2, p7, 0x8

    if-eqz v2, :cond_2

    const-wide/16 v2, -0x1

    goto :goto_2

    :cond_2
    move-wide v2, p4

    :goto_2
    and-int/lit8 v4, p7, 0x10

    if-eqz v4, :cond_3

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    goto :goto_3

    :cond_3
    move-object v4, p6

    :goto_3
    move-object p2, p0

    move-object p3, p1

    move-object p4, v0

    move-object p5, v1

    move-wide p6, v2

    move-object p8, v4

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;)V

    return-void
.end method

.method private static final sendEvent$lambda$2(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;JLjava/lang/String;)V
    .locals 4

    const-string v0, "$eventId"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$screenId"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$dimension"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$detail"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/samsung/context/sdk/samsunganalytics/SamsungAnalytics;->getInstance()Lcom/samsung/context/sdk/samsunganalytics/SamsungAnalytics;

    move-result-object v0

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    new-instance p5, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$ScreenViewBuilder;

    invoke-direct {p5}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$ScreenViewBuilder;-><init>()V

    invoke-virtual {p5, p1}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$ScreenViewBuilder;->setScreenView(Ljava/lang/String;)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$ScreenViewBuilder;

    move-result-object p5

    invoke-virtual {p5}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$ScreenViewBuilder;->build()Ljava/util/Map;

    move-result-object p5

    goto :goto_1

    :cond_1
    new-instance v1, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    invoke-direct {v1}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;-><init>()V

    invoke-virtual {v1, p1}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->setScreenView(Ljava/lang/String;)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->setEventId(Ljava/lang/String;)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    move-result-object v1

    const-wide/16 v2, -0x1

    cmp-long v2, p3, v2

    if-eqz v2, :cond_2

    invoke-virtual {v1, p3, p4}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->setEventValue(J)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    :cond_2
    const-string v2, ""

    invoke-static {p5, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "det"

    invoke-interface {p2, v2, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-virtual {v1, p2}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->setDimension(Ljava/util/Map;)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    invoke-virtual {v1}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->build()Ljava/util/Map;

    move-result-object p5

    :goto_1
    invoke-virtual {v0, p5}, Lcom/samsung/context/sdk/samsunganalytics/SamsungAnalytics;->sendLog(Ljava/util/Map;)I

    sget-object p5, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    const-string v0, "SA Logging screenID: "

    const-string v1, " eventId: "

    const-string v2, " detail: "

    invoke-static {v0, p1, v1, p0, v2}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " value: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p5, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final getShardPreferenceEditor(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "name"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-virtual {p1, p2, p0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "context.getSharedPrefere\u2026text.MODE_PRIVATE).edit()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/log/SALoggingUtils;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final registerSharedPreference(Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string p0, "name"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "list"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/samsung/context/sdk/samsunganalytics/SamsungAnalytics;->getInstance()Lcom/samsung/context/sdk/samsunganalytics/SamsungAnalytics;

    move-result-object p0

    new-instance v0, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$SettingPrefBuilder;

    invoke-direct {v0}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$SettingPrefBuilder;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$SettingPrefBuilder;->addKey(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$SettingPrefBuilder;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$SettingPrefBuilder;->build()Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/context/sdk/samsunganalytics/SamsungAnalytics;->registerSettingPref(Ljava/util/Map;)V

    return-void
.end method

.method public final sendEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "screenId"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventId"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "detail"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dimension"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/common/log/a;

    move-object v1, v0

    move-object v2, p2

    move-object v3, p1

    move-wide v4, p4

    move-object v6, p3

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/common/log/a;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/log/LoggingThread;->launchLogging(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final setConfiguration(Landroid/app/Application;)V
    .locals 7

    const-string p0, "app"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/context/sdk/samsunganalytics/Configuration;

    invoke-direct {p0}, Lcom/samsung/context/sdk/samsunganalytics/Configuration;-><init>()V

    sget-object v0, Lcom/honeyspace/common/log/SALoggingUtils;->TRACKING_ID:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/samsung/context/sdk/samsunganalytics/Configuration;->setTrackingId(Ljava/lang/String;)Lcom/samsung/context/sdk/samsunganalytics/Configuration;

    move-result-object p0

    sget-object v1, Lcom/honeyspace/common/log/SALoggingUtils;->VERSION:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/samsung/context/sdk/samsunganalytics/Configuration;->setVersion(Ljava/lang/String;)Lcom/samsung/context/sdk/samsunganalytics/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/context/sdk/samsunganalytics/Configuration;->enableAutoDeviceId()Lcom/samsung/context/sdk/samsunganalytics/Configuration;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/samsung/context/sdk/samsunganalytics/Configuration;->setAlwaysRunningApp(Z)Lcom/samsung/context/sdk/samsunganalytics/Configuration;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/samsung/context/sdk/samsunganalytics/SamsungAnalytics;->setConfiguration(Landroid/app/Application;Lcom/samsung/context/sdk/samsunganalytics/Configuration;)V

    invoke-static {p1, v0}, Lxn/s;->N(Landroid/content/Context;Ljava/lang/String;)V

    sget p0, Lzl/b;->e:I

    const/4 v2, 0x3

    if-ne p0, v2, :cond_0

    const-string p0, "setDefaultConfiguration can\'t be used because CustomLogging is using"

    invoke-static {p0}, Lxn/s;->j0(Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_0
    sget-object p0, Lzl/b;->a:Lh0/e;

    if-eqz p0, :cond_1

    const-string p0, "setDefaultConfiguration is already set"

    invoke-static {p0}, Lxn/s;->j0(Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_1
    const/4 p0, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "com.sec.android.diagmonagent"

    invoke-virtual {v2, v3, p0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v2, "DMA Client is not exist"

    invoke-static {v2}, Lxn/s;->o(Ljava/lang/String;)V

    move v2, p0

    :goto_0
    if-nez v2, :cond_2

    sget-object p0, Lbm/a;->a:Ljava/lang/String;

    const-string v0, "It is not supported : NO_DMA"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_4

    :cond_2
    new-instance v2, Lh0/e;

    invoke-direct {v2, p1}, Lh0/e;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lh0/e;->d:Ljava/lang/Object;

    const-string v0, "D"

    iput-object v0, v2, Lh0/e;->f:Ljava/io/Serializable;

    invoke-static {p1}, Lbm/a;->a(Landroid/content/Context;)I

    move-result v3

    const-string v4, "S"

    if-ne v3, v1, :cond_7

    iget-object v3, v2, Lh0/e;->i:Ljava/lang/Object;

    check-cast v3, Lcom/google/gson/internal/e;

    iget-object v5, v2, Lh0/e;->f:Ljava/io/Serializable;

    check-cast v5, Ljava/lang/String;

    iput-object v5, v3, Lcom/google/gson/internal/e;->c:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "Y"

    if-eqz v4, :cond_3

    iput-object v6, v3, Lcom/google/gson/internal/e;->c:Ljava/lang/Object;

    :cond_3
    iget-object v4, v3, Lcom/google/gson/internal/e;->c:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, v3, Lcom/google/gson/internal/e;->c:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, v3, Lcom/google/gson/internal/e;->c:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    sget-object v0, Lbm/a;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Wrong agreement : "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iput-boolean p0, v3, Lcom/google/gson/internal/e;->b:Z

    goto :goto_3

    :cond_5
    :goto_1
    iput-boolean v1, v3, Lcom/google/gson/internal/e;->b:Z

    goto :goto_3

    :cond_6
    sget-object v0, Lbm/a;->a:Ljava/lang/String;

    const-string v4, "Empty agreement"

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iput-boolean p0, v3, Lcom/google/gson/internal/e;->b:Z

    goto :goto_3

    :cond_7
    iget-object v3, v2, Lh0/e;->f:Ljava/io/Serializable;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, v2, Lh0/e;->f:Ljava/io/Serializable;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_2

    :cond_8
    iput-boolean p0, v2, Lh0/e;->a:Z

    goto :goto_3

    :cond_9
    :goto_2
    iput-boolean v1, v2, Lh0/e;->a:Z

    :goto_3
    sput-object v2, Lzl/b;->a:Lh0/e;

    const/4 p0, 0x2

    sput p0, Lzl/b;->e:I

    invoke-static {p0}, Lw1/a;->g(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "setConfiguration type : "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lxn/s;->m(Ljava/lang/String;)V

    invoke-static {}, Lzl/b;->Q()V

    :goto_4
    :try_start_1
    sget-object p0, Lzl/b;->a:Lh0/e;

    if-nez p0, :cond_a

    sget-object p0, Lbm/a;->a:Ljava/lang/String;

    const-string p1, "UncaughtExceptionLogging can\'t be enabled because Configuration is null"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :catch_1
    move-exception p0

    goto :goto_5

    :cond_a
    iget-object v0, p0, Lh0/e;->c:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object p0, p0, Lh0/e;->d:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-static {v0, p0}, Lxn/s;->N(Landroid/content/Context;Ljava/lang/String;)V

    sget p0, Lzl/b;->e:I

    if-ne p0, v1, :cond_b

    const-string p0, "You first have to call configuration method"

    invoke-static {p0}, Lxn/s;->j0(Ljava/lang/String;)V

    goto :goto_6

    :cond_b
    sget-boolean p0, Lzl/b;->d:Z

    if-eqz p0, :cond_c

    const-string p0, "UncaughtExceptionLogging is already enabled"

    invoke-static {p0}, Lxn/s;->j0(Ljava/lang/String;)V

    goto :goto_6

    :cond_c
    sput-boolean v1, Lzl/b;->d:Z

    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p0

    sput-object p0, Lzl/b;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    new-instance p0, Lzl/a;

    sget-object v0, Lzl/b;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    sget-object v1, Lzl/b;->a:Lh0/e;

    invoke-direct {p0, p1, v0, v1}, Lzl/a;-><init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;Lh0/e;)V

    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    :goto_5
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "failed to enableUncaughtExceptionLogging"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lxn/s;->o(Ljava/lang/String;)V

    :goto_6
    return-void
.end method
