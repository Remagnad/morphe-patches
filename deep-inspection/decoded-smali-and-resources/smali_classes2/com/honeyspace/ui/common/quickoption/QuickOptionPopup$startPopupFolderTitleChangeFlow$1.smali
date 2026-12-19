.class final Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->startPopupFolderTitleChangeFlow()V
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
    c = "com.honeyspace.ui.common.quickoption.QuickOptionPopup$startPopupFolderTitleChangeFlow$1"
    f = "QuickOptionPopup.kt"
    i = {}
    l = {
        0xc6
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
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

    new-instance p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;-><init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    invoke-static {p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->access$getTitleView$p(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

    move-result-object p1

    const-string v1, "titleView"

    const/4 v3, 0x0

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->getFolderTitleText()Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;->getPopupItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object v4, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    invoke-static {v4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->access$getTitleView$p(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->getFolderTitleText()Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "startPopupFolderTitleChangeFlow "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getUpdateLabel()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_4
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_5
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method
