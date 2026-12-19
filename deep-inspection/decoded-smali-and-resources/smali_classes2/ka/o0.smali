.class public final Lka/o0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lka/y1;


# direct methods
.method public constructor <init>(Lka/y1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lka/o0;->h:Lka/y1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lka/o0;

    iget-object p0, p0, Lka/o0;->h:Lka/y1;

    invoke-direct {v0, p0, p2}, Lka/o0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lka/o0;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lka/o0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lka/o0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lka/o0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lka/o0;->e:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->isStart()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p0, p0, Lka/o0;->h:Lka/y1;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isMoveMode()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->getSender()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->OHTER:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    if-ne p1, v0, :cond_2

    iget-object p0, p0, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    const/4 p1, 0x0

    const-string v0, "applistFastRecyclerView"

    if-eqz p0, :cond_1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getCurrentCellLayout(I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityMoveOperator()Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    move-result-object p0

    if-eqz p0, :cond_2

    sget-object p1, Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;->ETC:Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->endMoveItem(Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;)V

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
