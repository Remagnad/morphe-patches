.class public final Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer$onMotionEvent$1$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;->onMotionEvent(Landroid/view/MotionEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer$onMotionEvent$1$2;->this$0:Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer$onMotionEvent$1$2;->this$0:Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;->access$getSystemUiProxy$p(Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;)Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->onAssistantProgress(F)V

    return-void
.end method
