.class public final Lp8/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ljava/util/HashMap;

.field public final i:Lum/a;

.field public final j:Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

.field public final k:Ljava/lang/String;

.field public final l:Lp8/f;

.field public final m:Lp8/f;

.field public n:J

.field public final o:Lp8/g;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/HashMap;Lp8/s;Lq8/g;Lcom/honeyspace/common/plugin/HPlugInAutoBackup;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginMap"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "autoBackup"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "generatedComponentManager"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp8/j;->e:Landroid/content/Context;

    iput-object p2, p0, Lp8/j;->h:Ljava/util/HashMap;

    iput-object p3, p0, Lp8/j;->i:Lum/a;

    iput-object p5, p0, Lp8/j;->j:Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

    const-string p1, "BackupAndRestoreConsumer"

    iput-object p1, p0, Lp8/j;->k:Ljava/lang/String;

    new-instance p1, Lp8/h;

    invoke-direct {p1, p0}, Lp8/h;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p5, p1}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->setBackupCallback(Lum/c;)V

    new-instance p1, Lp8/f;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lp8/f;-><init>(Lp8/j;I)V

    iput-object p1, p0, Lp8/j;->l:Lp8/f;

    new-instance p1, Lp8/f;

    const/4 p3, 0x1

    invoke-direct {p1, p0, p3}, Lp8/f;-><init>(Lp8/j;I)V

    iput-object p1, p0, Lp8/j;->m:Lp8/f;

    new-instance p1, Lp8/g;

    invoke-direct {p1, p0, p6, p2, p4}, Lp8/g;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object p1, p0, Lp8/j;->o:Lp8/g;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 10

    const/4 v0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lp8/j;->h:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp8/x;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lp8/x;->b:Lcom/sec/android/app/launcher/plugins/Plugin;

    instance-of v1, v0, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_2

    new-instance v1, Lj8/f1;

    invoke-direct {v1}, Lj8/f1;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Preview"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1}, Lj8/f1;->e(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lj8/f1;->e(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lp8/j;->n:J

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    new-instance v4, Lj8/h;

    iget-object v5, p0, Lp8/j;->e:Landroid/content/Context;

    const-string v6, "HomeStar"

    invoke-direct {v4, v5, p1, v6}, Lj8/h;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v7, p0, Lp8/j;->n:J

    iput-wide v7, v4, Lj8/h;->q:J

    sget-object v7, Lj8/j0;->i:Lj8/j0;

    invoke-virtual {v4, v1, v7}, Lj8/h;->b(Lcom/honeyspace/sdk/database/field/DisplayType;Lum/c;)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    new-instance v4, Lj8/h;

    invoke-direct {v4, v5, p1, v6}, Lj8/h;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v8, p0, Lp8/j;->n:J

    iput-wide v8, v4, Lj8/h;->q:J

    invoke-virtual {v4, v1, v7}, Lj8/h;->b(Lcom/honeyspace/sdk/database/field/DisplayType;Lum/c;)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    :cond_1
    const-string p1, "content://com.sec.android.app.launcher.grid_control/preview"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "parse(BnrUtils.MAKE_PREVIEW_URI)"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v4, "filePath"

    invoke-virtual {v1, v4, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "backupTime"

    iget-wide v6, p0, Lp8/j;->n:J

    invoke-virtual {v1, v3, v6, v7}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v3, "make_preview"

    invoke-virtual {p0, p1, v3, v2, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    invoke-interface {v0}, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;->backupComplete()V

    :cond_2
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lp8/j;->k:Ljava/lang/String;

    return-object p0
.end method
