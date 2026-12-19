.class public final Lcom/honeyspace/gesture/recentsanimation/LeashControllerKtKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final getValidSurfaceControl(Landroid/view/View;)Landroid/view/View;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    move-object p0, v0

    goto :goto_1

    :cond_1
    new-instance v1, Lcom/android/systemui/shared/launcher/ViewRootImplCompat;

    invoke-direct {v1, p0}, Lcom/android/systemui/shared/launcher/ViewRootImplCompat;-><init>(Landroid/view/View;)V

    invoke-virtual {v1}, Lcom/android/systemui/shared/launcher/ViewRootImplCompat;->getRenderSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    new-instance v1, Lcom/android/systemui/shared/launcher/ViewRootImplCompat;

    invoke-direct {v1, p0}, Lcom/android/systemui/shared/launcher/ViewRootImplCompat;-><init>(Landroid/view/View;)V

    invoke-virtual {v1}, Lcom/android/systemui/shared/launcher/ViewRootImplCompat;->getRenderSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_1
    return-object p0
.end method

.method public static final springAnimation(Ljava/lang/String;Ljava/lang/Object;Lum/c;Lum/e;Lum/c;)Landroidx/dynamicanimation/animation/q;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "TT;",
            "Lum/c;",
            "Lum/e;",
            "Lum/c;",
            ")",
            "Landroidx/dynamicanimation/animation/q;"
        }
    .end annotation

    const-string p1, "name"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "getter"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "setter"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "onUpdate"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method
