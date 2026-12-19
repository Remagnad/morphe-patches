.class public final Lcom/honeyspace/ui/common/tips/TaskbarStashTips;
.super Landroid/content/ContextWrapper;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/tips/TaskbarStashTips$Companion;,
        Lcom/honeyspace/ui/common/tips/TaskbarStashTips$TouchIconAnimation;
    }
.end annotation


# static fields
.field public static final CENTER_SIZE_RATIO:F = 0.35f

.field public static final Companion:Lcom/honeyspace/ui/common/tips/TaskbarStashTips$Companion;


# instance fields
.field private bubbleBGLeft:Landroid/view/View;

.field private bubbleBGRight:Landroid/view/View;

.field private bubbleLayout:Landroid/widget/RelativeLayout;

.field private bubbleRightWidth:I

.field private bubbleText:Landroid/widget/TextView;

.field private buttonOk:Landroid/widget/Button;

.field private final context:Landroid/content/Context;

.field private customView:Landroid/view/View;

.field private isShowing:Z

.field private final navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

.field private stashAreaLeft:Landroid/view/View;

.field private stashAreaRight:Landroid/view/View;

.field private statusBarManager:Landroid/app/SemStatusBarManager;

.field private final tag:Ljava/lang/String;

.field private final taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field private touchIconInner:Landroid/view/View;

.field private touchIconLayout:Landroid/widget/RelativeLayout;

.field private touchIconOuter:Landroid/view/View;

