.class Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;->addAfterApplyCallback(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

.field final synthetic val$afterApplyCallback:Ljava/lang/Runnable;

.field final synthetic val$oldCallback:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$3;->this$0:Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat;

    iput-object p2, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$3;->val$afterApplyCallback:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$3;->val$oldCallback:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$3;->val$afterApplyCallback:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    iget-object p0, p0, Lcom/android/systemui/shared/launcher/SyncRtSurfaceTransactionApplierCompat$3;->val$oldCallback:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
