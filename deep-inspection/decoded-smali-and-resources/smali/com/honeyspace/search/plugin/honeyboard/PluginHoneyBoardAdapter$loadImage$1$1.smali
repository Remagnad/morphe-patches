.class final Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->loadImage(Landroid/widget/ImageView;Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;Z)V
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
    c = "com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardAdapter$loadImage$1$1"
    f = "PluginHoneyBoardAdapter.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $icon:Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;

.field final synthetic $view:Landroid/widget/ImageView;

.field label:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;Landroid/widget/ImageView;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;",
            "Landroid/widget/ImageView;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;->$icon:Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;->$view:Landroid/widget/ImageView;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public static synthetic a(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;->invokeSuspend$lambda$1$lambda$0(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$1$lambda$0(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance p1, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;->$icon:Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;->$view:Landroid/widget/ImageView;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;Landroid/widget/ImageView;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;->$icon:Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;->$view:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "view.context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;->getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/c;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/c;-><init>(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
