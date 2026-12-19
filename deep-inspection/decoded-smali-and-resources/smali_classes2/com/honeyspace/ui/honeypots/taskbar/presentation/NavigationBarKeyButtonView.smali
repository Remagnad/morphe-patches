.class public final Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;
.super Landroid/widget/ImageView;
.source "SourceFile"


# static fields
.field public static final synthetic s:I


# instance fields
.field public final e:Landroid/media/AudioManager;

.field public h:I

.field public i:I

.field public j:J

.field public k:Z

.field public l:Ljava/lang/Runnable;

.field public m:Lcom/honeyspace/ui/common/tips/TaskbarTips;

.field public n:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

.field public o:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public p:Lxd/m;

.field public q:Z

.field public final r:Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "audio"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    instance-of v0, p2, Landroid/media/AudioManager;

    if-eqz v0, :cond_0

    check-cast p2, Landroid/media/AudioManager;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->e:Landroid/media/AudioManager;

    const/4 p2, -0x1

    iput p2, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->i:I

    new-instance p2, Lcom/honeyspace/ui/common/widget/a;

    const/16 v0, 0x8

    invoke-direct {p2, v0, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->l:Ljava/lang/Runnable;

    new-instance p2, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;

    const v0, 0x7f0702c2

    invoke-direct {p2, p1, p0, v0}, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;-><init>(Landroid/content/Context;Landroid/view/View;I)V

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->r:Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;

    return-void
.end method


# virtual methods
.method public final a(IIIJ)V
    .locals 16

    move/from16 v0, p2

    and-int/lit16 v1, v0, 0x80

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    move v10, v1

    goto :goto_0

    :cond_0
    move v10, v2

    :goto_0
    new-instance v1, Landroid/view/KeyEvent;

    move-object/from16 v15, p0

    iget-wide v4, v15, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->j:J

    const/4 v11, 0x0

    const/4 v12, -0x1

    const/4 v13, 0x0

    or-int/lit8 v0, v0, 0x8

    or-int/lit8 v14, v0, 0x40

    const/16 v0, 0x101

    move-object v3, v1

    move-wide/from16 v6, p4

    move/from16 v8, p1

    move/from16 v9, p3

    move v15, v0

    invoke-direct/range {v3 .. v15}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    const/4 v3, -0x1

    if-eq v0, v3, :cond_2

    invoke-static {v1, v0}, Lcom/android/systemui/shared/launcher/KeyEventCompat;->setDisplayId(Landroid/view/KeyEvent;I)V

    :cond_2
    invoke-static {v1, v2}, Lcom/android/systemui/shared/launcher/InputManagerCompat;->injectInputEvent(Landroid/view/InputEvent;I)Z

    return-void
.end method

.method public final b(ILandroid/graphics/drawable/Drawable;IILcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->h:I

    iput p3, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->i:I

    invoke-virtual {p0, p5}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->setTaskbarTips(Lcom/honeyspace/ui/common/tips/TaskbarTips;)V

    invoke-virtual {p0, p6}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->setTaskbarRecentTips(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;)V

    invoke-virtual {p0, p7}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->setVibratorUtil(Lcom/honeyspace/ui/common/util/VibratorUtil;)V

    invoke-virtual {p0, p8}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->setTaskbarNavButtonController(Lxd/m;)V

    if-eqz p4, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p0, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    return-void
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .locals 0

    const-class p0, Landroid/widget/Button;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getAudioManager()Landroid/media/AudioManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->e:Landroid/media/AudioManager;

    return-object p0
.end method

.method public final getButtonType()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->h:I

    return p0
.end method

.method public final getCheckLongPress()Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->l:Ljava/lang/Runnable;

    return-object p0
.end method

.method public final getDownTime()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->j:J

    return-wide v0
.end method

.method public final getKeyCode()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->i:I

    return p0
.end method

.method public final getLongClicked()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->k:Z

    return p0
.end method

.method public final getTaskbarNavButtonController()Lxd/m;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->p:Lxd/m;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskbarNavButtonController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTaskbarRecentTips()Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->n:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskbarRecentTips"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTaskbarTips()Lcom/honeyspace/ui/common/tips/TaskbarTips;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->m:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskbarTips"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getVibratorUtil()Lcom/honeyspace/ui/common/util/VibratorUtil;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->o:Lcom/honeyspace/ui/common/util/VibratorUtil;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "vibratorUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    const-string v0, "ev"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v6, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->q:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v7, 0x66

    iget-object v8, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->e:Landroid/media/AudioManager;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v9, 0x1

    if-eqz v0, :cond_9

    const/16 v4, 0x20

    if-eq v0, v9, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->setPressed(Z)V

    iget v3, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->i:I

    if-eqz v3, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/4 v1, 0x1

    const/16 v2, 0x20

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->a(IIIJ)V

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->l:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto/16 :goto_4

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->isPressed()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->k:Z

    if-nez v0, :cond_3

    move v0, v9

    goto :goto_0

    :cond_3
    move v0, v3

    :goto_0
    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->setPressed(Z)V

    if-eqz v6, :cond_5

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getVibratorUtil()Lcom/honeyspace/ui/common/util/VibratorUtil;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/util/VibratorUtil;->isSupportDCMotorHaptic()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getVibratorUtil()Lcom/honeyspace/ui/common/util/VibratorUtil;

    move-result-object v5

    invoke-static {v5, p0, v3, v2, v1}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback$default(Lcom/honeyspace/ui/common/util/VibratorUtil;Landroid/view/View;IILjava/lang/Object;)V

    goto :goto_1

    :cond_4
    invoke-static {v9}, Landroid/view/HapticFeedbackConstants;->semGetVibrationIndex(I)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    :goto_1
    if-eqz v8, :cond_5

    invoke-virtual {v8, v7}, Landroid/media/AudioManager;->playSoundEffect(I)V

    :cond_5
    iget v3, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->i:I

    if-eqz v3, :cond_7

    if-eqz v0, :cond_6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/4 v1, 0x1

    const/4 v2, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->a(IIIJ)V

    invoke-virtual {p0, v9}, Landroid/view/View;->sendAccessibilityEvent(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getTaskbarTips()Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->hide()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getTaskbarRecentTips()Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->hide()V

    goto :goto_2

    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    const/4 v1, 0x1

    move-object v0, p0

    move v2, v4

    move-wide v4, v6

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->a(IIIJ)V

    goto :goto_2

    :cond_7
    if-eqz v0, :cond_8

    invoke-virtual {p0, v9}, Landroid/view/View;->sendAccessibilityEvent(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getTaskbarNavButtonController()Lxd/m;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->h:I

    invoke-virtual {v0, v1}, Lxd/m;->a(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getTaskbarTips()Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->hide()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getTaskbarRecentTips()Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->hide()V

    :cond_8
    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->l:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_4

    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->j:J

    invoke-virtual {p0, v9}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->setPressed(Z)V

    iput-boolean v3, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->k:Z

    iget v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->i:I

    if-eqz v0, :cond_b

    if-nez v6, :cond_a

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getVibratorUtil()Lcom/honeyspace/ui/common/util/VibratorUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/VibratorUtil;->isSupportDCMotorHaptic()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getVibratorUtil()Lcom/honeyspace/ui/common/util/VibratorUtil;

    move-result-object v0

    invoke-static {v0, p0, v3, v2, v1}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback$default(Lcom/honeyspace/ui/common/util/VibratorUtil;Landroid/view/View;IILjava/lang/Object;)V

    :cond_a
    const/4 v1, 0x0

    const/4 v2, 0x0

    iget v3, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->i:I

    iget-wide v4, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->j:J

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->a(IIIJ)V

    goto :goto_3

    :cond_b
    if-nez v6, :cond_d

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getVibratorUtil()Lcom/honeyspace/ui/common/util/VibratorUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/VibratorUtil;->isSupportDCMotorHaptic()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getVibratorUtil()Lcom/honeyspace/ui/common/util/VibratorUtil;

    move-result-object v0

    invoke-static {v0, p0, v3, v2, v1}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback$default(Lcom/honeyspace/ui/common/util/VibratorUtil;Landroid/view/View;IILjava/lang/Object;)V

    goto :goto_3

    :cond_c
    invoke-static {v9}, Landroid/view/HapticFeedbackConstants;->semGetVibrationIndex(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    :cond_d
    :goto_3
    if-nez v6, :cond_e

    if-eqz v8, :cond_e

    invoke-virtual {v8, v7}, Landroid/media/AudioManager;->playSoundEffect(I)V

    :cond_e
    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->l:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->l:Ljava/lang/Runnable;

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_4
    return v9
.end method

.method public final setButtonType(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->h:I

    return-void
.end method

.method public final setCheckLongPress(Ljava/lang/Runnable;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->l:Ljava/lang/Runnable;

    return-void
.end method

.method public final setDownTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->j:J

    return-void
.end method

.method public final setGesture(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->q:Z

    return-void
.end method

.method public final setKeyCode(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->i:I

    return-void
.end method

.method public final setLongClicked(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->k:Z

    return-void
.end method

.method public setPressed(Z)V
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.View"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    return-void
.end method

.method public final setRipple(Z)V
    .locals 1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple$Type;->ROUNDED_RECT:Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple$Type;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple$Type;->OVAL:Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple$Type;

    :goto_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->r:Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;

    invoke-virtual {v0, p1}, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;->setType(Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple$Type;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final setTaskbarNavButtonController(Lxd/m;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->p:Lxd/m;

    return-void
.end method

.method public final setTaskbarRecentTips(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->n:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    return-void
.end method

.method public final setTaskbarTips(Lcom/honeyspace/ui/common/tips/TaskbarTips;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->m:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    return-void
.end method

.method public final setVibratorUtil(Lcom/honeyspace/ui/common/util/VibratorUtil;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->o:Lcom/honeyspace/ui/common/util/VibratorUtil;

    return-void
.end method
