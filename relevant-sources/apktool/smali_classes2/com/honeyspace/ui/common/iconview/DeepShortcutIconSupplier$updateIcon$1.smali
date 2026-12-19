.class final Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->updateIcon(ZLcom/honeyspace/sdk/source/entity/IconItem;)Lkotlinx/coroutines/Job;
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
    c = "com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier$updateIcon$1"
    f = "DeepShortcutIconSupplier.kt"
    i = {
        0x1
    }
    l = {
        0x4f,
        0x50
    }
    m = "invokeSuspend"
    n = {
        "shortcutInfo"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $item:Lcom/honeyspace/sdk/source/entity/IconItem;

.field final synthetic $updateCache:Z

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;ZLcom/honeyspace/sdk/source/entity/IconItem;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;",
            "Z",
            "Lcom/honeyspace/sdk/source/entity/IconItem;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    iput-boolean p2, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->$updateCache:Z

    iput-object p3, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->$item:Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->$updateCache:Z

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->$item:Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;-><init>(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;ZLcom/honeyspace/sdk/source/entity/IconItem;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->L$0:Ljava/lang/Object;

    check-cast v0, Landroid/content/pm/ShortcutInfo;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1$shortcutInfo$1;

    iget-object v5, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-direct {v1, v5, v2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1$shortcutInfo$1;-><init>(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Lkotlin/coroutines/Continuation;)V

    iput v4, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->label:I

    invoke-static {p1, v1, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    check-cast p1, Landroid/content/pm/ShortcutInfo;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    new-instance v4, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1$baseIcon$1;

    iget-object v5, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-direct {v4, v5, p1, v2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1$baseIcon$1;-><init>(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Landroid/content/pm/ShortcutInfo;Lkotlin/coroutines/Continuation;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->L$0:Ljava/lang/Object;

    iput v3, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->label:I

    invoke-static {v1, v4, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    return-object v0

    :cond_4
    move-object v0, p1

    move-object p1, v1

    :goto_1
    check-cast p1, Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    iget-boolean v2, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->$updateCache:Z

    invoke-static {v1, v2, v0, p1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$createIcon(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;ZLandroid/content/pm/ShortcutInfo;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$setIcon$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->$item:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$updateIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getIcon$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    :cond_5
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
