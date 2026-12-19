.class final Lcom/honeyspace/common/log/SALogging$sharedPref$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/log/SALogging;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/plugin/HPlugInAutoBackup;)V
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
.field final synthetic this$0:Lcom/honeyspace/common/log/SALogging;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/log/SALogging;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/log/SALogging$sharedPref$2;->this$0:Lcom/honeyspace/common/log/SALogging;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/content/SharedPreferences;
    .locals 2

    .line 2
    iget-object p0, p0, Lcom/honeyspace/common/log/SALogging$sharedPref$2;->this$0:Lcom/honeyspace/common/log/SALogging;

    invoke-static {p0}, Lcom/honeyspace/common/log/SALogging;->access$getContext$p(Lcom/honeyspace/common/log/SALogging;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "com.sec.android.app.launcher.prefs.sa"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/log/SALogging$sharedPref$2;->invoke()Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
