.class public final synthetic Landroidx/picker/features/composable/widget/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/picker/features/composable/widget/b;->e:I

    iput-object p2, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 12

    iget v0, p0, Landroidx/picker/features/composable/widget/b;->e:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_d

    :pswitch_0
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Loj/g;

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p2, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p0, p1}, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->dismissKeyboard(Landroid/content/Context;Landroid/view/View;)V

    return v3

    :pswitch_1
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Lyi/i;

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v2, :cond_0

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->x0()V

    :cond_0
    return v2

    :pswitch_2
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Lyd/b;

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "event"

    invoke-static {p2, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lyd/c;->i:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    iget-object v0, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->K:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-eq v0, v2, :cond_1

    goto/16 :goto_3

    :cond_1
    iget-object v0, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->f0:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-eq v0, v2, :cond_2

    goto/16 :goto_3

    :cond_2
    iget-object v0, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->p:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_3

    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    sget-object v4, Lcom/honeyspace/common/utils/SearcleData;->Companion:Lcom/honeyspace/common/utils/SearcleData$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/common/utils/SearcleData$Companion;->getRegion()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    iget-object v5, p0, Lyd/c;->l:Lyd/d;

    check-cast v5, Lgl/q;

    iget-object v5, v5, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getSearcleAvailable()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_5

    iget v5, v4, Landroid/graphics/RectF;->left:F

    iget v4, v4, Landroid/graphics/RectF;->right:F

    cmpg-float v4, v0, v4

    if-gtz v4, :cond_4

    cmpg-float v0, v5, v0

    if-gtz v0, :cond_4

    move v0, v2

    goto :goto_0

    :cond_4
    move v0, v3

    :goto_0
    if-eqz v0, :cond_5

    move v0, v2

    goto :goto_1

    :cond_5
    move v0, v3

    :goto_1
    if-eqz v0, :cond_6

    goto :goto_3

    :cond_6
    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Z:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Lyd/b;->d()Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lyd/c;->h:Lud/a;

    iget-object p1, p1, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->c(Landroid/view/MotionEvent;)Z

    goto :goto_2

    :cond_7
    invoke-virtual {p0}, Lyd/b;->d()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    iget-object v0, p0, Lyd/b;->p:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_8

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_2

    :cond_8
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eq p1, v2, :cond_9

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_a

    :cond_9
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->reverse()V

    :cond_a
    :goto_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    iget-object p0, p0, Lyd/b;->w:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz p1, :cond_c

    if-eq p1, v2, :cond_b

    if-eq p1, v1, :cond_b

    goto :goto_3

    :cond_b
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_3

    :cond_c
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_3
    return v3

    :pswitch_3
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Landroid/graphics/PointF;

    const-string p1, "$pointF"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_d

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Landroid/graphics/PointF;->y:F

    :cond_d
    return v3

    :pswitch_4
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    const-string p2, "$this_setTouchListenerForKeyboardHide"

    invoke-static {p0, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p2, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p0, p1}, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->dismissKeyboard(Landroid/content/Context;Landroid/view/View;)V

    return v3

    :pswitch_5
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Lhc/v2;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const-string v4, "view"

    iget-object v5, p0, Lhc/v2;->r:Lic/w;

    const/4 v6, 0x2

    if-eqz v0, :cond_16

    const-string v7, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem"

    if-eq v0, v2, :cond_15

    if-eq v0, v6, :cond_f

    if-eq v0, v1, :cond_e

    goto/16 :goto_7

    :cond_e
    const-string p1, "startDrag for ACTION_CANCEL"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5}, Lic/w;->b()V

    goto/16 :goto_7

    :cond_f
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-virtual {v5, v0, v1}, Lic/w;->a(FF)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    new-array v4, v6, [I

    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v6, v4, v3

    aget v4, v4, v2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v8

    add-int/2addr v8, v6

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/2addr v0, v4

    int-to-float v9, v6

    cmpg-float v9, v1, v9

    if-ltz v9, :cond_11

    int-to-float v9, v8

    cmpl-float v9, v1, v9

    if-gtz v9, :cond_11

    int-to-float v9, v4

    cmpg-float v9, p2, v9

    if-ltz v9, :cond_11

    int-to-float v9, v0

    cmpl-float v9, p2, v9

    if-lez v9, :cond_10

    goto :goto_4

    :cond_10
    move v9, v3

    goto :goto_5

    :cond_11
    :goto_4
    move v9, v2

    :goto_5
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "checkItemViewTouchInvalid "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v10, v6, v1, v8, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string p2, " return "

    invoke-static {v10, v4, v1, v0, p2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v9, :cond_14

    :cond_12
    iget-object p2, v5, Lic/w;->j:Lkotlinx/coroutines/Job;

    if-eqz p2, :cond_13

    invoke-interface {p2}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result p2

    goto :goto_6

    :cond_13
    move p2, v3

    :goto_6
    if-eqz p2, :cond_14

    const-string p2, "startDrag for ACTION_MOVE"

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5}, Lic/w;->b()V

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lyc/g;

    iget-object v0, p0, Lhc/v2;->h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->close()V

    invoke-virtual {p0, p1, p2}, Lhc/v2;->a(Landroid/view/View;Lyc/g;)V

    goto :goto_7

    :cond_14
    const-string p1, "ACTION_MOVE checkThreshold false"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_8

    :cond_15
    iget-boolean p2, v5, Lic/w;->m:Z

    invoke-virtual {v5}, Lic/w;->b()V

    if-eqz p2, :cond_18

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lyc/g;

    invoke-virtual {p0, p1, p2}, Lhc/v2;->b(Landroid/view/View;Lyc/g;)V

    goto :goto_8

    :cond_16
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getButtonState()I

    move-result p0

    if-ne p0, v6, :cond_17

    iput-boolean v2, v5, Lic/w;->m:Z

    goto :goto_8

    :cond_17
    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, p1, p2}, Lic/w;->c(Landroid/view/View;Landroid/view/MotionEvent;)V

    :cond_18
    :goto_7
    move v2, v3

    :goto_8
    return v2

    :pswitch_6
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Lhc/m2;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v2, 0x4

    if-ne p2, v2, :cond_1b

    invoke-virtual {p0, v0, v1}, Lhc/m2;->b(II)Z

    move-result p2

    if-nez p2, :cond_1b

    const-string p2, "[AERO] isInsideHoveredIcon x="

    const-string v2, "[AERO] isInsideHoveredIcon mHoveredIconRect="

    iget-object v4, p0, Lhc/m2;->p:Ljava/lang/Object;

    monitor-enter v4

    :try_start_0
    iget-object v5, p0, Lhc/m2;->m:Landroid/graphics/Rect;

    if-eqz v5, :cond_19

    invoke-virtual {v5, v0, v1}, Landroid/graphics/Rect;->contains(II)Z

    move-result v5

    iget-object v6, p0, Lhc/m2;->m:Landroid/graphics/Rect;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", y="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " result="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_9

    :cond_19
    move v5, v3

    :goto_9
    monitor-exit v4

    if-nez v5, :cond_1b

    iget-object p2, p0, Lhc/m2;->o:Lec/i;

    const/4 v0, 0x0

    if-eqz p2, :cond_1a

    invoke-virtual {p2}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p2

    const-string v1, "binding.root"

    invoke-static {p2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lhc/l2;

    invoke-direct {v7, p0, p1, v0}, Lhc/l2;-><init>(Lhc/m2;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_a

    :cond_1a
    const-string p0, "binding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception p0

    monitor-exit v4

    throw p0

    :cond_1b
    :goto_a
    return v3

    :pswitch_7
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->a(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :pswitch_8
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->d(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :pswitch_9
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->a(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :pswitch_a
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Lum/a;

    invoke-static {p0, p1, p2}, Lcom/honeyspace/common/ui/window/PanelWindowKt;->a(Lum/a;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :pswitch_b
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, La7/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v2, :cond_1f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v0, p0, La7/i;->l:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_1d

    const-wide/16 v0, 0x12c

    cmp-long p1, p1, v0

    if-lez p1, :cond_1c

    goto :goto_b

    :cond_1c
    move p1, v3

    goto :goto_c

    :cond_1d
    :goto_b
    move p1, v2

    :goto_c
    if-eqz p1, :cond_1e

    iput-boolean v3, p0, La7/i;->j:Z

    :cond_1e
    invoke-virtual {p0}, La7/i;->u()V

    iput-boolean v2, p0, La7/i;->j:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, La7/i;->l:J

    :cond_1f
    return v3

    :pswitch_c
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;

    invoke-static {p0, p1, p2}, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;->d(Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :goto_d
    iget-object p0, p0, Landroidx/picker/features/composable/widget/b;->h:Ljava/lang/Object;

    check-cast p0, Lqk/n;

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lqk/n;->b()Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    move-result-object p2

    iget-object p2, p2, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p2

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_20

    sget-object p2, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p0, p1}, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->dismissKeyboard(Landroid/content/Context;Landroid/view/View;)V

    :cond_20
    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
