.class final Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$preferenceDataSource$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$preferenceDataSource$2;->this$0:Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$preferenceDataSource$2;->this$0:Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->access$getHoneySpaceComponentEntryPoint$p(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;)Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$preferenceDataSource$2;->invoke()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p0

    return-object p0
.end method
