.class public final Lxd/s;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:I

.field public final synthetic h:Lxd/r0;

.field public final synthetic i:Landroid/widget/RelativeLayout$LayoutParams;

.field public final synthetic j:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;


# direct methods
.method public constructor <init>(Lxd/r0;Landroid/widget/RelativeLayout$LayoutParams;Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxd/s;->h:Lxd/r0;

    iput-object p2, p0, Lxd/s;->i:Landroid/widget/RelativeLayout$LayoutParams;

    iput-object p3, p0, Lxd/s;->j:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    new-instance v0, Lxd/s;

    iget-object v1, p0, Lxd/s;->i:Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v2, p0, Lxd/s;->j:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    iget-object p0, p0, Lxd/s;->h:Lxd/r0;

    invoke-direct {v0, p0, v1, v2, p2}, Lxd/s;-><init>(Lxd/r0;Landroid/widget/RelativeLayout$LayoutParams;Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Lxd/s;->e:I

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lxd/s;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxd/s;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxd/s;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Lxd/s;->e:I

    iget-object v0, p0, Lxd/s;->h:Lxd/r0;

    invoke-virtual {v0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Z:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    sget-object v2, Lmm/n;->a:Lmm/n;

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    iget-object v1, p0, Lxd/s;->i:Landroid/widget/RelativeLayout$LayoutParams;

    iput p1, v1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    int-to-float v3, p1

    const v4, 0x3fa66666    # 1.3f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    sub-int/2addr v3, p1

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    invoke-static {v0}, Lxd/r0;->a(Lxd/r0;)I

    move-result p1

    iget-object v1, v0, Lxd/r0;->m:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    iget-object v3, v0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v3, :cond_2

    iget-boolean v3, v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->i:Z

    invoke-interface {v1, p1, v3}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->updateTaskbarState(IZ)V

    iget-object v0, v0, Lxd/r0;->L:Lyd/c;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lyd/c;->b()V

    :cond_1
    iget-object p0, p0, Lxd/s;->j:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-object v2

    :cond_2
    const-string p0, "taskbarContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
