.class public Landroidx/appcompat/widget/SeslSeekBar;
.super Landroidx/appcompat/widget/j3;
.source "SourceFile"


# instance fields
.field public e1:I

.field public f1:Landroidx/appcompat/widget/u3;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/j3;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public final C()V
    .locals 1

    invoke-super {p0}, Landroidx/appcompat/widget/j3;->C()V

    iget-object v0, p0, Landroidx/appcompat/widget/SeslSeekBar;->f1:Landroidx/appcompat/widget/u3;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Landroidx/appcompat/widget/u3;->e(Landroidx/appcompat/widget/SeslSeekBar;)V

    :cond_0
    return-void
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .locals 0

    const-class p0, Landroid/widget/SeekBar;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final j(FIZ)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/widget/j3;->j(FIZ)V

    iget-boolean p1, p0, Landroidx/appcompat/widget/j3;->b1:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Landroidx/appcompat/widget/SeslSeekBar;->f1:Landroidx/appcompat/widget/u3;

    if-eqz p1, :cond_1

    invoke-interface {p1, p0, p2, p3}, Landroidx/appcompat/widget/u3;->j(Landroidx/appcompat/widget/SeslSeekBar;IZ)V

    goto :goto_0

    :cond_0
    int-to-float p1, p2

    const/high16 p2, 0x447a0000    # 1000.0f

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget p2, p0, Landroidx/appcompat/widget/SeslSeekBar;->e1:I

    if-eq p2, p1, :cond_1

    iput p1, p0, Landroidx/appcompat/widget/SeslSeekBar;->e1:I

    iget-object p2, p0, Landroidx/appcompat/widget/SeslSeekBar;->f1:Landroidx/appcompat/widget/u3;

    if-eqz p2, :cond_1

    invoke-interface {p2, p0, p1, p3}, Landroidx/appcompat/widget/u3;->j(Landroidx/appcompat/widget/SeslSeekBar;IZ)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/appcompat/widget/j3;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Landroidx/appcompat/widget/SeslProgressBar;->D:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    sget-object p0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setOnSeekBarChangeListener(Landroidx/appcompat/widget/u3;)V
    .locals 0

    iput-object p1, p0, Landroidx/appcompat/widget/SeslSeekBar;->f1:Landroidx/appcompat/widget/u3;

    return-void
.end method

.method public setOnSeekBarHoverListener(Landroidx/appcompat/widget/v3;)V
    .locals 0

    return-void
.end method
