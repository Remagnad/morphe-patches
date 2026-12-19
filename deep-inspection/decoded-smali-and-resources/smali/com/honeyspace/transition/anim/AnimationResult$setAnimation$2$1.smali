.class public final Lcom/honeyspace/transition/anim/AnimationResult$setAnimation$2$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/anim/AnimationResult;->setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/transition/anim/AnimationResult;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/anim/AnimationResult;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/AnimationResult$setAnimation$2$1;->this$0:Lcom/honeyspace/transition/anim/AnimationResult;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/anim/AnimationResult$setAnimation$2$1;->this$0:Lcom/honeyspace/transition/anim/AnimationResult;

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/AnimationResult;->finish()V

    return-void
.end method
