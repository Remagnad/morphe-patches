.class public final Ly9/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final b:Ly9/b;

.field public final c:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public final d:Ljava/lang/String;

.field public final e:I

.field public final f:F

.field public g:F

.field public h:F

.field public i:F

.field public j:Z

.field public k:Z

.field public final l:Lmm/j;

.field public final m:Lmm/j;

.field public n:Ltl/d;

.field public o:Ls9/o0;

.field public p:Lr9/h;

.field public q:Laa/i;

.field public r:Z

.field public s:F

.field public t:F

.field public final u:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Ly9/b;Lcom/honeyspace/common/di/HoneySpaceInfo;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quickOptionUtil"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sipController"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceInfo"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ly9/a;->a:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object p3, p0, Ly9/a;->b:Ly9/b;

    iput-object p4, p0, Ly9/a;->c:Lcom/honeyspace/common/di/HoneySpaceInfo;

    const-string p2, "GestureController"

    iput-object p2, p0, Ly9/a;->d:Ljava/lang/String;

    const/4 p3, 0x1

    iput p3, p0, Ly9/a;->e:I

    const/high16 p4, -0x40800000    # -1.0f

    iput p4, p0, Ly9/a;->f:F

    iput p4, p0, Ly9/a;->g:F

    iput p4, p0, Ly9/a;->h:F

    iput p4, p0, Ly9/a;->i:F

    iput-boolean p3, p0, Ly9/a;->j:Z

    iput-boolean p3, p0, Ly9/a;->k:Z

    const/4 p3, 0x2

    invoke-static {p1, p3}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p3

    iput-object p3, p0, Ly9/a;->l:Lmm/j;

    const/4 p3, 0x3

    invoke-static {p1, p3}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p3

    iput-object p3, p0, Ly9/a;->m:Lmm/j;

    iput p4, p0, Ly9/a;->s:F

    iput p4, p0, Ly9/a;->t:F

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    const/high16 p3, 0x40000000    # 2.0f

    mul-float/2addr p1, p3

    iput p1, p0, Ly9/a;->u:F

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "SCROLL_THRESHOLD: "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/MotionEvent;)Z
    .locals 10

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    iget-object v1, p0, Ly9/a;->d:Ljava/lang/String;

    const/4 v2, 0x0

    iget v3, p0, Ly9/a;->f:F

    const/4 v4, 0x1

    const/4 v5, 0x0

    iget-object v6, p0, Ly9/a;->a:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    const/4 v7, 0x2

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ly9/a;->s:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ly9/a;->t:F

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v6, p1, v5, v7, v2}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->handleTouchEvent$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Landroid/view/MotionEvent;ZILjava/lang/Object;)Z

    move-result v0

    goto/16 :goto_5

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v7, :cond_6

    iget v0, p0, Ly9/a;->s:F

    cmpg-float v0, v0, v3

    if-nez v0, :cond_1

    move v0, v4

    goto :goto_0

    :cond_1
    move v0, v5

    :goto_0
    if-nez v0, :cond_3

    iget v0, p0, Ly9/a;->t:F

    cmpg-float v0, v0, v3

    if-nez v0, :cond_2

    move v0, v4

    goto :goto_1

    :cond_2
    move v0, v5

    :goto_1
    if-nez v0, :cond_3

    move v0, v4

    goto :goto_2

    :cond_3
    move v0, v5

    :goto_2
    if-eqz v0, :cond_6

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v0

    if-eqz v0, :cond_6

    iget v0, p0, Ly9/a;->s:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    sub-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v7, p0, Ly9/a;->u:F

    cmpl-float v0, v0, v7

    if-gtz v0, :cond_5

    iget v0, p0, Ly9/a;->t:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    sub-float/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v7

    if-lez v0, :cond_4

    goto :goto_3

    :cond_4
    move v0, v5

    goto :goto_4

    :cond_5
    :goto_3
    move v0, v4

    :goto_4
    if-eqz v0, :cond_6

    const-string v0, "handleTouchForQuickOption: close by scroll"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v6}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->close()V

    iput v3, p0, Ly9/a;->s:F

    iput v3, p0, Ly9/a;->t:F

    :cond_6
    move v0, v5

    :goto_5
    if-nez v0, :cond_8

    iget-boolean v0, p0, Ly9/a;->r:Z

    if-eqz v0, :cond_7

    goto :goto_6

    :cond_7
    move v0, v5

    goto :goto_7

    :cond_8
    :goto_6
    move v0, v4

    :goto_7
    iput-boolean v0, p0, Ly9/a;->r:Z

    if-nez v0, :cond_13

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_e

    if-eq v0, v4, :cond_9

    goto/16 :goto_a

    :cond_9
    iget v0, p0, Ly9/a;->i:F

    cmpg-float v6, v0, v3

    if-nez v6, :cond_a

    move v6, v4

    goto :goto_8

    :cond_a
    move v6, v5

    :goto_8
    if-nez v6, :cond_f

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    sub-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v6, p0, Ly9/a;->m:Lmm/j;

    invoke-virtual {v6}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    int-to-float v6, v6

    cmpl-float v0, v0, v6

    if-lez v0, :cond_f

    iget-object v0, p0, Ly9/a;->b:Ly9/b;

    iget-object v6, v0, Ly9/b;->e:Laa/e;

    if-eqz v6, :cond_b

    invoke-virtual {v6}, Laa/e;->a()Landroid/widget/EditText;

    move-result-object v6

    if-eqz v6, :cond_b

    invoke-static {v6}, Lhi/a;->b(Landroid/widget/EditText;)Z

    move-result v6

    goto :goto_9

    :cond_b
    move v6, v5

    :goto_9
    invoke-static {}, Lf9/o;->c()Z

    move-result v7

    if-eqz v7, :cond_d

    iget-object v7, v0, Ly9/b;->e:Laa/e;

    if-eqz v7, :cond_c

    invoke-virtual {v7}, Laa/e;->a()Landroid/widget/EditText;

    move-result-object v7

    if-eqz v7, :cond_c

    const-string v2, "resizeKeyboard"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v7}, Lhi/a;->c(Landroid/widget/EditText;)V

    sget-object v2, Lmm/n;->a:Lmm/n;

    :cond_c
    if-nez v2, :cond_10

    iget-object v2, v0, Ly9/b;->e:Laa/e;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "resizeKeyboard fail "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_b

    :cond_d
    invoke-virtual {v0, v5}, Ly9/b;->a(Z)V

    goto :goto_b

    :cond_e
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ly9/a;->i:F

    :cond_f
    :goto_a
    move v6, v5

    :cond_10
    :goto_b
    if-nez v6, :cond_12

    iget-boolean v0, p0, Ly9/a;->r:Z

    if-eqz v0, :cond_11

    goto :goto_c

    :cond_11
    move v0, v5

    goto :goto_d

    :cond_12
    :goto_c
    move v0, v4

    :goto_d
    iput-boolean v0, p0, Ly9/a;->r:Z

    :cond_13
    iget-boolean v0, p0, Ly9/a;->r:Z

    if-nez v0, :cond_26

    iget-object v0, p0, Ly9/a;->o:Ls9/o0;

    if-nez v0, :cond_14

    const-string v0, "handleTouchForSwipeGesture: no list for scroll"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_15

    :cond_14
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_1e

    if-eq v0, v4, :cond_15

    goto/16 :goto_15

    :cond_15
    iget v0, p0, Ly9/a;->g:F

    cmpg-float v2, v0, v3

    if-nez v2, :cond_16

    move v2, v4

    goto :goto_e

    :cond_16
    move v2, v5

    :goto_e
    if-nez v2, :cond_1d

    iget v2, p0, Ly9/a;->h:F

    cmpg-float v2, v2, v3

    if-nez v2, :cond_17

    move v2, v4

    goto :goto_f

    :cond_17
    move v2, v5

    :goto_f
    if-eqz v2, :cond_18

    goto :goto_11

    :cond_18
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sub-float/2addr v0, v2

    iget v2, p0, Ly9/a;->h:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_19

    const-string v0, "handleTouchForSwipeGesture: invalid direction"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_15

    :cond_19
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v3, p0, Ly9/a;->l:Lmm/j;

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_1a

    const-string v0, "handleTouchForSwipeGesture: not over threshold"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_15

    :cond_1a
    const/4 v0, 0x0

    cmpg-float v1, v2, v0

    if-gez v1, :cond_1b

    iget-boolean v1, p0, Ly9/a;->j:Z

    if-nez v1, :cond_1b

    iget-object v0, p0, Ly9/a;->p:Lr9/h;

    if-eqz v0, :cond_1c

    iget v1, p0, Ly9/a;->e:I

    invoke-virtual {v0, v1}, Lr9/h;->b(I)V

    goto :goto_10

    :cond_1b
    cmpl-float v0, v2, v0

    if-lez v0, :cond_1c

    iget-boolean v0, p0, Ly9/a;->k:Z

    if-nez v0, :cond_1c

    iget-object v0, p0, Ly9/a;->p:Lr9/h;

    if-eqz v0, :cond_1c

    invoke-virtual {v0, v5}, Lr9/h;->b(I)V

    :cond_1c
    :goto_10
    iput-boolean v4, p0, Ly9/a;->j:Z

    iput-boolean v4, p0, Ly9/a;->k:Z

    goto/16 :goto_15

    :cond_1d
    :goto_11
    const-string v0, "handleTouchForSwipeGesture: invalid touch"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_15

    :cond_1e
    iget-object v0, p0, Ly9/a;->q:Laa/i;

    if-eqz v0, :cond_20

    iget-object v0, v0, Laa/i;->a:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    iget-object v0, v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    instance-of v2, v0, Laa/n;

    if-eqz v2, :cond_1f

    move v0, v4

    goto :goto_12

    :cond_1f
    instance-of v0, v0, Laa/m;

    goto :goto_12

    :cond_20
    move v0, v5

    :goto_12
    iget-object v2, p0, Ly9/a;->c:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v6

    iget-object v7, p0, Ly9/a;->q:Laa/i;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "handleTouchForSwipeGesture: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    if-eqz v1, :cond_25

    if-eqz v0, :cond_25

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ly9/a;->g:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ly9/a;->h:F

    iget-object v0, p0, Ly9/a;->o:Ls9/o0;

    if-eqz v0, :cond_22

    iget-object v0, v0, Ls9/o0;->a:Ls9/p0;

    iget-object v0, v0, Ls9/p0;->g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    if-eqz v0, :cond_21

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->canScrollVertically(I)Z

    move-result v0

    goto :goto_13

    :cond_21
    move v0, v5

    goto :goto_13

    :cond_22
    move v0, v4

    :goto_13
    iput-boolean v0, p0, Ly9/a;->j:Z

    iget-object v0, p0, Ly9/a;->o:Ls9/o0;

    if-eqz v0, :cond_24

    iget-object v0, v0, Ls9/o0;->a:Ls9/p0;

    iget-object v0, v0, Ls9/p0;->g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    if-eqz v0, :cond_23

    invoke-virtual {v0, v4}, Landroid/view/View;->canScrollVertically(I)Z

    move-result v0

    goto :goto_14

    :cond_23
    move v0, v5

    goto :goto_14

    :cond_24
    move v0, v4

    :goto_14
    iput-boolean v0, p0, Ly9/a;->k:Z

    goto :goto_15

    :cond_25
    iput v3, p0, Ly9/a;->g:F

    iput v3, p0, Ly9/a;->h:F

    :goto_15
    iget-boolean v0, p0, Ly9/a;->r:Z

    iput-boolean v0, p0, Ly9/a;->r:Z

    :cond_26
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v4, :cond_27

    iput-boolean v5, p0, Ly9/a;->r:Z

    :cond_27
    iget-boolean p0, p0, Ly9/a;->r:Z

    return p0
.end method
