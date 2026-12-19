.class public final synthetic Lr8/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:Landroid/animation/ValueAnimator;

.field public final synthetic h:Lr8/n;

.field public final synthetic i:Lcom/honeyspace/sdk/HoneyState;

.field public final synthetic j:Z

.field public final synthetic k:Z

.field public final synthetic l:Lcom/honeyspace/sdk/HoneyScreen;


# direct methods
.method public synthetic constructor <init>(Landroid/animation/ValueAnimator;Lr8/n;Lcom/honeyspace/sdk/HoneyState;ZZLcom/honeyspace/sdk/HoneyScreen;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr8/b;->e:Landroid/animation/ValueAnimator;

    iput-object p2, p0, Lr8/b;->h:Lr8/n;

    iput-object p3, p0, Lr8/b;->i:Lcom/honeyspace/sdk/HoneyState;

    iput-boolean p4, p0, Lr8/b;->j:Z

    iput-boolean p5, p0, Lr8/b;->k:Z

    iput-object p6, p0, Lr8/b;->l:Lcom/honeyspace/sdk/HoneyScreen;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 13

    iget-boolean v4, p0, Lr8/b;->j:Z

    iget-boolean v3, p0, Lr8/b;->k:Z

    iget-object p1, p0, Lr8/b;->h:Lr8/n;

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lr8/b;->i:Lcom/honeyspace/sdk/HoneyState;

    const-string v0, "$honeyState"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lr8/b;->l:Lcom/honeyspace/sdk/HoneyScreen;

    const-string v2, "$screen"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lr8/b;->e:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p0

    const-string v2, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget-object p0, p1, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    const-string v5, "screenStack.peek()"

    invoke-static {p0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, p0

    check-cast v5, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v4, :cond_0

    move v7, v2

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {p0, v2}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p0

    move v7, p0

    :goto_0
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x18

    const/4 v12, 0x0

    move-object v6, v1

    move v8, v3

    invoke-static/range {v5 .. v12}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->play$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;FZZLum/g;ILjava/lang/Object;)V

    new-instance v5, Lr8/g;

    const/4 p0, 0x1

    invoke-direct {v5, p1, v0, p0}, Lr8/g;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;I)V

    invoke-interface/range {v0 .. v5}, Lcom/honeyspace/sdk/HoneyScreen;->play(Lcom/honeyspace/sdk/HoneyState;FZZLum/g;)V

    return-void
.end method
