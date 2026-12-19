.class public final Lcom/honeyspace/ui/common/pagereorder/PageReorder$createPageAnimationMoveTo$lambda$28$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/pagereorder/PageReorder;->createPageAnimationMoveTo(Landroid/view/View;F)Landroid/animation/ObjectAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $original$inlined:F

.field final synthetic $this_createPageAnimationMoveTo$inlined:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;F)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$createPageAnimationMoveTo$lambda$28$$inlined$doOnEnd$1;->$this_createPageAnimationMoveTo$inlined:Landroid/view/View;

    iput p2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$createPageAnimationMoveTo$lambda$28$$inlined$doOnEnd$1;->$original$inlined:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$createPageAnimationMoveTo$lambda$28$$inlined$doOnEnd$1;->$this_createPageAnimationMoveTo$inlined:Landroid/view/View;

    iget p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$createPageAnimationMoveTo$lambda$28$$inlined$doOnEnd$1;->$original$inlined:F

    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
