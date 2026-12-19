.class public final Lhc/r0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

.field public final synthetic h:F

.field public final synthetic i:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;FLandroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lhc/r0;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iput p2, p0, Lhc/r0;->h:F

    iput-object p3, p0, Lhc/r0;->i:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 3

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lhc/r0;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->k:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    if-eqz p1, :cond_0

    iget v0, p0, Lhc/r0;->h:F

    float-to-int v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x1

    invoke-interface {p1, v2, v1}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->extendTaskbarHeight(ZI)V

    iget-object p0, p0, Lhc/r0;->i:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    return-void

    :cond_0
    const-string p0, "taskbarController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
