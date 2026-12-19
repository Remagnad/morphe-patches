.class final Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1;->onConfigurationChanged(Landroid/content/res/Configuration;)V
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
.field final synthetic $newConfig:Landroid/content/res/Configuration;

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Landroid/content/res/Configuration;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1;->$newConfig:Landroid/content/res/Configuration;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1;->invoke()Lmm/n;

    move-result-object p0

    return-object p0
.end method

.method public final invoke()Lmm/n;
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1;->$newConfig:Landroid/content/res/Configuration;

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onConfigurationChanged "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1;->$newConfig:Landroid/content/res/Configuration;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->access$setConfig$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Landroid/content/res/Configuration;)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->access$getTaskbarPot$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1;->$newConfig:Landroid/content/res/Configuration;

    .line 5
    invoke-static {v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->access$getWindowBounds(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v2

    invoke-static {v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->access$getWindowContext$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    .line 6
    invoke-static {v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->access$getTaskbarVisibilityController$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->configurationChanged(Landroid/content/res/Configuration;)V

    .line 7
    check-cast v0, Lcom/honeyspace/ui/common/taskbar/TaskbarConfigurationHandler;

    invoke-interface {v0, p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarConfigurationHandler;->configurationChanged(Landroid/content/res/Configuration;)V

    .line 8
    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
