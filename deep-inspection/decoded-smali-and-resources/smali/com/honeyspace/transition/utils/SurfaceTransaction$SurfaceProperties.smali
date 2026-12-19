.class public Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/utils/SurfaceTransaction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SurfaceProperties"
.end annotation


# instance fields
.field private final surface:Landroid/view/SurfaceControl;

.field final synthetic this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/view/SurfaceControl;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/SurfaceControl;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->surface:Landroid/view/SurfaceControl;

    return-void
.end method


# virtual methods
.method public setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->surface:Landroid/view/SurfaceControl;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setAlpha(Landroid/view/SurfaceControl;F)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    return-object p0
.end method

.method public setCornerRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->surface:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setCornerRadius(Landroid/view/SurfaceControl;F)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    return-object p0
.end method

.method public setHide()Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->surface:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->hide(Landroid/view/SurfaceControl;)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    return-object p0
.end method

.method public setLayer(I)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->surface:Landroid/view/SurfaceControl;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setLayer(Landroid/view/SurfaceControl;I)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    return-object p0
.end method

.method public setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->surface:Landroid/view/SurfaceControl;

    iget-object v2, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-static {v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->access$getTmpValues$p(Lcom/honeyspace/transition/utils/SurfaceTransaction;)[F

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setMatrix(Landroid/view/SurfaceControl;Landroid/graphics/Matrix;[F)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    return-object p0
.end method

.method public setShadowRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->surface:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setShadowRadius(Landroid/view/SurfaceControl;F)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    return-object p0
.end method

.method public setShow()Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->surface:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->show(Landroid/view/SurfaceControl;)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    return-object p0
.end method

.method public setVisibility(Z)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->surface:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setVisibility(Landroid/view/SurfaceControl;Z)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    return-object p0
.end method

.method public setWindowCrop(Landroid/graphics/Rect;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->surface:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setWindowCrop(Landroid/view/SurfaceControl;Landroid/graphics/Rect;)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    return-object p0
.end method
