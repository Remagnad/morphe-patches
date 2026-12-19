.class final Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic $componentCallbacks:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$componentCallbacks$1;

.field final synthetic $deviceStateCallback:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;

.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$componentCallbacks$1;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;->$deviceStateCallback:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;

    iput-object p3, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;->$componentCallbacks:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$componentCallbacks$1;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    const-string v1, "Gesture extraDisplayInfo monitor close"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->access$getDeviceStateManager$p(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)Landroid/hardware/devicestate/DeviceStateManager;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;->$deviceStateCallback:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;

    check-cast v1, Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;

    invoke-virtual {v0, v1}, Landroid/hardware/devicestate/DeviceStateManager;->unregisterCallback(Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->access$getWindowContext(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;->$componentCallbacks:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$componentCallbacks$1;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    :cond_0
    return-void
.end method
