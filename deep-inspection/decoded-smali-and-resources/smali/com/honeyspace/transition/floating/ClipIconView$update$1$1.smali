.class public final Lcom/honeyspace/transition/floating/ClipIconView$update$1$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/floating/ClipIconView;->update$transition_release(Landroid/graphics/RectF;FFFZFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/transition/floating/ClipIconView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/floating/ClipIconView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView$update$1$1;->this$0:Lcom/honeyspace/transition/floating/ClipIconView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/floating/ClipIconView$update$1$1;->this$0:Lcom/honeyspace/transition/floating/ClipIconView;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/honeyspace/transition/floating/ClipIconView;->access$setRevealAnimator$p(Lcom/honeyspace/transition/floating/ClipIconView;Landroid/animation/ValueAnimator;)V

    return-void
.end method
