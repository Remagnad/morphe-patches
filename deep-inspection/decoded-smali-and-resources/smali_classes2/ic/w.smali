.class public final Lic/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:I

.field public h:F

.field public i:F

.field public j:Lkotlinx/coroutines/Job;

.field public k:Landroid/view/View;

.field public l:I

.field public m:Z


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lic/w;->e:I

    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lic/w;->h:F

    iput p1, p0, Lic/w;->i:F

    const/4 p1, 0x1

    iput p1, p0, Lic/w;->l:I

    return-void
.end method


# virtual methods
.method public final a(FF)Z
    .locals 2

    iget v0, p0, Lic/w;->h:F

    sub-float/2addr v0, p1

    float-to-double v0, v0

    iget p1, p0, Lic/w;->i:F

    sub-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    double-to-int p1, p1

    const-string p2, "checkThreshold - distance: "

    const-string v0, " threadshold: "

    invoke-static {p2, p1, v0}, Landroidx/appcompat/widget/b3;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lic/w;->e:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget p0, p0, Lic/w;->l:I

    const/4 p2, 0x2

    if-ne p0, p2, :cond_0

    if-le p1, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final b()V
    .locals 3

    iget-object v0, p0, Lic/w;->j:Lkotlinx/coroutines/Job;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v2, p0, Lic/w;->j:Lkotlinx/coroutines/Job;

    iput-object v2, p0, Lic/w;->k:Landroid/view/View;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lic/w;->m:Z

    iput v1, p0, Lic/w;->l:I

    return-void
.end method

.method public final c(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "event"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lic/w;->k:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lic/w;->h:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lic/w;->i:F

    const/4 p1, 0x2

    iput p1, p0, Lic/w;->l:I

    return-void
.end method

.method public final d(Lp8/t;)V
    .locals 8

    iget-object v0, p0, Lic/w;->k:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lic/v;

    invoke-direct {v5, p1, v1}, Lic/v;-><init>(Lum/a;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    :cond_0
    iput-object v1, p0, Lic/w;->j:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "DragActionControl"

    return-object p0
.end method
