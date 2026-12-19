.class public final synthetic Lcom/honeyspace/common/ui/window/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p5, p0, Lcom/honeyspace/common/ui/window/a;->e:I

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/a;->h:Ljava/lang/Object;

    iput-object p2, p0, Lcom/honeyspace/common/ui/window/a;->i:Ljava/lang/Object;

    iput-object p3, p0, Lcom/honeyspace/common/ui/window/a;->j:Ljava/lang/Object;

    iput-object p4, p0, Lcom/honeyspace/common/ui/window/a;->k:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 7

    iget v0, p0, Lcom/honeyspace/common/ui/window/a;->e:I

    const-string v1, "$changedState"

    const-string v2, "it"

    const-string v3, "this$0"

    iget-object v4, p0, Lcom/honeyspace/common/ui/window/a;->k:Ljava/lang/Object;

    iget-object v5, p0, Lcom/honeyspace/common/ui/window/a;->j:Ljava/lang/Object;

    iget-object v6, p0, Lcom/honeyspace/common/ui/window/a;->i:Ljava/lang/Object;

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/a;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lxb/m0;

    check-cast v6, Landroid/animation/ValueAnimator;

    check-cast v5, Lkotlin/jvm/internal/z;

    check-cast v4, Lum/f;

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, v5, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {p0, p1, v0, v4}, Lxb/m0;->r(FLcom/honeyspace/sdk/HoneyState;Lum/f;)V

    return-void

    :pswitch_1
    check-cast p0, Lra/g0;

    check-cast v6, Lkotlin/jvm/internal/z;

    check-cast v5, Landroid/animation/ValueAnimator;

    check-cast v4, Lum/f;

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v6, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {v5}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    invoke-virtual {p0, v0, p1, v4}, Lra/g0;->r(FLcom/honeyspace/sdk/HoneyState;Lum/f;)V

    return-void

    :pswitch_2
    check-cast p0, Landroid/view/WindowManager$LayoutParams;

    check-cast v6, Landroid/graphics/Point;

    check-cast v5, Landroid/graphics/Point;

    check-cast v4, Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-static {p0, v6, v5, v4, p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->a(Landroid/view/WindowManager$LayoutParams;Landroid/graphics/Point;Landroid/graphics/Point;Lcom/honeyspace/common/ui/window/PanelWindow;Landroid/animation/ValueAnimator;)V

    return-void

    :goto_0
    check-cast p0, Lyi/i;

    check-cast v6, Lcom/honeyspace/sdk/HoneyState;

    check-cast v5, Lcom/honeyspace/ui/common/model/FolderType;

    check-cast v4, Landroid/animation/ValueAnimator;

    sget-object v0, Lyi/i;->D:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$state"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Lcom/honeyspace/ui/common/model/FolderType$PopupType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    invoke-static {v5, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lyi/i;->E:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-static {v6, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    int-to-float p1, p1

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float/2addr p1, v0

    goto :goto_1

    :cond_0
    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    :goto_1
    invoke-virtual {p0, v6, p1}, Leb/o0;->changeState(Lcom/honeyspace/sdk/HoneyState;F)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
