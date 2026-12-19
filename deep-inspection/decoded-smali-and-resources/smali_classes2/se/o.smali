.class public final synthetic Lse/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/Observer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lse/p;


# direct methods
.method public synthetic constructor <init>(Lse/p;I)V
    .locals 0

    iput p2, p0, Lse/o;->a:I

    iput-object p1, p0, Lse/o;->b:Lse/p;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChanged(Ljava/lang/Object;)V
    .locals 5

    iget v0, p0, Lse/o;->a:I

    const/high16 v1, 0x3f800000    # 1.0f

    iget-object p0, p0, Lse/o;->b:Lse/p;

    const-string v2, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    check-cast p1, Ljava/lang/Float;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lse/r;->t()F

    move-result v1

    :cond_0
    iget-object v0, p0, Lse/j;->B:Landroid/widget/TextView;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v1}, Lse/p;->L(F)F

    move-result v1

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :goto_0
    iget-object p0, p0, Lse/j;->B:Landroid/widget/TextView;

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    const-string v0, "alphaOnTask"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->setScale(Landroid/view/View;F)V

    :goto_1
    return-void

    :goto_2
    check-cast p1, Ljava/lang/Float;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lse/r;->t()F

    move-result v0

    goto :goto_3

    :cond_3
    move v0, v1

    :goto_3
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    sget-object v2, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;

    move-result-object v2

    sget-object v3, Lse/p;->N:Landroid/view/animation/PathInterpolator;

    cmpl-float v4, v0, v1

    if-lez v4, :cond_4

    sub-float/2addr v0, v1

    invoke-interface {v2, v0}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result v0

    add-float/2addr v0, v1

    goto :goto_4

    :cond_4
    invoke-virtual {v3, v0}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result v0

    :goto_4
    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lk9/c;->n(FFF)F

    move-result v0

    mul-float/2addr v0, p1

    iget-object p0, p0, Lse/j;->y:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;->setAlpha(F)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
