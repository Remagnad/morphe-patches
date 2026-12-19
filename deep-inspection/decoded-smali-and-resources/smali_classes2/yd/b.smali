.class public final Lyd/b;
.super Lyd/c;
.source "SourceFile"


# instance fields
.field public final m:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field public final n:Ljava/lang/String;

.field public final o:Landroid/content/Context;

.field public final p:Landroid/animation/ValueAnimator;

.field public final q:Landroid/content/SharedPreferences;

.field public r:Z

.field public s:Z

.field public t:Z

.field public u:I

.field public v:Z

.field public final w:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final x:Lkotlinx/coroutines/flow/StateFlow;


# direct methods
.method public constructor <init>(Landroid/view/View;Lud/a;Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V
    .locals 2

    const-string v0, "binding"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarViewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lyd/c;-><init>(Landroid/view/View;Lud/a;Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;)V

    iput-object p4, p0, Lyd/b;->m:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    const-string p3, "AttachToTaskbarWindow"

    iput-object p3, p0, Lyd/b;->n:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lyd/b;->o:Landroid/content/Context;

    const/4 p3, 0x2

    new-array p3, p3, [F

    fill-array-data p3, :array_0

    invoke-static {p3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p3

    const-wide/16 v0, 0x190

    invoke-virtual {p3, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance p4, La7/g;

    const/16 v0, 0x9

    invoke-direct {p4, v0, p2}, La7/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p3, p4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iput-object p3, p0, Lyd/b;->p:Landroid/animation/ValueAnimator;

    const-string p2, "com.sec.android.app.launcher.prefs"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lyd/b;->q:Landroid/content/SharedPreferences;

    const-string p2, "is_task_bar_tips_shown"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Lyd/b;->r:Z

    const-string p2, "is_task_bar_hide_tips_shown"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Lyd/b;->s:Z

    const-string p2, "is_task_bar_stash_tips_shown"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Lyd/b;->t:Z

    const-string p2, "enter_app_count"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lyd/b;->u:I

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lyd/b;->w:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lyd/b;->x:Lkotlinx/coroutines/flow/StateFlow;

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
    .end array-data
.end method


# virtual methods
.method public final b()V
    .locals 3

    new-instance v0, Landroidx/picker/features/composable/widget/b;

    const/16 v1, 0xa

    invoke-direct {v0, v1, p0}, Landroidx/picker/features/composable/widget/b;-><init>(ILjava/lang/Object;)V

    iget-object v1, p0, Lyd/c;->e:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v0, Lyd/a;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lyd/a;-><init>(Lcom/honeyspace/common/log/LogTag;I)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public final c()Z
    .locals 1

    iget-object p0, p0, Lyd/b;->o:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v0, 0x5

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final d()Z
    .locals 1

    iget-object p0, p0, Lyd/c;->l:Lyd/d;

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    const-string v0, "TaskbarState"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lyd/b;->n:Ljava/lang/String;

    return-object p0
.end method
