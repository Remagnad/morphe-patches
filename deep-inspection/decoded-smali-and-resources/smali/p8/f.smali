.class public final synthetic Lp8/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lp8/j;


# direct methods
.method public synthetic constructor <init>(Lp8/j;I)V
    .locals 0

    iput p2, p0, Lp8/f;->a:I

    iput-object p1, p0, Lp8/f;->b:Lp8/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 5

    iget v0, p0, Lp8/f;->a:I

    iget-object p0, p0, Lp8/f;->b:Lp8/j;

    const-string v1, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Lmm/n;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "BackupAndRestore permission"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :goto_0
    check-cast p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;->mIsEnabled:Z

    iget v1, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;->mFrequency:I

    iget-object v2, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;->mPath:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "BackupLayoutInfo : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;->mIsEnabled:Z

    iget-object v1, p0, Lp8/j;->j:Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

    invoke-virtual {v1, v0}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->setEnabled(Z)V

    iget-object v0, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;->mPath:Ljava/lang/String;

    const-string v2, "it.mPath"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->setPath(Ljava/lang/String;)V

    iget v0, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;->mFrequency:I

    const/4 v3, -0x1

    if-eq v0, v3, :cond_0

    invoke-virtual {v1, v0}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->setFrequency(I)V

    invoke-virtual {v1}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;->save()V

    :cond_0
    iget-boolean v0, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;->mIsEnabled:Z

    if-eqz v0, :cond_2

    iget v0, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;->mFrequency:I

    if-eq v0, v3, :cond_1

    goto :goto_1

    :cond_1
    iget-object p1, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;->mPath:Ljava/lang/String;

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lp8/j;->a(Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
