.class public Landroidx/picker/widget/SeslNumberPicker;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/picker/widget/SeslNumberPicker$CustomEditText;
    }
.end annotation


# static fields
.field public static final h:Landroidx/picker/widget/w0;


# instance fields
.field public final e:Landroidx/picker/widget/e1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/picker/widget/w0;

    invoke-direct {v0}, Landroidx/picker/widget/w0;-><init>()V

    sput-object v0, Landroidx/picker/widget/SeslNumberPicker;->h:Landroidx/picker/widget/w0;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    new-instance v0, Landroidx/picker/widget/e1;

    invoke-direct {v0, p0, p1, p2}, Landroidx/picker/widget/e1;-><init>(Landroidx/picker/widget/SeslNumberPicker;Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    return-void
.end method

.method public static getTwoDigitFormatter()Landroidx/picker/widget/s0;
    .locals 1

    sget-object v0, Landroidx/picker/widget/SeslNumberPicker;->h:Landroidx/picker/widget/w0;

    return-object v0
.end method


# virtual methods
.method public final a(II)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public final b(II)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method public final computeScroll()V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->d()V

    return-void
.end method

.method public final computeVerticalScrollExtent()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->e()I

    move-result p0

    return p0
.end method

.method public final computeVerticalScrollOffset()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget p0, p0, Landroidx/picker/widget/e1;->B:I

    return p0
.end method

.method public final computeVerticalScrollRange()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->f()I

    move-result p0

    return p0
.end method

.method public final dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz v1, :cond_0

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->e0:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-super {p0, p1}, Landroid/view/View;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_1
    invoke-virtual {v0, p1}, Landroidx/picker/widget/e1;->g(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {v0, p1}, Landroidx/picker/widget/e1;->h(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchKeyEventPreIme(Landroid/view/KeyEvent;)Z
    .locals 8

    iget-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->f0:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/view/View;->hasFocus()Z

    move-result v4

    iget-object v5, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    if-nez v4, :cond_1

    iget-boolean v4, v0, Landroidx/picker/widget/e1;->f0:Z

    if-nez v4, :cond_3

    move-object v4, v5

    check-cast v4, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v4}, Landroid/view/View;->hasFocus()Z

    move-result v4

    if-eqz v4, :cond_3

    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v4

    const/4 v6, 0x4

    if-ne v4, v6, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v4

    if-nez v4, :cond_3

    iput-boolean v2, v0, Landroidx/picker/widget/e1;->r:Z

    iget-object v4, v0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    const-string v7, "input_method"

    invoke-virtual {v4, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v4, :cond_2

    invoke-virtual {v4, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_2

    check-cast v5, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v5}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    invoke-virtual {v0, v3}, Landroidx/picker/widget/e1;->W(Z)V

    move v3, v2

    goto :goto_0

    :cond_3
    iput-boolean v3, v0, Landroidx/picker/widget/e1;->r:Z

    :goto_0
    if-eqz v3, :cond_4

    return v2

    :cond_4
    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEventPreIme(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {v0, p1}, Landroidx/picker/widget/e1;->i(Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {v0, p1}, Landroidx/picker/widget/e1;->j(Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Landroid/view/View;->dispatchTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public getAccessibilityNodeProvider()Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz v1, :cond_0

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->e0:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-super {p0}, Landroid/view/View;->getAccessibilityNodeProvider()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {v0}, Landroidx/picker/widget/e1;->n()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p0

    return-object p0
.end method

.method public getDisplayedValues()[Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-object p0, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    return-object p0
.end method

.method public getEditText()Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-object p0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    return-object p0
.end method

.method public getEnableStateSet()[I
    .locals 0

    sget-object p0, Landroid/widget/LinearLayout;->ENABLED_STATE_SET:[I

    return-object p0
.end method

.method public getMaxValue()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget p0, p0, Landroidx/picker/widget/e1;->n:I

    return p0
.end method

.method public getMinValue()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget p0, p0, Landroidx/picker/widget/e1;->m:I

    return p0
.end method

.method public getPaintFlags()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->o()I

    move-result p0

    return p0
.end method

.method public getValue()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget p0, p0, Landroidx/picker/widget/e1;->o:I

    return p0
.end method

.method public getWrapSelectorWheel()Z
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-boolean p0, p0, Landroidx/picker/widget/e1;->P:Z

    return p0
.end method

.method public final onAttachedToWindow()V
    .locals 0

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->x()V

    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->y()V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 0

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->z()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz v1, :cond_0

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->e0:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void

    :cond_1
    invoke-virtual {v0, p1}, Landroidx/picker/widget/e1;->A(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public final onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {v0, p1}, Landroidx/picker/widget/e1;->B(Z)V

    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V

    return-void
.end method

.method public final onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {v0, p1}, Landroidx/picker/widget/e1;->C(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->D(Landroid/view/accessibility/AccessibilityEvent;)V

    return-void
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->E(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->F(Z)V

    return-void
.end method

.method public final onMeasure(II)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1, p2}, Landroidx/picker/widget/e1;->G(II)V

    return-void
.end method

.method public final onPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->H(Landroid/view/accessibility/AccessibilityEvent;)V

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->J(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->K(Z)V

    return-void
.end method

.method public final onWindowVisibilityChanged(I)V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    return-void
.end method

.method public final performClick()Z
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->g0:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->e0:Z

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result p0

    return p0

    :cond_1
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result p0

    if-nez p0, :cond_3

    iget-boolean p0, v0, Landroidx/picker/widget/e1;->f0:Z

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Landroidx/picker/widget/e1;->n0()V

    :cond_3
    :goto_1
    return v2
.end method

.method public final performLongClick()Z
    .locals 1

    invoke-super {p0}, Landroid/view/View;->performLongClick()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->M()V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final scrollBy(II)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p2}, Landroidx/picker/widget/e1;->Q(I)V

    return-void
.end method

.method public setCustomIntervalValue(I)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iput p1, p0, Landroidx/picker/widget/e1;->p:I

    return-void
.end method

.method public setCustomNumberPickerIdleColor(I)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->S(I)V

    return-void
.end method

.method public setCustomNumberPickerScrollColor(I)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->T(I)V

    return-void
.end method

.method public setDateUnit(I)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->U(I)V

    return-void
.end method

.method public setDisplayedValues([Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->V([Ljava/lang/String;)V

    return-void
.end method

.method public setEditTextMode(Z)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->W(Z)V

    return-void
.end method

.method public setEditTextModeEnabled(Z)V
    .locals 2

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->f0:Z

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_2

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/picker/widget/e1;->W(Z)V

    :cond_1
    iget-object v0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    iput-boolean p1, p0, Landroidx/picker/widget/e1;->f0:Z

    :cond_2
    :goto_0
    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->X(Z)V

    return-void
.end method

.method public setErrorToastMessage(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->Y(Ljava/lang/String;)V

    return-void
.end method

.method public setFormatter(Landroidx/picker/widget/s0;)V
    .locals 1

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-object v0, p0, Landroidx/picker/widget/e1;->u:Landroidx/picker/widget/s0;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iput-object p1, p0, Landroidx/picker/widget/e1;->u:Landroidx/picker/widget/s0;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    :goto_0
    return-void
.end method

.method public setMaxInputLength(I)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->a0(I)V

    return-void
.end method

.method public setMaxValue(I)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->b0(I)V

    return-void
.end method

.method public setMinValue(I)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->c0(I)V

    return-void
.end method

.method public setOnEditTextModeChangedListener(Landroidx/picker/widget/t0;)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iput-object p1, p0, Landroidx/picker/widget/e1;->t:Landroidx/picker/widget/t0;

    return-void
.end method

.method public setOnLongPressUpdateInterval(J)V
    .locals 0

    return-void
.end method

.method public setOnScrollListener(Landroidx/picker/widget/u0;)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public setOnValueChangedListener(Landroidx/picker/widget/v0;)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iput-object p1, p0, Landroidx/picker/widget/e1;->s:Landroidx/picker/widget/v0;

    return-void
.end method

.method public setPaintFlags(I)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->e0(I)V

    return-void
.end method

.method public setPickerContentDescription(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->f0(Ljava/lang/String;)V

    return-void
.end method

.method public setSkipValuesOnLongPressEnabled(Z)V
    .locals 0

    return-void
.end method

.method public setSubTextSize(F)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public setSubTextTypeface(Landroid/graphics/Typeface;)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->g0(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public setTextSize(F)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->h0(F)V

    return-void
.end method

.method public setTextTypeface(Landroid/graphics/Typeface;)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->i0(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public setValue(I)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->j0(I)V

    return-void
.end method

.method public setWrapSelectorWheel(Z)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->l0(Z)V

    return-void
.end method
