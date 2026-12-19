.class public final Lgf/k;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

.field public final synthetic i:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;Landroid/view/View;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lgf/k;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    iput-object p2, p0, Lgf/k;->i:Landroid/view/View;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lgf/k;

    iget-object v1, p0, Lgf/k;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    iget-object p0, p0, Lgf/k;->i:Landroid/view/View;

    invoke-direct {v0, v1, p0, p2}, Lgf/k;-><init>(Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lgf/k;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/util/Size;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lgf/k;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lgf/k;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lgf/k;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lgf/k;->e:Ljava/lang/Object;

    check-cast p1, Landroid/util/Size;

    iget-object v0, p0, Lgf/k;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->getSpanX()I

    move-result v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->getSpanY()I

    move-result v2

    const-string v3, "setPreviewLayoutParam - spanX: "

    const-string v4, ", spanY: "

    const-string v5, ", "

    invoke-static {v3, v1, v4, v2, v5}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v1

    iput v1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->n:I

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result p1

    iget v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->n:I

    const/16 v2, 0x11

    invoke-direct {v1, p1, v0, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget-object p0, p0, Lgf/k;->i:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
