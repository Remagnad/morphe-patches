.class public final Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$$inlined$doOnNextLayout$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/ViewExtensionKt;->invokeLayoutFinished(Landroid/view/View;Lkotlinx/coroutines/Job;Lum/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $handler$inlined:Lum/a;

.field final synthetic $job$inlined:Lkotlinx/coroutines/Job;

.field final synthetic $this_invokeLayoutFinished$inlined:Landroid/view/View;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/Job;Landroid/view/View;Lum/a;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$$inlined$doOnNextLayout$1;->$job$inlined:Lkotlinx/coroutines/Job;

    iput-object p2, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$$inlined$doOnNextLayout$1;->$this_invokeLayoutFinished$inlined:Landroid/view/View;

    iput-object p3, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$$inlined$doOnNextLayout$1;->$handler$inlined:Lum/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    const-string p2, "view"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-static {}, Lcom/honeyspace/common/utils/ViewExtensionKt;->access$getTAG$p()Ljava/lang/String;

    move-result-object p1

    const-string p2, "invokeLayoutFinished"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$$inlined$doOnNextLayout$1;->$job$inlined:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$$inlined$doOnNextLayout$1;->$job$inlined:Lkotlinx/coroutines/Job;

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    const/4 p3, 0x1

    invoke-static {p1, p2, p3, p2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$$inlined$doOnNextLayout$1;->$this_invokeLayoutFinished$inlined:Landroid/view/View;

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p3

    const/4 p4, 0x0

    const/4 p5, 0x0

    new-instance p6, Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$1$newJob$1;

    iget-object p1, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$$inlined$doOnNextLayout$1;->$handler$inlined:Lum/a;

    invoke-direct {p6, p1, p2}, Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$1$newJob$1;-><init>(Lum/a;Lkotlin/coroutines/Continuation;)V

    const/4 p7, 0x3

    const/4 p8, 0x0

    invoke-static/range {p3 .. p8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iget-object p2, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$$inlined$doOnNextLayout$1;->$this_invokeLayoutFinished$inlined:Landroid/view/View;

    iget-object p0, p0, Lcom/honeyspace/common/utils/ViewExtensionKt$invokeLayoutFinished$$inlined$doOnNextLayout$1;->$handler$inlined:Lum/a;

    invoke-static {p2, p1, p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->invokeLayoutFinished(Landroid/view/View;Lkotlinx/coroutines/Job;Lum/a;)V

    :cond_2
    return-void
.end method
