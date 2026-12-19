.class public final Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/ViewExtensionKt;->setLongPressTouchListener(Landroid/view/View;Lum/a;Lum/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $clickHandler:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field final synthetic $longClickHandler:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field final synthetic $this_setLongPressTouchListener:Landroid/view/View;

.field private job:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Landroid/view/View;Lum/a;Lum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lum/a;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->$this_setLongPressTouchListener:Landroid/view/View;

    iput-object p2, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->$clickHandler:Lum/a;

    iput-object p3, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->$longClickHandler:Lum/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final cancelLongClickJob()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->job:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->job:Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final getJob()Lkotlinx/coroutines/Job;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->job:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_5

    iget-object v1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->job:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->cancelLongClickJob()V

    :cond_2
    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    :goto_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getButtonState()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_4

    return v3

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->$this_setLongPressTouchListener:Landroid/view/View;

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2$onTouch$1;

    iget-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->$longClickHandler:Lum/a;

    iget-object p2, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->$this_setLongPressTouchListener:Landroid/view/View;

    invoke-direct {v6, p1, p2, v0}, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2$onTouch$1;-><init>(Lum/a;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->job:Lkotlinx/coroutines/Job;

    return v2

    :cond_5
    :goto_2
    if-nez v1, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-ne p2, v2, :cond_9

    invoke-direct {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->cancelLongClickJob()V

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_7
    iget-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->$this_setLongPressTouchListener:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isPressed()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->$clickHandler:Lum/a;

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_8
    iget-object p0, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->$this_setLongPressTouchListener:Landroid/view/View;

    invoke-virtual {p0, v3}, Landroid/view/View;->setPressed(Z)V

    goto :goto_4

    :cond_9
    :goto_3
    if-nez v1, :cond_a

    goto :goto_4

    :cond_a
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_b

    iget-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->$this_setLongPressTouchListener:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->setPressed(Z)V

    invoke-direct {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->cancelLongClickJob()V

    :cond_b
    :goto_4
    return v3
.end method

.method public final setJob(Lkotlinx/coroutines/Job;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$setLongPressTouchListener$2;->job:Lkotlinx/coroutines/Job;

    return-void
.end method
