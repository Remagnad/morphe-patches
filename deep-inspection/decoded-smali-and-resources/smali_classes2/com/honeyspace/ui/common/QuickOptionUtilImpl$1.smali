.class final Lcom/honeyspace/ui/common/QuickOptionUtilImpl$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/QuickOptionUtilImpl;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/quickoption/DeepShortcut;Lcom/honeyspace/ui/common/quickoption/NotificationManager;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/common/log/SALogging;)V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 14

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getHoneyScreenManager$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStartDrag "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getHoneyScreenManager$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq v0, v1, :cond_0

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getHoneyScreenManager$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isDexAppsPanelOpen()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getHoneyScreenManager$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x1fa

    const/4 v13, 0x0

    invoke-static/range {v1 .. v13}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    .line 6
    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->close()V

    return-void
.end method
