.class Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/graphics/HardwareRenderer$FrameDrawingCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;->scheduleApply([Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$SurfaceParams;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

.field final synthetic val$params:[Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$SurfaceParams;

.field final synthetic val$toApplySeqNo:I


# direct methods
.method public constructor <init>(Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;I[Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$SurfaceParams;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

    iput p2, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->val$toApplySeqNo:I

    iput-object p3, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->val$params:[Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$SurfaceParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFrameDraw(J)V
    .locals 6

    iget-object v0, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

    invoke-static {v0}, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;->b(Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;)Landroid/view/SurfaceControl;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

    invoke-static {v0}, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;->b(Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;)Landroid/view/SurfaceControl;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const-string v0, "Sync transaction frameNumber="

    invoke-static {v0, p1, p2}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    const-wide/16 v2, 0x8

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    iget-object v4, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->val$params:[Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$SurfaceParams;

    array-length v4, v4

    :goto_0
    add-int/lit8 v4, v4, -0x1

    if-ltz v4, :cond_1

    iget-object v5, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->val$params:[Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$SurfaceParams;

    aget-object v5, v5, v4

    invoke-virtual {v5, v0}, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$SurfaceParams;->applyTo(Landroid/view/SurfaceControl$Transaction;)V

    goto :goto_0

    :cond_1
    iget-object v4, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

    invoke-static {v4}, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;->c(Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;)Landroid/view/ViewRootImpl;

    move-result-object v4

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

    invoke-static {v4}, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;->c(Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;)Landroid/view/ViewRootImpl;

    move-result-object v4

    invoke-virtual {v4, v0, p1, p2}, Landroid/view/ViewRootImpl;->mergeWithNextTransaction(Landroid/view/SurfaceControl$Transaction;J)V

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    :goto_1
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    iget-object p1, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

    invoke-static {p1}, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;->a(Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;)Landroid/os/Handler;

    move-result-object p1

    iget p0, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->val$toApplySeqNo:I

    invoke-static {p1, v1, p0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void

    :cond_3
    :goto_2
    iget-object p1, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

    invoke-static {p1}, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;->a(Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;)Landroid/os/Handler;

    move-result-object p1

    iget p0, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$2;->val$toApplySeqNo:I

    invoke-static {p1, v1, p0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
