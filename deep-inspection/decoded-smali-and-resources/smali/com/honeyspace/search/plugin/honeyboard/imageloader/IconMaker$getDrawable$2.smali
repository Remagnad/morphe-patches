.class final Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->getDrawable(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Lkotlinx/coroutines/flow/Flow;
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
    c = "com.honeyspace.search.plugin.honeyboard.imageloader.IconMaker$getDrawable$2"
    f = "IconMaker.kt"
    i = {}
    l = {
        0x29
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $iconType:I

.field final synthetic $mimeType:Ljava/lang/String;

.field final synthetic $uri:Landroid/net/Uri;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "I",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->this$0:Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$uri:Landroid/net/Uri;

    iput p4, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$iconType:I

    iput-object p5, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$mimeType:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v7, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->this$0:Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;

    iget-object v2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$context:Landroid/content/Context;

    iget-object v3, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$uri:Landroid/net/Uri;

    iget v4, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$iconType:I

    iget-object v5, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$mimeType:Ljava/lang/String;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;-><init>(Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->L$0:Ljava/lang/Object;

    return-object v7
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->invoke(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/FlowCollector<",
            "-",
            "Landroid/graphics/drawable/Drawable;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lmm/e; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    :try_start_1
    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->this$0:Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;

    iget-object v3, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$context:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$uri:Landroid/net/Uri;

    iget v5, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$iconType:I

    iget-object v6, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->$mimeType:Ljava/lang/String;

    invoke-static {v1, v3, v4, v5, v6}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->access$getDrawableFromUri(Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput v2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$2;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lmm/e; {:try_start_1 .. :try_end_1} :catch_0

    if-ne p0, v0, :cond_2

    return-object v0

    :catch_0
    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
