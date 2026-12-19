.class public final Lpf/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lkotlinx/coroutines/CoroutineScope;

.field public final i:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field public final j:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final l:Lcom/honeyspace/common/log/SALogging;

.field public final m:Lcom/honeyspace/ui/common/model/StatusLoggingHelper;

.field public final n:Ljava/lang/String;

.field public o:Lum/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/ui/common/model/StatusLoggingHelper;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceScope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "saLogging"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "statusLoggingHelper"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpf/k;->e:Landroid/content/Context;

    iput-object p2, p0, Lpf/k;->h:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lpf/k;->i:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object p4, p0, Lpf/k;->j:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p5, p0, Lpf/k;->k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p6, p0, Lpf/k;->l:Lcom/honeyspace/common/log/SALogging;

    iput-object p7, p0, Lpf/k;->m:Lcom/honeyspace/ui/common/model/StatusLoggingHelper;

    const-string p1, "WorkspaceSALoggingHelper"

    iput-object p1, p0, Lpf/k;->n:Ljava/lang/String;

    invoke-virtual {p6}, Lcom/honeyspace/common/log/SALogging;->getStatusLoggingEvent()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance p3, Lpf/i;

    const/4 p4, 0x0

    invoke-direct {p3, p0, p4}, Lpf/i;-><init>(Lpf/k;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static a(Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    :goto_0
    if-ge v2, v1, :cond_0

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "StringBuilder().apply {\n\u2026   }\n        }.toString()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static e(Lpf/k;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/LinkedHashMap;I)V
    .locals 8

    and-int/lit8 v0, p7, 0x4

    if-eqz v0, :cond_0

    const-wide/16 p3, -0x1

    :cond_0
    move-wide v4, p3

    and-int/lit8 p3, p7, 0x8

    if-eqz p3, :cond_1

    const-string p5, ""

    :cond_1
    move-object v6, p5

    and-int/lit8 p3, p7, 0x10

    if-eqz p3, :cond_2

    new-instance p6, Ljava/util/LinkedHashMap;

    invoke-direct {p6}, Ljava/util/LinkedHashMap;-><init>()V

    :cond_2
    move-object v7, p6

    iget-object v0, p0, Lpf/k;->l:Lcom/honeyspace/common/log/SALogging;

    iget-object v1, p0, Lpf/k;->e:Landroid/content/Context;

    move-object v2, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v7}, Lcom/honeyspace/common/log/SALogging;->insertEventLog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static f(Lpf/k;Ljava/lang/String;ILjava/lang/String;I)V
    .locals 8

    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_0

    const/4 p2, -0x1

    :cond_0
    move v3, p2

    and-int/lit8 p2, p4, 0x4

    if-eqz p2, :cond_1

    const-string p3, ""

    :cond_1
    move-object v4, p3

    iget-object v0, p0, Lpf/k;->l:Lcom/honeyspace/common/log/SALogging;

    iget-object v1, p0, Lpf/k;->e:Landroid/content/Context;

    const/4 v5, 0x0

    const/16 v6, 0x10

    const/4 v7, 0x0

    move-object v2, p1

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final b(Lcom/honeyspace/ui/common/drag/DragInfo;Z)V
    .locals 5

    sget-object v0, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    :goto_1
    sget-object v3, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {p1, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v3

    if-nez v0, :cond_2

    if-nez v3, :cond_2

    return-void

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragType;->getDragTriggerType()Lcom/honeyspace/ui/common/drag/DragTriggerType;

    move-result-object v0

    sget-object v4, Lcom/honeyspace/ui/common/drag/DragTriggerType;->FROM_GUIDE:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    if-ne v0, v4, :cond_3

    move v0, v2

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ne p1, v2, :cond_4

    move v1, v2

    :cond_4
    if-eqz v3, :cond_5

    const-string p1, "1073"

    goto :goto_3

    :cond_5
    if-eqz v0, :cond_7

    if-eqz v1, :cond_6

    const-string p1, "1076"

    goto :goto_3

    :cond_6
    const-string p1, "1077"

    goto :goto_3

    :cond_7
    if-eqz v1, :cond_8

    const-string p1, "1078"

    goto :goto_3

    :cond_8
    const-string p1, "1079"

    :goto_3
    invoke-virtual {p0, p1, p2}, Lpf/k;->c(Ljava/lang/String;Z)V

    return-void
.end method

.method public final c(Ljava/lang/String;Z)V
    .locals 8

    const-string v1, "101"

    const-wide/16 v3, 0x0

    if-eqz p2, :cond_0

    const-string p2, "1"

    goto :goto_0

    :cond_0
    const-string p2, "2"

    :goto_0
    move-object v5, p2

    const/4 v6, 0x0

    const/16 v7, 0x14

    move-object v0, p0

    move-object v2, p1

    invoke-static/range {v0 .. v7}, Lpf/k;->e(Lpf/k;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/LinkedHashMap;I)V

    return-void
.end method

.method public final d(Z)V
    .locals 8

    const-string v1, "101"

    const-string v2, "101A"

    const-wide/16 v3, 0x0

    if-eqz p1, :cond_0

    const-string p1, "2"

    goto :goto_0

    :cond_0
    const-string p1, "1"

    :goto_0
    move-object v5, p1

    const/4 v6, 0x0

    const/16 v7, 0x14

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lpf/k;->e(Lpf/k;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/LinkedHashMap;I)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lpf/k;->n:Ljava/lang/String;

    return-object p0
.end method
