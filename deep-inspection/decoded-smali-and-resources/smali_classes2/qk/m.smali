.class public final Lqk/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# instance fields
.field public final synthetic a:Lqk/b;

.field public final synthetic b:Ljava/util/List;

.field public final synthetic c:Lqk/n;


# direct methods
.method public constructor <init>(Lqk/b;Lqk/n;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lqk/m;->a:Lqk/b;

    iput-object p3, p0, Lqk/m;->b:Ljava/util/List;

    iput-object p2, p0, Lqk/m;->c:Lqk/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 4

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lqk/m;->a:Lqk/b;

    iget-object v0, p0, Lqk/m;->b:Ljava/util/List;

    invoke-virtual {p1, v0}, Lqk/b;->j(Ljava/util/List;)V

    iget-object p0, p0, Lqk/m;->c:Lqk/n;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f010009

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e2e147b    # 0.17f

    const v2, 0x3ecccccd    # 0.4f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {p1, v0}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_0
    return-void
.end method

.method public final onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    const-string p0, "animation"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    const-string p0, "animation"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
