.class public final Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;
.super Landroid/content/ContextWrapper;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$Companion;
    }
.end annotation


# static fields
.field private static final ACTION_TASK_BAR_RECENT_APPS_ACTIVITY:Ljava/lang/String; = "android.settings.TASK_BAR_RECENT_APPS_ACTIVITY"

.field public static final Companion:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$Companion;

.field private static final HIDE_ANIMATION_DURATION_MS:J = 0x96L

.field private static final SETTING_PACKAGE_NAME:Ljava/lang/String; = "com.android.settings"

.field private static final TASKBAR_RECENT_SETTING_CLASS_NAME:Ljava/lang/String; = "com.android.settings.Settings$TaskBarRecentAppsActivity"


# instance fields
.field private final contentsTextView:Landroid/widget/TextView;

.field private final context:Landroid/content/Context;

.field private final customView:Landroid/view/View;

.field private isShowing:Z

.field private final settingsTextView:Landroid/widget/TextView;

.field private final tag:Ljava/lang/String;

.field private final tipsContainer:Landroid/widget/RelativeLayout;

.field private final titleTextView:Landroid/widget/TextView;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->Companion:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x7f6

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->context:Landroid/content/Context;

    const-string v0, "TaskbarRecentTips"

    iput-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->tag:Ljava/lang/String;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$layout;->taskbar_recent_tips:I

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$id;->tips_layer:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    new-instance v1, Landroidx/picker/features/composable/widget/b;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p0}, Landroidx/picker/features/composable/widget/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->customView:Landroid/view/View;

    sget v0, Lcom/honeyspace/ui/common/R$id;->tips_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/honeyspace/ui/common/a;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lcom/honeyspace/ui/common/a;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->tipsContainer:Landroid/widget/RelativeLayout;

    sget v0, Lcom/honeyspace/ui/common/R$id;->title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->titleTextView:Landroid/widget/TextView;

    sget v0, Lcom/honeyspace/ui/common/R$id;->contents:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->contentsTextView:Landroid/widget/TextView;

    sget v0, Lcom/honeyspace/ui/common/R$id;->settings:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    new-instance v0, Le2/a;

    const/16 v1, 0xe

    invoke-direct {v0, v1, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->settingsTextView:Landroid/widget/TextView;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->customView$lambda$2$lambda$1$lambda$0(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getCustomView$p(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->customView:Landroid/view/View;

    return-object p0
.end method

.method public static synthetic b(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->settingsTextView$lambda$6$lambda$5(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic c(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->hide$lambda$9$lambda$7(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private static final customView$lambda$2$lambda$1$lambda$0(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->hide()V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic d(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->tipsContainer$lambda$4$lambda$3(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method private final goToTaskbarRecentSetting()V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.android.settings"

    const-string v2, "com.android.settings.Settings$TaskBarRecentAppsActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "android.settings.TASK_BAR_RECENT_APPS_ACTIVITY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->context:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private static final hide$lambda$9$lambda$7(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/animation/ValueAnimator;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "valueAnimator1"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleY(F)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method private final initView()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->tipsContainer:Landroid/widget/RelativeLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method private final setWrapContentSize()V
    .locals 4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->taskbar_recent_tips_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->taskbar_recent_tips_padding_horizontal:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    const/4 v2, 0x2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    float-to-int v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->titleTextView:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Landroid/view/View;->measure(II)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->contentsTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0, v3}, Landroid/view/View;->measure(II)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->settingsTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0, v3}, Landroid/view/View;->measure(II)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/honeyspace/ui/common/R$dimen;->taskbar_recent_tips_padding_vertical:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/honeyspace/ui/common/R$dimen;->taskbar_recent_tips_title_margin_bottom:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    add-float/2addr v2, v1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/honeyspace/ui/common/R$dimen;->taskbar_recent_tips_settings_margin_top:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->contentsTextView:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->settingsTextView:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    int-to-float p0, p0

    add-float/2addr v1, p0

    float-to-int p0, v1

    iput p0, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    return-void
.end method

.method private static final settingsTextView$lambda$6$lambda$5(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->hide()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->goToTaskbarRecentSetting()V

    return-void
.end method

.method private static final tipsContainer$lambda$4$lambda$3(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final hide()V
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->isShowing:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->isShowing:Z

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, La7/g;

    const/4 v2, 0x5

    invoke-direct {v1, v2, p0}, La7/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v1, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$hide$lambda$9$$inlined$doOnEnd$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$hide$lambda$9$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public final setButton(Ljava/lang/String;)V
    .locals 1

    const-string v0, "text"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->settingsTextView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setContents(Ljava/lang/String;)V
    .locals 1

    const-string v0, "contents"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->contentsTextView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setTitle(Ljava/lang/String;)V
    .locals 1

    const-string v0, "title"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final show()V
    .locals 4

    const-string v0, "show() called"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x3

    const/16 v3, 0x7f6

    invoke-direct {v0, v3, v1, v2}, Landroid/view/WindowManager$LayoutParams;-><init>(III)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->customView:Landroid/view/View;

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->customView:Landroid/view/View;

    invoke-interface {v1, v2, v0}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->initView()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->setWrapContentSize()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->isShowing:Z

    return-void
.end method
