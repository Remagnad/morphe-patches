.class public final Lcom/honeyspace/ui/common/iconview/IconView$getIconDropAnim$1$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/IconView;->getIconDropAnim(Ljava/util/List;)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/IconView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$getIconDropAnim$1$3;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 0

    const-string p2, "animation"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$getIconDropAnim$1$3;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView;->getFolderBackground()Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->setScale(F)V

    return-void
.end method
