.class public final Lcom/android/systemui/util/DialogKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final registerAnimationOnBackInvoked(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 2

    .line 1
    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "targetView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/android/systemui/util/DialogKt;->registerAnimationOnBackInvoked$default(Landroid/app/Dialog;Landroid/view/View;Lcom/android/systemui/animation/back/BackAnimationSpec;ILjava/lang/Object;)V

    return-void
.end method

.method public static final registerAnimationOnBackInvoked(Landroid/app/Dialog;Landroid/view/View;Lcom/android/systemui/animation/back/BackAnimationSpec;)V
    .locals 11

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "targetView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backAnimationSpec"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Landroid/app/Dialog;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v2

    const-string v0, "onBackInvokedDispatcher"

    invoke-static {v2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    const-string v0, "targetView.resources.displayMetrics"

    invoke-static {v4, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    new-instance v5, Lcom/android/systemui/util/DialogKt$registerAnimationOnBackInvoked$1;

    invoke-direct {v5, p1}, Lcom/android/systemui/util/DialogKt$registerAnimationOnBackInvoked$1;-><init>(Landroid/view/View;)V

    const/4 v6, 0x0

    new-instance v7, Lcom/android/systemui/util/DialogKt$registerAnimationOnBackInvoked$2;

    invoke-direct {v7, p0}, Lcom/android/systemui/util/DialogKt$registerAnimationOnBackInvoked$2;-><init>(Landroid/app/Dialog;)V

    const/4 v8, 0x0

    const/16 v9, 0x28

    const/4 v10, 0x0

    move-object v3, p2

    invoke-static/range {v3 .. v10}, Lcom/android/systemui/animation/back/OnBackAnimationCallbackExtensionKt;->onBackAnimationCallbackFrom$default(Lcom/android/systemui/animation/back/BackAnimationSpec;Landroid/util/DisplayMetrics;Lum/c;Lum/c;Lum/a;Lum/a;ILjava/lang/Object;)Landroid/window/OnBackAnimationCallback;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x4

    move-object v1, p1

    .line 5
    invoke-static/range {v1 .. v6}, Lcom/android/systemui/animation/back/OnBackAnimationCallbackExtensionKt;->registerOnBackInvokedCallbackOnViewAttached$default(Landroid/view/View;Landroid/window/OnBackInvokedDispatcher;Landroid/window/OnBackAnimationCallback;IILjava/lang/Object;)V

    return-void
.end method

.method public static synthetic registerAnimationOnBackInvoked$default(Landroid/app/Dialog;Landroid/view/View;Lcom/android/systemui/animation/back/BackAnimationSpec;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    sget-object p2, Lcom/android/systemui/animation/back/BackAnimationSpec;->Companion:Lcom/android/systemui/animation/back/BackAnimationSpec$Companion;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    const-string p4, "targetView.resources.displayMetrics"

    invoke-static {p3, p4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, p3}, Lcom/android/systemui/animation/back/BackAnimationSpecForSysUiKt;->floatingSystemSurfacesForSysUi(Lcom/android/systemui/animation/back/BackAnimationSpec$Companion;Landroid/util/DisplayMetrics;)Lcom/android/systemui/animation/back/BackAnimationSpec;

    move-result-object p2

    :cond_0
    invoke-static {p0, p1, p2}, Lcom/android/systemui/util/DialogKt;->registerAnimationOnBackInvoked(Landroid/app/Dialog;Landroid/view/View;Lcom/android/systemui/animation/back/BackAnimationSpec;)V

    return-void
.end method
