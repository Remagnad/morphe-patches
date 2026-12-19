.class final Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->addView(Landroid/view/View;)V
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
    c = "com.honeyspace.ui.common.widget.HoneyAppWidgetHostView$addView$2"
    f = "HoneyAppWidgetHostView.kt"
    i = {}
    l = {
        0x13b
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $child:Landroid/view/View;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->$child:Landroid/view/View;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->$child:Landroid/view/View;

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;-><init>(Landroid/view/View;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->$child:Landroid/view/View;

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    iput v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->label:I

    const-wide/16 v1, 0xbb8

    invoke-static {v1, v2, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->$child:Landroid/view/View;

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-static {p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->access$getCachedImageView$p(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$addView$2;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->access$setCachedImageView$p(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;Landroid/widget/ImageView;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
