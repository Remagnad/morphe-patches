.class public final Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createIconClosingWindowAnimators(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZ)Lcom/honeyspace/transition/anim/RectFSpringAnim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $_spring:Lcom/honeyspace/transition/anim/RectFSpringAnim;

.field final synthetic $fiv:Lcom/honeyspace/transition/floating/FloatingIconView;

.field final synthetic $homeToWindowMatrix:Landroid/graphics/Matrix;

.field final synthetic $targetRect:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/Matrix;Landroid/graphics/RectF;Lcom/honeyspace/transition/anim/RectFSpringAnim;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->$fiv:Lcom/honeyspace/transition/floating/FloatingIconView;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->$homeToWindowMatrix:Landroid/graphics/Matrix;

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->$targetRect:Landroid/graphics/RectF;

    iput-object p5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->$_spring:Lcom/honeyspace/transition/anim/RectFSpringAnim;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 10

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getTargetView$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->$fiv:Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance p1, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1$onAnimationStart$1;

    iget-object v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->$fiv:Lcom/honeyspace/transition/floating/FloatingIconView;

    iget-object v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->$homeToWindowMatrix:Landroid/graphics/Matrix;

    iget-object v6, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->$targetRect:Landroid/graphics/RectF;

    iget-object v7, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    iget-object v8, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1;->$_spring:Lcom/honeyspace/transition/anim/RectFSpringAnim;

    const/4 v9, 0x0

    move-object v3, p1

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1$onAnimationStart$1;-><init>(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/Matrix;Landroid/graphics/RectF;Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Lcom/honeyspace/transition/anim/RectFSpringAnim;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
