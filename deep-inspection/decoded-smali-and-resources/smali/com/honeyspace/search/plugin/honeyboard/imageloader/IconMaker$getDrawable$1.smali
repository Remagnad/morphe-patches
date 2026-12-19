.class final Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->getDrawable(Landroid/content/Context;Landroid/graphics/Bitmap;)Lkotlinx/coroutines/flow/Flow;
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
    c = "com.honeyspace.search.plugin.honeyboard.imageloader.IconMaker$getDrawable$1"
    f = "IconMaker.kt"
    i = {}
    l = {
        0x1a
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $bitmap:Landroid/graphics/Bitmap;

.field final synthetic $context:Landroid/content/Context;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;Landroid/content/Context;Landroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;",
            "Landroid/content/Context;",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->$bitmap:Landroid/graphics/Bitmap;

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

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;

    iget-object v2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->$context:Landroid/content/Context;

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->$bitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1, v2, p0, p2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;Landroid/content/Context;Landroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->invoke(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    :try_start_1
    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;

    iget-object v3, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->$context:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->$bitmap:Landroid/graphics/Bitmap;

    invoke-static {v1, v3, v4}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;->access$getDrawableFromBitmap(Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker;Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput v2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/IconMaker$getDrawable$1;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-ne p0, v0, :cond_2

    return-object v0

    :catch_0
    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
