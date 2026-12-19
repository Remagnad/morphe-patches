.class public final Lcom/honeyspace/common/plugin/HPlugInAutoBackup;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/plugin/HPlugInAutoBackup$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/plugin/HPlugInAutoBackup$Companion;

.field private static final DATE_MILLIS:I = 0x5265c00

.field private static final ENABLED:Ljava/lang/String; = "homeup_autobackup_enabled"

.field private static final FREQUENCY:Ljava/lang/String; = "homeup_autobackup_frequency"

.field private static final FREQUENCY_DAY:I = 0x1

.field private static final FREQUENCY_NONE:I = 0x0

.field private static final FREQUENCY_WEEK:I = 0x2

.field private static final LAST_BACKUP:Ljava/lang/String; = "homeup_autobackup_last_date"

.field private static final PREFS_FILE_NAME:Ljava/lang/String; = "com.sec.android.app.launcher.prefs"


# instance fields
.field private backupCallback:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private enabled:Z

.field private frequency:I

.field private path:Ljava/lang/String;

.field private final sharedPreferences$delegate:Lmm/d;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->Companion:Lcom/honeyspace/common/plugin/HPlugInAutoBackup$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "HPlugInAutoBackup"

    iput-object v0, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->tag:Ljava/lang/String;

    const-string v0, "/storage/emulated/0/Android/data/com.sec.android.app.launcher/files/.AutoBackup"

    iput-object v0, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->path:Ljava/lang/String;

    new-instance v0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup$sharedPreferences$2;

    invoke-direct {v0, p1}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup$sharedPreferences$2;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->sharedPreferences$delegate:Lmm/d;

    invoke-direct {p0}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "homeup_autobackup_enabled"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->enabled:Z

    invoke-direct {p0}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "homeup_autobackup_frequency"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->frequency:I

    return-void
.end method

.method private final getSharedPreferences()Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->sharedPreferences$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    return-object p0
.end method


# virtual methods
.method public final getBackupCallback()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->backupCallback:Lum/c;

    return-object p0
.end method

.method public final getEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->enabled:Z

    return p0
.end method

.method public final getFrequency()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->frequency:I

    return p0
.end method

.method public final getPath()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->path:Ljava/lang/String;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final run(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-string v0, "homeup_autobackup_last_date"

    const-string v1, "Backup finished : "

    const-string v2, "date"

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "dateFormat"

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->enabled:Z

    if-eqz v2, :cond_7

    iget v2, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->frequency:I

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->backupCallback:Lum/c;

    if-nez v2, :cond_0

    goto/16 :goto_1

    :cond_0
    :try_start_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    new-instance v3, Ljava/text/SimpleDateFormat;

    invoke-direct {v3, p2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_6

    invoke-direct {p0}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v3, p2}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p2

    if-nez p2, :cond_2

    return-void

    :cond_2
    invoke-virtual {v2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {p2}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const p2, 0x5265c00

    int-to-long v4, p2

    div-long/2addr v2, v4

    iget p2, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->frequency:I

    const/4 v4, 0x1

    if-ne p2, v4, :cond_3

    const-wide/16 v4, 0x1

    cmp-long v4, v2, v4

    if-gez v4, :cond_4

    :cond_3
    const/4 v4, 0x2

    if-ne p2, v4, :cond_7

    const-wide/16 v4, 0x7

    cmp-long p2, v2, v4

    if-ltz p2, :cond_7

    :cond_4
    iget-object p2, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->backupCallback:Lum/c;

    if-eqz p2, :cond_5

    iget-object v4, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->path:Ljava/lang/String;

    invoke-interface {p2, v4}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    invoke-direct {p0}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "while doing auto backup : "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_7
    :goto_1
    return-void
.end method

.method public final save()V
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "homeup_autobackup_enabled"

    iget-boolean v2, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->enabled:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "homeup_autobackup_frequency"

    iget p0, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->frequency:I

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setBackupCallback(Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->backupCallback:Lum/c;

    return-void
.end method

.method public final setEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->enabled:Z

    return-void
.end method

.method public final setFrequency(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->frequency:I

    return-void
.end method

.method public final setPath(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->path:Ljava/lang/String;

    return-void
.end method
