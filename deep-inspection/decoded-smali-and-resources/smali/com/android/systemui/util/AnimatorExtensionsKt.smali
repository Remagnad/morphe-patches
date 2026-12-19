.class public final Lcom/android/systemui/util/AnimatorExtensionsKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final addListener(Landroidx/core/animation/Animator;Lum/c;Lum/c;Lum/c;Lum/c;)Landroidx/core/animation/Animator$AnimatorListener;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/core/animation/Animator;",
            "Lum/c;",
            "Lum/c;",
            "Lum/c;",
            "Lum/c;",
            ")",
            "Landroidx/core/animation/Animator$AnimatorListener;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onEnd"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onStart"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onCancel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onRepeat"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$listener$1;

    invoke-direct {v0, p4, p1, p3, p2}, Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$listener$1;-><init>(Lum/c;Lum/c;Lum/c;Lum/c;)V

    check-cast v0, Landroidx/core/animation/Animator$AnimatorListener;

    invoke-virtual {p0, v0}, Landroidx/core/animation/Animator;->addListener(Landroidx/core/animation/Animator$AnimatorListener;)V

    return-object v0
.end method

.method public static synthetic addListener$default(Landroidx/core/animation/Animator;Lum/c;Lum/c;Lum/c;Lum/c;ILjava/lang/Object;)Landroidx/core/animation/Animator$AnimatorListener;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    sget-object p1, Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$1;->INSTANCE:Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$1;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    sget-object p2, Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$2;->INSTANCE:Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$2;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    sget-object p3, Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$3;->INSTANCE:Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$3;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    sget-object p4, Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$4;->INSTANCE:Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$4;

    :cond_3
    const-string p5, "<this>"

    invoke-static {p0, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "onEnd"

    invoke-static {p1, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "onStart"

    invoke-static {p2, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "onCancel"

    invoke-static {p3, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "onRepeat"

    invoke-static {p4, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p5, Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$listener$1;

    invoke-direct {p5, p4, p1, p3, p2}, Lcom/android/systemui/util/AnimatorExtensionsKt$addListener$listener$1;-><init>(Lum/c;Lum/c;Lum/c;Lum/c;)V

    check-cast p5, Landroidx/core/animation/Animator$AnimatorListener;

    invoke-virtual {p0, p5}, Landroidx/core/animation/Animator;->addListener(Landroidx/core/animation/Animator$AnimatorListener;)V

    return-object p5
.end method

.method public static final doOnCancel(Landroidx/core/animation/Animator;Lum/c;)Landroidx/core/animation/Animator$AnimatorListener;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/core/animation/Animator;",
            "Lum/c;",
            ")",
            "Landroidx/core/animation/Animator$AnimatorListener;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "action"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/android/systemui/util/AnimatorExtensionsKt$doOnCancel$$inlined$addListener$default$1;

    invoke-direct {v0, p1}, Lcom/android/systemui/util/AnimatorExtensionsKt$doOnCancel$$inlined$addListener$default$1;-><init>(Lum/c;)V

    check-cast v0, Landroidx/core/animation/Animator$AnimatorListener;

    invoke-virtual {p0, v0}, Landroidx/core/animation/Animator;->addListener(Landroidx/core/animation/Animator$AnimatorListener;)V

    return-object v0
.end method

.method public static final doOnEnd(Landroidx/core/animation/Animator;Lum/c;)Landroidx/core/animation/Animator$AnimatorListener;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/core/animation/Animator;",
            "Lum/c;",
            ")",
            "Landroidx/core/animation/Animator$AnimatorListener;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "action"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/android/systemui/util/AnimatorExtensionsKt$doOnEnd$$inlined$addListener$default$1;

    invoke-direct {v0, p1}, Lcom/android/systemui/util/AnimatorExtensionsKt$doOnEnd$$inlined$addListener$default$1;-><init>(Lum/c;)V

    check-cast v0, Landroidx/core/animation/Animator$AnimatorListener;

    invoke-virtual {p0, v0}, Landroidx/core/animation/Animator;->addListener(Landroidx/core/animation/Animator$AnimatorListener;)V

    return-object v0
.end method

.method public static final doOnRepeat(Landroidx/core/animation/Animator;Lum/c;)Landroidx/core/animation/Animator$AnimatorListener;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/core/animation/Animator;",
            "Lum/c;",
            ")",
            "Landroidx/core/animation/Animator$AnimatorListener;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "action"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/android/systemui/util/AnimatorExtensionsKt$doOnRepeat$$inlined$addListener$default$1;

    invoke-direct {v0, p1}, Lcom/android/systemui/util/AnimatorExtensionsKt$doOnRepeat$$inlined$addListener$default$1;-><init>(Lum/c;)V

    check-cast v0, Landroidx/core/animation/Animator$AnimatorListener;

    invoke-virtual {p0, v0}, Landroidx/core/animation/Animator;->addListener(Landroidx/core/animation/Animator$AnimatorListener;)V

    return-object v0
.end method

.method public static final doOnStart(Landroidx/core/animation/Animator;Lum/c;)Landroidx/core/animation/Animator$AnimatorListener;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/core/animation/Animator;",
            "Lum/c;",
            ")",
            "Landroidx/core/animation/Animator$AnimatorListener;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "action"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/android/systemui/util/AnimatorExtensionsKt$doOnStart$$inlined$addListener$default$1;

    invoke-direct {v0, p1}, Lcom/android/systemui/util/AnimatorExtensionsKt$doOnStart$$inlined$addListener$default$1;-><init>(Lum/c;)V

    check-cast v0, Landroidx/core/animation/Animator$AnimatorListener;

    invoke-virtual {p0, v0}, Landroidx/core/animation/Animator;->addListener(Landroidx/core/animation/Animator$AnimatorListener;)V

    return-object v0
.end method
