.class public final synthetic Lxd/z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:I

.field public final synthetic i:Landroid/view/View;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILandroid/view/View;Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, Lxd/z0;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lxd/z0;->i:Landroid/view/View;

    iput p1, p0, Lxd/z0;->h:I

    iput-object p3, p0, Lxd/z0;->j:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;ILcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, Lxd/z0;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxd/z0;->j:Ljava/lang/Object;

    iput p2, p0, Lxd/z0;->h:I

    iput-object p3, p0, Lxd/z0;->i:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    iget v0, p0, Lxd/z0;->e:I

    iget-object v1, p0, Lxd/z0;->i:Landroid/view/View;

    iget v2, p0, Lxd/z0;->h:I

    iget-object p0, p0, Lxd/z0;->j:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroid/animation/ValueAnimator;

    int-to-float p1, v2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p0

    sub-float/2addr v0, p0

    mul-float/2addr v0, p1

    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationY(F)V

    return-void

    :goto_0
    check-cast p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    invoke-static {p0, v2, v1, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->b(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;ILandroid/view/View;Landroid/animation/ValueAnimator;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
