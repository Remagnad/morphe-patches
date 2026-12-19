.class public final Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation


# instance fields
.field private _currentHost:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

.field private final context:Landroid/content/Context;

.field private final coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field private final deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field private final honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

.field private final preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;

.field private final widgetInteraction:Lcom/honeyspace/sdk/transition/WidgetInteraction;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/transition/WidgetInteraction;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 8
    .param p1    # Landroid/content/Context;
        .annotation runtime Lcom/honeyspace/common/di/qualifier/HomeAppContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetInteraction"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->widgetInteraction:Lcom/honeyspace/sdk/transition/WidgetInteraction;

    iput-object p4, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p5, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object p6, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p7, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    const-string p6, "HoneyAppWidgetHostHolder"

    iput-object p6, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->tag:Ljava/lang/String;

    new-instance p6, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->getShouldGetFrontHost()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x401

    goto :goto_0

    :cond_0
    const/16 v0, 0x400

    :goto_0
    move v5, v0

    move-object v0, p6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p5

    move-object v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/transition/WidgetInteraction;Lcom/honeyspace/sdk/source/PreferenceDataSource;ILcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySystemSource;)V

    iput-object p6, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->_currentHost:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isFrontHost()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "FRONT"

    goto :goto_1

    :cond_1
    const-string p1, "MAIN"

    :goto_1
    const-string p2, "Widget Host created for "

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final getShouldGetFrontHost()Z
    .locals 3

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay()Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    const/4 v0, 0x0

    invoke-static {p0, v1, v2, v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    move v1, v2

    :cond_1
    return v1
.end method


# virtual methods
.method public final createPreviewHost()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;
    .locals 9

    new-instance v8, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->widgetInteraction:Lcom/honeyspace/sdk/transition/WidgetInteraction;

    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->getShouldGetFrontHost()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x401

    goto :goto_0

    :cond_0
    const/16 v0, 0x400

    :goto_0
    move v5, v0

    iget-object v6, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v7, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/transition/WidgetInteraction;Lcom/honeyspace/sdk/source/PreferenceDataSource;ILcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v8
.end method

.method public final getCurrentHost()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->_currentHost:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final refreshHost()V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->_currentHost:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isFrontHost()Z

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->getShouldGetFrontHost()Z

    move-result v1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->_currentHost:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->stopListening()V

    new-instance v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->widgetInteraction:Lcom/honeyspace/sdk/transition/WidgetInteraction;

    iget-object v5, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->getShouldGetFrontHost()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x401

    goto :goto_0

    :cond_0
    const/16 v1, 0x400

    :goto_0
    move v6, v1

    iget-object v7, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v8, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/transition/WidgetInteraction;Lcom/honeyspace/sdk/source/PreferenceDataSource;ILcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySystemSource;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->_currentHost:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isFrontHost()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "FRONT"

    goto :goto_1

    :cond_1
    const-string v0, "MAIN"

    :goto_1
    const-string v1, "Widget Host refreshed to "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    return-void
.end method
