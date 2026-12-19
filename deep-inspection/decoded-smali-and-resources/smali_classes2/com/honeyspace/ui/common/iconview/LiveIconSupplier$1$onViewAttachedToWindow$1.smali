.class final Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;->onViewAttachedToWindow(Landroid/view/View;)V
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
    c = "com.honeyspace.ui.common.iconview.LiveIconSupplier$1$onViewAttachedToWindow$1"
    f = "LiveIconSupplier.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $view:Landroid/view/View;

.field synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

.field final synthetic this$1:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;Landroid/view/View;Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;",
            "Landroid/view/View;",
            "Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->$view:Landroid/view/View;

    iput-object p3, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->this$1:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->$view:Landroid/view/View;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->this$1:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;

    invoke-direct {v0, v1, v2, p0, p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;-><init>(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;Landroid/view/View;Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/time/LocalDateTime;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->invoke(Ljava/time/LocalDateTime;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Ljava/time/LocalDateTime;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDateTime;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->label:I

    if-nez v0, :cond_3

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/time/LocalDateTime;

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    invoke-static {v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getType$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->formatter()Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    sget-object v1, Lmm/n;->a:Lmm/n;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    invoke-static {v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getLastUpdatedTime$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    return-object v1

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    invoke-static {v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getAppItem$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    invoke-static {v3}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getType$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    move-result-object v3

    iget-object v4, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    invoke-static {v4}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getLastUpdatedTime$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->this$1:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "time tick - "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " - "

    invoke-static {v6, p1, v3, v4, v2}, Landroid/support/v4/media/e;->A(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;->$view:Landroid/view/View;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$updateIcon(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;Landroid/view/View;)V

    return-object v1

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
