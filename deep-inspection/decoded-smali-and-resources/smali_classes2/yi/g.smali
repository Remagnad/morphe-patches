.class public final Lyi/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/view/SemWindowManager$FoldStateListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/honeyspace/common/log/LogTag;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;I)V
    .locals 0

    iput p2, p0, Lyi/g;->a:I

    iput-object p1, p0, Lyi/g;->b:Lcom/honeyspace/common/log/LogTag;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onFoldStateChanged(Z)V
    .locals 4

    iget v0, p0, Lyi/g;->a:I

    const-string v1, "onFoldStateChanged "

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lyi/g;->b:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Lyi/i;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lyi/g;->b:Lcom/honeyspace/common/log/LogTag;

    check-cast p0, Lyi/i;

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->A1()V

    return-void

    :goto_0
    iget-object v0, p0, Lyi/g;->b:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;

    iget-boolean v2, v0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->q:Z

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lyi/g;->b:Lcom/honeyspace/common/log/LogTag;

    check-cast p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;

    iget-boolean v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->t:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->q:Z

    if-eq v0, p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->t:Z

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onTableModeChanged(Z)V
    .locals 0

    return-void
.end method