.field private final touchIconWidth:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->Companion:Lcom/honeyspace/ui/common/tips/TaskbarStashTips$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/util/TaskbarUtil;Lcom/honeyspace/common/utils/NavigationSizeSource;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navigationSizeSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x7e8

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iput-object p3, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    const-string p2, "TaskbarStashTips"

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->tag:Ljava/lang/String;

    const-string p2, "sem_statusbar"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    const-string p3, "null cannot be cast to non-null type android.app.SemStatusBarManager"

    invoke-static {p2, p3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/app/SemStatusBarManager;

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->statusBarManager:Landroid/app/SemStatusBarManager;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget p3, Lcom/honeyspace/ui/common/R$layout;->taskbar_stash_tips:I

    invoke-virtual {p2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    sget p3, Lcom/honeyspace/ui/common/R$id;->stash_area_left:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->stashAreaLeft:Landroid/view/View;

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    sget p3, Lcom/honeyspace/ui/common/R$id;->stash_area_right:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->stashAreaRight:Landroid/view/View;

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    sget p3, Lcom/honeyspace/ui/common/R$id;->touch_icon:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconLayout:Landroid/widget/RelativeLayout;

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    sget p3, Lcom/honeyspace/ui/common/R$id;->touch_icon_outer:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconOuter:Landroid/view/View;

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    sget p3, Lcom/honeyspace/ui/common/R$id;->touch_icon_inner:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconInner:Landroid/view/View;

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    sget p3, Lcom/honeyspace/ui/common/R$id;->bubble_layout:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleLayout:Landroid/widget/RelativeLayout;

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    sget p3, Lcom/honeyspace/ui/common/R$id;->bubble_bg_left:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleBGLeft:Landroid/view/View;

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    sget p3, Lcom/honeyspace/ui/common/R$id;->bubble_bg_right:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleBGRight:Landroid/view/View;

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    sget p3, Lcom/honeyspace/ui/common/R$id;->bubble_text:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleText:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    sget p3, Lcom/honeyspace/ui/common/R$id;->button_ok:I

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->buttonOk:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$dimen;->taskbar_tips_touch_icon_outer_size:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconWidth:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->isRtl()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->buttonOk:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 p2, 0x15

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->buttonOk:Landroid/widget/Button;

    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->buttonOk:Landroid/widget/Button;

    new-instance p2, Le2/a;

    const/16 p3, 0xf

    invoke-direct {p2, p3, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final _init_$lambda$1(Lcom/honeyspace/ui/common/tips/TaskbarStashTips;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->hide()V

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/ui/common/tips/TaskbarStashTips;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->_init_$lambda$1(Lcom/honeyspace/ui/common/tips/TaskbarStashTips;Landroid/view/View;)V

    return-void
.end method

.method private final animateBubbleText()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->context:Landroid/content/Context;

    sget v1, Lcom/honeyspace/ui/common/R$anim;->taskbar_tips_bubble_anim:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    const-string v1, "loadAnimation(context, R\u2026taskbar_tips_bubble_anim)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method private final animateStashArea()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->context:Landroid/content/Context;

    sget v1, Lcom/honeyspace/ui/common/R$anim;->taskbar_tips_stash_area_anim:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    const-string v1, "loadAnimation(context, R\u2026bar_tips_stash_area_anim)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->stashAreaLeft:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->stashAreaRight:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method private final animateTouchIcon()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->context:Landroid/content/Context;

    sget v1, Lcom/honeyspace/ui/common/R$anim;->taskbar_tips_touch_icon_outer_anim:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    const-string v1, "loadAnimation(context, R\u2026ps_touch_icon_outer_anim)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/honeyspace/ui/common/tips/TaskbarStashTips$TouchIconAnimation;

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconOuter:Landroid/view/View;

    const-string v3, "touchIconOuter"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips$TouchIconAnimation;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconOuter:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->context:Landroid/content/Context;

    sget v1, Lcom/honeyspace/ui/common/R$anim;->taskbar_tips_touch_icon_inner_anim:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    const-string v1, "loadAnimation(context, R\u2026ps_touch_icon_inner_anim)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/honeyspace/ui/common/tips/TaskbarStashTips$TouchIconAnimation;

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconInner:Landroid/view/View;

    const-string v3, "touchIconInner"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips$TouchIconAnimation;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconInner:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method private final getHintWidth()I
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v0, p0

    sub-float/2addr p0, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private final isRtl()Z
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final setBubbleSize(II)V
    .locals 6

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$fraction;->taskbar_tips_bubble_margin_right:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v0

    int-to-float v1, p1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    int-to-float p2, p2

    iget v4, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconWidth:I

    int-to-float v4, v4

    div-float/2addr v4, v2

    add-float/2addr v4, p2

    sub-float/2addr v0, v4

    const/4 p2, 0x0

    cmpg-float v2, v0, p2

    if-gez v2, :cond_0

    move v0, p2

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->isRtl()Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v3, -0x1

    :cond_1
    int-to-float p2, v3

    mul-float/2addr v0, p2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->taskbar_tips_bubble_padding_horizontal:I

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    mul-int/lit8 p2, p2, 0x2

    sub-int p2, p1, p2

    const/high16 v2, -0x80000000

    invoke-static {p2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    iget-object v4, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleText:Landroid/widget/TextView;

    invoke-virtual {v4, p2, v3}, Landroid/view/View;->measure(II)V

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->buttonOk:Landroid/widget/Button;

    invoke-virtual {p2, v2, v2}, Landroid/view/View;->measure(II)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->taskbar_tips_bubble_padding_top:I

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleText:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    add-int/2addr v2, p2

    iget-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->buttonOk:Landroid/widget/Button;

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    add-int/2addr p2, v2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/honeyspace/ui/common/R$dimen;->taskbar_tips_bubble_padding_bottom:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-int v2, v2

    add-int/2addr p2, v2

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    iput p1, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput p2, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleBGLeft:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-static {p1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    add-float v2, v1, v0

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-float v2, v4

    float-to-int v2, v2

    iput v2, p1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleBGRight:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    sub-float/2addr v1, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-float v0, v0

    float-to-int v0, v0

    iput v0, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput p2, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->isRtl()Z

    move-result p2

    if-eqz p2, :cond_2

    iget p1, p1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    goto :goto_0

    :cond_2
    iget p1, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    :goto_0
    iput p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleRightWidth:I

    return-void
.end method

.method private final setStashLayout(II)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->stashAreaLeft:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->stashAreaRight:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of v1, p0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v1, :cond_2

    move-object v2, p0

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    :cond_2
    if-nez v2, :cond_3

    return-void

    :cond_3
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iput p1, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput p2, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    return-void
.end method

.method private final setTouchPointPosition(I)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, p1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->semSetMarginsRelative(IIII)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleRightWidth:I

    sub-int/2addr p1, v1

    iget p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconWidth:I

    div-int/lit8 p0, p0, 0x2

    add-int/2addr p0, p1

    invoke-virtual {v0, v2, v2, p0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->semSetMarginsRelative(IIII)V

    return-void
.end method

.method private final updateText()V
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->taskbar_tips_text_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleText:Landroid/widget/TextView;

    sget v2, Lcom/honeyspace/ui/common/R$string;->taskbar_stash_bubble_text:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->buttonOk:Landroid/widget/Button;

    sget v2, Lcom/honeyspace/ui/common/R$string;->ok:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->bubbleText:Landroid/widget/TextView;

    int-to-float v0, v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->buttonOk:Landroid/widget/Button;

    invoke-virtual {p0, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final hide()V
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->isShowing:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    const-class v0, Landroid/view/WindowManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->statusBarManager:Landroid/app/SemStatusBarManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/SemStatusBarManager;->disable(I)V

    iput-boolean v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->isShowing:Z

    return-void
.end method

.method public final isShowing()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->isShowing:Z

    return p0
.end method

.method public final show()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->isShopDemo(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Tips does not appear on LDU."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->isShowing:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const-string v0, "show() called"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->updateText()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->updateLayout()V

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x3

    const/16 v3, 0x7e8

    invoke-direct {v0, v3, v1, v2}, Landroid/view/WindowManager$LayoutParams;-><init>(III)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    const-string v2, "customView"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->customView:Landroid/view/View;

    invoke-interface {v1, v2, v0}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->animateStashArea()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->animateBubbleText()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->animateTouchIcon()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->statusBarManager:Landroid/app/SemStatusBarManager;

    const/high16 v1, 0x10000

    invoke-virtual {v0, v1}, Landroid/app/SemStatusBarManager;->disable(I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->isShowing:Z

    return-void
.end method

.method public final updateLayout()V
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->getHintWidth()I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->touchIconWidth:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->getHintWidth()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getInfo()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->setStashLayout(II)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->taskbar_tips_bubble_size:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-direct {p0, v1, v0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->setBubbleSize(II)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->setTouchPointPosition(I)V

    return-void
.end method
