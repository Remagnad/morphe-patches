.class public final Lcom/honeyspace/ui/common/tips/TaskbarTips;
.super Landroid/content/ContextWrapper;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation


# instance fields
.field private final closeButton:Landroid/widget/ImageView;

.field private final contents:Landroid/widget/TextView;

.field private final context:Landroid/content/Context;

.field private isShowing:Z

.field private final lottieAnimation:Lcom/airbnb/lottie/LottieAnimationView;

.field private final tag:Ljava/lang/String;

.field public taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final tips:Landroid/view/View;

.field private final tipsContainer:Landroid/widget/RelativeLayout;

.field private final title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->context:Landroid/content/Context;

    const-string v0, "TaskbarTips"

    iput-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tag:Ljava/lang/String;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$layout;->taskbar_tips:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const-string v1, "from(context)\n        .i\u2026ayout.taskbar_tips, null)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tips:Landroid/view/View;

    sget v1, Lcom/honeyspace/ui/common/R$id;->tips_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tipsContainer:Landroid/widget/RelativeLayout;

    sget v2, Lcom/honeyspace/ui/common/R$id;->lottie:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/airbnb/lottie/LottieAnimationView;

    iput-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->lottieAnimation:Lcom/airbnb/lottie/LottieAnimationView;

    sget v2, Lcom/honeyspace/ui/common/R$id;->title:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->title:Landroid/widget/TextView;

    sget v2, Lcom/honeyspace/ui/common/R$id;->contents:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->contents:Landroid/widget/TextView;

    sget v2, Lcom/honeyspace/ui/common/R$id;->close:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->closeButton:Landroid/widget/ImageView;

    sget v3, Lcom/honeyspace/ui/common/R$string;->taskbar_close_tips:I

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance p1, Le2/a;

    const/16 v3, 0x10

    invoke-direct {p1, v3, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/honeyspace/ui/common/a;

    const/4 v2, 0x3

    invoke-direct {p1, v2}, Lcom/honeyspace/ui/common/a;-><init>(I)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    sget p1, Lcom/honeyspace/ui/common/R$id;->tips_layer:I

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    new-instance v0, Landroidx/picker/features/composable/widget/b;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p0}, Landroidx/picker/features/composable/widget/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static final _init_$lambda$0(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->hide()V

    return-void
.end method

.method private static final _init_$lambda$1(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic a(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->_init_$lambda$0(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$getTips$p(Lcom/honeyspace/ui/common/tips/TaskbarTips;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tips:Landroid/view/View;

    return-object p0
.end method

.method public static synthetic b(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->_init_$lambda$1(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic c(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->hide$lambda$4(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic d(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->lambda$3$lambda$2(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method private static final hide$lambda$4(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/animation/ValueAnimator;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleY(F)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method private final initView()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tipsContainer:Landroid/widget/RelativeLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method private static final lambda$3$lambda$2(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->hide()V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private final setWrapContentSize()V
    .locals 6

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->taskbar_tips_padding_vertical:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->taskbar_tips_lottie_height:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->taskbar_tips_lottie_margin_bottom:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->taskbar_tips_width:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/honeyspace/ui/common/R$dimen;->taskbar_tips_padding_horizontal:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->title:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/view/View;->measure(II)V

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->contents:Landroid/widget/TextView;

    invoke-virtual {v2, v1, v3}, Landroid/view/View;->measure(II)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->title:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    add-int/2addr v2, v0

    iget-object v3, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->contents:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    add-int/2addr v3, v2

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->contents:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    const-string v3, "lottieHeight: "

    const-string v4, ", title: "

    const-string v5, ", contents: "

    invoke-static {v3, v0, v4, v1, v5}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tipsContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->requestLayout()V

    return-void
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskbarUtil()Lcom/honeyspace/ui/common/util/TaskbarUtil;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskbarUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final hide()V
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->isShowing:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->isShowing:Z

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    sget-object v1, La5/a;->a:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, La7/g;

    const/4 v2, 0x6

    invoke-direct {v1, v2, p0}, La7/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v1, Lcom/honeyspace/ui/common/tips/TaskbarTips$hide$2;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips$hide$2;-><init>(Lcom/honeyspace/ui/common/tips/TaskbarTips;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public final initResources()Lcom/honeyspace/ui/common/tips/TaskbarTips;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tipsContainer:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->context:Landroid/content/Context;

    sget v2, Lcom/honeyspace/ui/common/R$drawable;->taskbar_tips_background:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->context:Landroid/content/Context;

    sget v2, Lcom/honeyspace/ui/common/R$color;->taskbar_tips_title_color:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->contents:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->context:Landroid/content/Context;

    sget v2, Lcom/honeyspace/ui/common/R$color;->taskbar_tips_contents_color:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->closeButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->context:Landroid/content/Context;

    sget v2, Lcom/honeyspace/ui/common/R$drawable;->ripple_bg_dialog_button:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->closeButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->context:Landroid/content/Context;

    sget v2, Lcom/honeyspace/ui/common/R$drawable;->cancel_close:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-object p0
.end method

.method public final isShowing()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->isShowing:Z

    return p0
.end method

.method public final setAnimation(I)Lcom/honeyspace/ui/common/tips/TaskbarTips;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->lottieAnimation:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimation(I)V

    return-object p0
.end method

.method public final setContents(Ljava/lang/String;)Lcom/honeyspace/ui/common/tips/TaskbarTips;
    .locals 1

    const-string v0, "contents"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->contents:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public final setShowing(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->isShowing:Z

    return-void
.end method

.method public final setTaskbarUtil(Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    return-void
.end method

.method public final setTitle(Ljava/lang/String;)Lcom/honeyspace/ui/common/tips/TaskbarTips;
    .locals 1

    const-string v0, "title"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public final show()V
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->getTaskbarUtil()Lcom/honeyspace/ui/common/util/TaskbarUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->isShopDemo(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Tips does not appear on LDU."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "show called"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->context:Landroid/content/Context;

    invoke-static {v1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x7f6

    goto :goto_0

    :cond_1
    const/16 v1, 0x8b2

    :goto_0
    const/4 v2, 0x0

    const/4 v3, -0x3

    invoke-direct {v0, v1, v2, v3}, Landroid/view/WindowManager$LayoutParams;-><init>(III)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tips:Landroid/view/View;

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->tips:Landroid/view/View;

    invoke-interface {v1, v2, v0}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->initView()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->setWrapContentSize()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->isShowing:Z

    return-void
.end method
