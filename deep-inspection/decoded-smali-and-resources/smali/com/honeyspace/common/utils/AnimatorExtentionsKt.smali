.class public final Lcom/honeyspace/common/utils/AnimatorExtentionsKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final addTraceTag(Landroid/animation/Animator;Ljava/lang/String;)Landroid/animation/Animator$AnimatorListener;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/common/utils/AnimatorExtentionsKt$addTraceTag$$inlined$addListener$default$1;

    invoke-direct {v0, p1, p1}, Lcom/honeyspace/common/utils/AnimatorExtentionsKt$addTraceTag$$inlined$addListener$default$1;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v0
.end method
