.class public final Lcom/honeyspace/gesture/repository/display/DisplayRepository;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final displaySource:Lcom/honeyspace/gesture/datasource/DisplaySource;

.field private final extraDisplaySource:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

.field private final extraInfo:Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final info:Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/gesture/entity/DisplayInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/DisplaySource;Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "displaySource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "extraDisplaySource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->displaySource:Lcom/honeyspace/gesture/datasource/DisplaySource;

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->extraDisplaySource:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    const-string v0, "DisplayRepository"

    iput-object v0, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->tag:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/datasource/DisplaySource;->getInfo()Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->info:Lkotlinx/coroutines/flow/Flow;

    invoke-virtual {p2}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->getInfo()Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->extraInfo:Lkotlinx/coroutines/flow/Flow;

    return-void
.end method


# virtual methods
.method public final getExtraInfo()Lkotlinx/coroutines/flow/Flow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->extraInfo:Lkotlinx/coroutines/flow/Flow;

    return-object p0
.end method

.method public final getInfo()Lkotlinx/coroutines/flow/Flow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/gesture/entity/DisplayInfo;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->info:Lkotlinx/coroutines/flow/Flow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final loadExtraInfo()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->extraDisplaySource:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->loadInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    return-void
.end method

.method public final loadInfo()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->displaySource:Lcom/honeyspace/gesture/datasource/DisplaySource;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/datasource/DisplaySource;->loadInfo()Lcom/honeyspace/gesture/entity/DisplayInfo;

    return-void
.end method
