.class public final Lrd/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;

.field public final synthetic i:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lrd/f;->h:Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;

    iput-object p2, p0, Lrd/f;->i:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lrd/f;

    iget-object v0, p0, Lrd/f;->h:Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;

    iget-object p0, p0, Lrd/f;->i:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;

    invoke-direct {p1, v0, p0, p2}, Lrd/f;-><init>(Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lrd/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lrd/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lrd/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lrd/f;->e:I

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

    iget-object p1, p0, Lrd/f;->h:Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->l:Lsf/f;

    iget-object v1, p0, Lrd/f;->i:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->getLayoutInfo()Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getContainerPaddingBottom()I

    move-result v3

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->getLayoutInfo()Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getContainerHeight()I

    move-result v1

    add-int/2addr v1, v3

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    iput v2, p0, Lrd/f;->e:I

    invoke-virtual {p1, v1, p0}, Lh8/p2;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
