.class Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;-><init>(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;


# direct methods
.method public constructor <init>(Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$1;->this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$1;->this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-static {p0, p1}, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;->d(Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;I)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
