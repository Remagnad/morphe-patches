.class public Lcom/android/systemui/shared/launcher/GhostViewCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addGhost(Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    invoke-static {p0, p1}, Landroid/view/GhostView;->addGhost(Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/GhostView;

    move-result-object p0

    return-object p0
.end method

.method public static removeGhost(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Landroid/view/GhostView;->removeGhost(Landroid/view/View;)V

    return-void
.end method

.method public static setMatrix(Landroid/view/View;Landroid/graphics/Matrix;)V
    .locals 0

    check-cast p0, Landroid/view/GhostView;

    invoke-virtual {p0, p1}, Landroid/view/GhostView;->setMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method
