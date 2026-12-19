.class final Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$windowBounds$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$windowBounds$2;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$windowBounds$2;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->access$getContext$p(Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;)Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "context"

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-class v3, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {v0, v3}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 3
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$windowBounds$2;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    invoke-static {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->access$getContext$p(Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    .line 4
    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$windowBounds$2;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0
.end method
