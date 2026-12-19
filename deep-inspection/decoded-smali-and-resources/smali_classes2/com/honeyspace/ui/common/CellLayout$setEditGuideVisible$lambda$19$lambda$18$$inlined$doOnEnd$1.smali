.class public final Lcom/honeyspace/ui/common/CellLayout$setEditGuideVisible$lambda$19$lambda$18$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible(IZ)Lmm/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $drawable$inlined:Landroid/graphics/drawable/Drawable;

.field final synthetic $endAlpha$inlined:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/CellLayout;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;ILcom/honeyspace/ui/common/CellLayout;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/CellLayout$setEditGuideVisible$lambda$19$lambda$18$$inlined$doOnEnd$1;->$drawable$inlined:Landroid/graphics/drawable/Drawable;

    iput p2, p0, Lcom/honeyspace/ui/common/CellLayout$setEditGuideVisible$lambda$19$lambda$18$$inlined$doOnEnd$1;->$endAlpha$inlined:I

    iput-object p3, p0, Lcom/honeyspace/ui/common/CellLayout$setEditGuideVisible$lambda$19$lambda$18$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/CellLayout;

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

    iget-object p1, p0, Lcom/honeyspace/ui/common/CellLayout$setEditGuideVisible$lambda$19$lambda$18$$inlined$doOnEnd$1;->$drawable$inlined:Landroid/graphics/drawable/Drawable;

    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout$setEditGuideVisible$lambda$19$lambda$18$$inlined$doOnEnd$1;->$endAlpha$inlined:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout$setEditGuideVisible$lambda$19$lambda$18$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/CellLayout;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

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
