.class public final Lcom/honeyspace/ui/common/iconview/IconView$bounceAnimationCallback$1$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/IconView;->bounceAnimationCallback(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $isEnd:Z

.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/IconView;


# direct methods
.method public constructor <init>(ZLcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$bounceAnimationCallback$1$2;->$isEnd:Z

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/IconView$bounceAnimationCallback$1$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$bounceAnimationCallback$1$2;->$isEnd:Z

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$bounceAnimationCallback$1$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/IconView$bounceAnimationCallback$1$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result v2

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p1

    invoke-static {v2}, Ltm/a;->m0(F)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getColorAlphaBound(Lcom/honeyspace/ui/common/iconview/IconView;II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$bounceAnimationCallback$1$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getShadowRadius()F

    move-result v1

    mul-float/2addr v1, p1

    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$bounceAnimationCallback$1$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getShadowDx()F

    move-result p1

    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/IconView$bounceAnimationCallback$1$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getShadowDy()F

    move-result v2

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$bounceAnimationCallback$1$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowColor()I

    move-result p0

    invoke-virtual {v0, v1, p1, v2, p0}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-void
.end method
