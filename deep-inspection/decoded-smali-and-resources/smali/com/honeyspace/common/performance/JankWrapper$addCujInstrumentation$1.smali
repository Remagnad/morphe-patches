.class public final Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/performance/JankWrapper;->addCujInstrumentation(Landroid/animation/Animator;Lcom/honeyspace/common/performance/JankWrapper$CUJ;Landroid/view/View;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $cuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field final synthetic $tag:Ljava/lang/String;

.field final synthetic $view:Landroid/view/View;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/view/View;Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;->$tag:Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;->$view:Landroid/view/View;

    iput-object p3, p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;->$cuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    sget-object p1, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    iget-object p0, p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;->$cuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p1, p0}, Lcom/honeyspace/common/performance/JankWrapper;->cancel(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    sget-object p1, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    iget-object p0, p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;->$cuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p1, p0}, Lcom/honeyspace/common/performance/JankWrapper;->end(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 4

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;->$tag:Ljava/lang/String;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    iget-object v1, p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;->$view:Landroid/view/View;

    iget-object v2, p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;->$cuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/common/performance/JankWrapper;->begin(Landroid/view/View;Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    iget-object v1, p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;->$view:Landroid/view/View;

    iget-object v2, p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;->$cuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    iget-object v3, p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;->$tag:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/honeyspace/common/performance/JankWrapper;->begin(Landroid/view/View;Lcom/honeyspace/common/performance/JankWrapper$CUJ;Ljava/lang/String;)V

    :goto_1
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    return-void
.end method
