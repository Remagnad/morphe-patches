.class public final Lcom/honeyspace/ui/common/iconview/FolderIconView$getIconDropAnim$1$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/FolderIconView;->getIconDropAnim(Ljava/util/List;)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/FolderIconView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/FolderIconView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/FolderIconView$getIconDropAnim$1$2;->this$0:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconView$getIconDropAnim$1$2;->this$0:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
