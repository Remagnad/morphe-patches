.class final Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/FastRecyclerViewModel;-><init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneyScreenManager;Lkotlinx/coroutines/CoroutineScope;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.FastRecyclerViewModel$5"
    f = "FastRecyclerViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field synthetic I$0:I

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/FastRecyclerViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/FastRecyclerViewModel;Lcom/honeyspace/common/utils/CoverSyncHelper;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/FastRecyclerViewModel;",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->this$0:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    iput-object p2, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->$coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->this$0:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->$coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-direct {v0, v1, p0, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;-><init>(Lcom/honeyspace/ui/common/FastRecyclerViewModel;Lcom/honeyspace/common/utils/CoverSyncHelper;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->I$0:I

    return-object v0
.end method

.method public final invoke(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->invoke(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->I$0:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->this$0:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->$coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->isPreview()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay(Z)Z

    move-result v1

    add-int/2addr v1, p1

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->access$setCurrentPageForSync$p(Lcom/honeyspace/ui/common/FastRecyclerViewModel;I)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;->this$0:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-static {p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->access$getCurrentPageForSync$p(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateCurrentPage: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", forSync = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
