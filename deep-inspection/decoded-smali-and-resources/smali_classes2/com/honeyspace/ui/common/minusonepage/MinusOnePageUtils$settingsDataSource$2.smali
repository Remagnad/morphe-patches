.class final Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$settingsDataSource$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/HoneySystemSource;)V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$settingsDataSource$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 1

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$settingsDataSource$2;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    invoke-static {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$getContext$p(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 3
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getCommonSettingsDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$settingsDataSource$2;->invoke()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0
.end method
