.class public final Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$startTaskListScaleUpAnimation$1$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->startTaskListScaleUpAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$startTaskListScaleUpAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$startTaskListScaleUpAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->access$emitTaskListScaleApplied(Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;Z)V

    return-void
.end method
