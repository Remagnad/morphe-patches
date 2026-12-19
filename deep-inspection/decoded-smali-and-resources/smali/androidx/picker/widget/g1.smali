.class public final Landroidx/picker/widget/g1;
.super Landroidx/customview/widget/b;
.source "SourceFile"


# instance fields
.field public final e:Landroid/graphics/Rect;

.field public final h:Ljava/util/Calendar;

.field public final synthetic i:Landroidx/picker/widget/j1;


# direct methods
.method public constructor <init>(Landroidx/picker/widget/j1;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Landroidx/picker/widget/g1;->i:Landroidx/picker/widget/j1;

    invoke-direct {p0, p2}, Landroidx/customview/widget/b;-><init>(Landroid/view/View;)V

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Landroidx/picker/widget/g1;->e:Landroid/graphics/Rect;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/g1;->h:Ljava/util/Calendar;

    return-void
.end method


# virtual methods
.method public final d(I)Ljava/lang/String;
    .locals 11

    iget-object v0, p0, Landroidx/picker/widget/g1;->i:Landroidx/picker/widget/j1;

    iget v1, v0, Landroidx/picker/widget/j1;->m:I

    iget v2, v0, Landroidx/picker/widget/j1;->l:I

    iget-object p0, p0, Landroidx/picker/widget/g1;->h:Ljava/util/Calendar;

    invoke-virtual {p0, v1, v2, p1}, Ljava/util/Calendar;->set(III)V

    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    const/16 p0, 0x16

    iget-object v3, v0, Landroidx/picker/widget/j1;->k:Landroid/content/Context;

    invoke-static {v3, v1, v2, p0}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object p0

    iget-boolean v1, v0, Landroidx/picker/widget/j1;->e0:Z

    if-eqz v1, :cond_5

    iget-object v1, v0, Landroidx/picker/widget/j1;->g0:Ldalvik/system/PathClassLoader;

    if-eqz v1, :cond_5

    iget p0, v0, Landroidx/picker/widget/j1;->m:I

    iget v1, v0, Landroidx/picker/widget/j1;->l:I

    iget-boolean v2, v0, Landroidx/picker/widget/j1;->f0:Z

    const/16 v3, 0xb

    const/4 v4, 0x0

    if-gtz p1, :cond_1

    xor-int/lit8 v2, v2, 0x1

    sub-int/2addr v1, v2

    iget-boolean v2, v0, Landroidx/picker/widget/j1;->k0:Z

    if-gez v1, :cond_0

    add-int/lit8 p0, p0, -0x1

    move v1, v3

    :cond_0
    invoke-virtual {v0, v1, p0, v2}, Landroidx/picker/widget/j1;->e(IIZ)I

    move-result v3

    add-int/2addr p1, v3

    goto :goto_0

    :cond_1
    iget v5, v0, Landroidx/picker/widget/j1;->M:I

    if-le p1, v5, :cond_3

    iget-boolean v2, v0, Landroidx/picker/widget/j1;->l0:Z

    xor-int/lit8 v6, v2, 0x1

    add-int/2addr v1, v6

    if-le v1, v3, :cond_2

    add-int/lit8 p0, p0, 0x1

    move v1, v4

    :cond_2
    sub-int/2addr p1, v5

    :cond_3
    :goto_0
    move v7, p0

    move v9, p1

    move v8, v1

    move v10, v2

    iget-object v5, v0, Landroidx/picker/widget/j1;->g0:Ldalvik/system/PathClassLoader;

    const/4 v6, 0x0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v5 .. v10}, Lk9/c;->p(Ldalvik/system/PathClassLoader;Ljava/lang/Object;IIIZ)V

    iget-object p0, v0, Landroidx/picker/widget/j1;->g0:Ldalvik/system/PathClassLoader;

    const/4 p1, 0x0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, p1}, Lk9/c;->g0(Ldalvik/system/PathClassLoader;Ljava/lang/Object;)I

    move-result p0

    iget-object p1, v0, Landroidx/picker/widget/j1;->g0:Ldalvik/system/PathClassLoader;

    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Lk9/c;->V(Ldalvik/system/PathClassLoader;Ljava/lang/Object;)I

    move-result p1

    iget-object v1, v0, Landroidx/picker/widget/j1;->g0:Ldalvik/system/PathClassLoader;

    const/4 v2, 0x0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Lk9/c;->A(Ldalvik/system/PathClassLoader;Ljava/lang/Object;)I

    move-result v1

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual {v2, p0, p1, v1}, Ljava/util/Calendar;->set(III)V

    iget-object p0, v0, Landroidx/picker/widget/j1;->g0:Ldalvik/system/PathClassLoader;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Class;

    const-class v3, Ljava/util/Calendar;

    aput-object v3, v1, v4

    const-class v3, Landroid/content/Context;

    const/4 v5, 0x1

    aput-object v3, v1, v5

    const-string v3, "com.android.calendar.event.widget.datetimepicker.LunarDateUtils"

    const-string v6, "buildLunarDateString"

    invoke-static {p0, v3, v6, v1}, Ltm/a;->G(Ldalvik/system/PathClassLoader;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 v1, 0x0

    if-eqz p0, :cond_4

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v4

    aput-object p1, v0, v5

    invoke-static {v1, p0, v0}, Lk9/c;->m0(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_4

    check-cast p0, Ljava/lang/String;

    goto :goto_1

    :cond_4
    move-object p0, v1

    :cond_5
    :goto_1
    return-object p0
.end method

.method public final e(II)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0, p1}, Landroidx/picker/widget/g1;->d(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2}, Landroidx/picker/widget/g1;->d(I)Ljava/lang/String;

    move-result-object p2

    iget-object p0, p0, Landroidx/picker/widget/g1;->i:Landroidx/picker/widget/j1;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f130314

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getVirtualViewAt(FF)I
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/g1;->i:Landroidx/picker/widget/j1;

    invoke-virtual {p0, p1, p2}, Landroidx/picker/widget/j1;->c(FF)I

    move-result p1

    iget-boolean p2, p0, Landroidx/picker/widget/j1;->i0:Z

    if-eqz p2, :cond_0

    iget p2, p0, Landroidx/picker/widget/j1;->N:I

    if-lt p1, p2, :cond_1

    :cond_0
    iget-boolean p2, p0, Landroidx/picker/widget/j1;->j0:Z

    if-eqz p2, :cond_2

    iget p2, p0, Landroidx/picker/widget/j1;->O:I

    if-le p1, p2, :cond_2

    :cond_1
    const/high16 p0, -0x80000000

    return p0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Landroidx/picker/widget/j1;->b()I

    move-result p2

    add-int/2addr p2, p1

    iget p0, p0, Landroidx/picker/widget/j1;->G:I

    const/4 p1, 0x3

    if-ne p0, p1, :cond_3

    add-int/lit8 p2, p2, 0x6

    rem-int/lit8 p0, p2, 0x7

    sub-int/2addr p2, p0

    :cond_3
    return p2
.end method

.method public final getVisibleVirtualViews(Ljava/util/List;)V
    .locals 5

    iget-object p0, p0, Landroidx/picker/widget/g1;->i:Landroidx/picker/widget/j1;

    invoke-virtual {p0}, Landroidx/picker/widget/j1;->b()I

    move-result v0

    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x2a

    if-gt v1, v2, :cond_4

    sub-int v2, v1, v0

    iget v3, p0, Landroidx/picker/widget/j1;->G:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_0

    rem-int/lit8 v3, v1, 0x7

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    iget-boolean v3, p0, Landroidx/picker/widget/j1;->i0:Z

    if-eqz v3, :cond_1

    iget v3, p0, Landroidx/picker/widget/j1;->N:I

    if-lt v2, v3, :cond_3

    :cond_1
    iget-boolean v3, p0, Landroidx/picker/widget/j1;->j0:Z

    if-eqz v3, :cond_2

    iget v3, p0, Landroidx/picker/widget/j1;->O:I

    if-le v2, v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v3, p1

    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public final onPerformActionForVirtualView(IILandroid/os/Bundle;)Z
    .locals 6

    const/16 p3, 0x10

    const/4 v0, 0x0

    if-ne p2, p3, :cond_a

    iget-object p0, p0, Landroidx/picker/widget/g1;->i:Landroidx/picker/widget/j1;

    invoke-virtual {p0}, Landroidx/picker/widget/j1;->b()I

    move-result p2

    sub-int/2addr p1, p2

    iget-boolean p2, p0, Landroidx/picker/widget/j1;->i0:Z

    const/4 p3, 0x1

    if-eqz p2, :cond_0

    iget p2, p0, Landroidx/picker/widget/j1;->N:I

    if-lt p1, p2, :cond_1

    :cond_0
    iget-boolean p2, p0, Landroidx/picker/widget/j1;->j0:Z

    if-eqz p2, :cond_2

    iget p2, p0, Landroidx/picker/widget/j1;->O:I

    if-le p1, p2, :cond_2

    :cond_1
    return p3

    :cond_2
    const/16 p2, 0xb

    const/4 v1, 0x2

    const/4 v2, 0x5

    if-gtz p1, :cond_5

    iget-boolean v0, p0, Landroidx/picker/widget/j1;->e0:Z

    if-eqz v0, :cond_4

    iget v0, p0, Landroidx/picker/widget/j1;->l:I

    iget-boolean v1, p0, Landroidx/picker/widget/j1;->f0:Z

    xor-int/lit8 v2, v1, 0x1

    sub-int/2addr v0, v2

    if-gez v0, :cond_3

    iget v2, p0, Landroidx/picker/widget/j1;->m:I

    sub-int/2addr v2, p3

    invoke-virtual {p0, p2, v2, v1}, Landroidx/picker/widget/j1;->e(IIZ)I

    move-result p2

    iget v1, p0, Landroidx/picker/widget/j1;->m:I

    sub-int/2addr v1, p3

    add-int/2addr p2, p1

    invoke-virtual {p0, v1, v0, p2, p3}, Landroidx/picker/widget/j1;->j(IIIZ)V

    goto/16 :goto_0

    :cond_3
    iget p2, p0, Landroidx/picker/widget/j1;->m:I

    invoke-virtual {p0, v0, p2, v1}, Landroidx/picker/widget/j1;->e(IIZ)I

    move-result p2

    iget v1, p0, Landroidx/picker/widget/j1;->m:I

    add-int/2addr p2, p1

    invoke-virtual {p0, v1, v0, p2, p3}, Landroidx/picker/widget/j1;->j(IIIZ)V

    goto/16 :goto_0

    :cond_4
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/Calendar;->clear()V

    iget v0, p0, Landroidx/picker/widget/j1;->m:I

    iget v3, p0, Landroidx/picker/widget/j1;->l:I

    invoke-virtual {p2, v0, v3, p3}, Ljava/util/Calendar;->set(III)V

    sub-int/2addr p1, p3

    invoke-virtual {p2, v2, p1}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {p2, p3}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p2, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p2, v2}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p0, p1, v0, p2, p3}, Landroidx/picker/widget/j1;->j(IIIZ)V

    goto :goto_0

    :cond_5
    iget v3, p0, Landroidx/picker/widget/j1;->M:I

    if-le p1, v3, :cond_8

    iget-boolean v4, p0, Landroidx/picker/widget/j1;->e0:Z

    if-eqz v4, :cond_7

    iget v1, p0, Landroidx/picker/widget/j1;->l:I

    add-int/2addr v1, p3

    if-le v1, p2, :cond_6

    iget p2, p0, Landroidx/picker/widget/j1;->m:I

    add-int/2addr p2, p3

    sub-int/2addr p1, v3

    invoke-virtual {p0, p2, v0, p1, v0}, Landroidx/picker/widget/j1;->j(IIIZ)V

    goto :goto_0

    :cond_6
    iget p2, p0, Landroidx/picker/widget/j1;->m:I

    sub-int/2addr p1, v3

    invoke-virtual {p0, p2, v1, p1, v0}, Landroidx/picker/widget/j1;->j(IIIZ)V

    goto :goto_0

    :cond_7
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/Calendar;->clear()V

    iget v3, p0, Landroidx/picker/widget/j1;->m:I

    iget v4, p0, Landroidx/picker/widget/j1;->l:I

    iget v5, p0, Landroidx/picker/widget/j1;->M:I

    invoke-virtual {p2, v3, v4, v5}, Ljava/util/Calendar;->set(III)V

    iget v3, p0, Landroidx/picker/widget/j1;->M:I

    sub-int/2addr p1, v3

    invoke-virtual {p2, v2, p1}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {p2, p3}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p2, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {p2, v2}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-virtual {p0, p1, v1, p2, v0}, Landroidx/picker/widget/j1;->j(IIIZ)V

    goto :goto_0

    :cond_8
    iget p2, p0, Landroidx/picker/widget/j1;->m:I

    iget v1, p0, Landroidx/picker/widget/j1;->l:I

    iget-object v2, p0, Landroidx/picker/widget/j1;->c0:Landroidx/picker/widget/h1;

    if-eqz v2, :cond_9

    invoke-virtual {p0, v0}, Landroid/view/View;->playSoundEffect(I)V

    iget-object v0, p0, Landroidx/picker/widget/j1;->c0:Landroidx/picker/widget/h1;

    check-cast v0, Landroidx/picker/widget/SeslDatePicker;

    invoke-virtual {v0, p0, p2, v1, p1}, Landroidx/picker/widget/SeslDatePicker;->k(Landroidx/picker/widget/j1;III)V

    :cond_9
    invoke-virtual {p0}, Landroidx/picker/widget/j1;->b()I

    move-result p2

    add-int/2addr p2, p1

    iget-object p0, p0, Landroidx/picker/widget/j1;->b0:Landroidx/picker/widget/g1;

    invoke-virtual {p0, p2, p3}, Landroidx/customview/widget/b;->sendEventForVirtualView(II)Z

    :goto_0
    return p3

    :cond_a
    return v0
.end method

.method public final onPopulateEventForVirtualView(ILandroid/view/accessibility/AccessibilityEvent;)V
    .locals 5

    iget-object v0, p0, Landroidx/picker/widget/g1;->i:Landroidx/picker/widget/j1;

    invoke-virtual {v0}, Landroidx/picker/widget/j1;->b()I

    move-result v1

    sub-int/2addr p1, v1

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v1

    const v2, 0x8000

    if-ne v1, v2, :cond_0

    iput p1, v0, Landroidx/picker/widget/j1;->m0:I

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroidx/picker/widget/j1;->n0:Z

    :cond_0
    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v1

    const/4 v2, -0x1

    const/high16 v3, 0x10000

    const/4 v4, 0x1

    if-ne v1, v3, :cond_1

    iput v2, v0, Landroidx/picker/widget/j1;->m0:I

    iput-boolean v4, v0, Landroidx/picker/widget/j1;->n0:Z

    :cond_1
    iget v1, v0, Landroidx/picker/widget/j1;->G:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_3

    iget v1, v0, Landroidx/picker/widget/j1;->H:I

    iget v0, v0, Landroidx/picker/widget/j1;->K:I

    add-int/2addr v0, v2

    sub-int/2addr v1, v0

    add-int/2addr v1, v2

    add-int/2addr v1, p1

    const/4 v0, 0x7

    rem-int/2addr v1, v0

    if-nez v1, :cond_2

    move v1, v0

    :cond_2
    sub-int v2, p1, v1

    add-int/2addr v2, v4

    sub-int/2addr v0, v1

    add-int/2addr v0, p1

    invoke-virtual {p0, v2, v0}, Landroidx/picker/widget/g1;->e(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/accessibility/AccessibilityRecord;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0, p1}, Landroidx/picker/widget/g1;->d(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/accessibility/AccessibilityRecord;->setContentDescription(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public final onPopulateNodeForVirtualView(ILz0/g;)V
    .locals 8

    iget-object v0, p0, Landroidx/picker/widget/g1;->i:Landroidx/picker/widget/j1;

    invoke-virtual {v0}, Landroidx/picker/widget/j1;->b()I

    move-result v1

    sub-int/2addr p1, v1

    iget-object v1, v0, Landroidx/picker/widget/j1;->k:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, -0x40800000    # -1.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iget v2, v0, Landroidx/picker/widget/j1;->n:I

    iget v3, v0, Landroidx/picker/widget/j1;->o:I

    iget v4, v0, Landroidx/picker/widget/j1;->L:I

    div-int/2addr v3, v4

    add-int/lit8 v5, p1, -0x1

    invoke-virtual {v0}, Landroidx/picker/widget/j1;->b()I

    move-result v6

    add-int/2addr v6, v5

    div-int v5, v6, v4

    rem-int/2addr v6, v4

    mul-int/2addr v5, v2

    add-int/2addr v5, v1

    iget v1, v0, Landroidx/picker/widget/j1;->G:I

    const/4 v4, 0x3

    iget-object v7, p0, Landroidx/picker/widget/g1;->e:Landroid/graphics/Rect;

    if-ne v1, v4, :cond_0

    iget v1, v0, Landroidx/picker/widget/j1;->o:I

    add-int/2addr v2, v5

    const/4 v3, 0x0

    invoke-virtual {v7, v3, v5, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_0
    mul-int/2addr v6, v3

    iget v1, v0, Landroidx/picker/widget/j1;->I:I

    add-int/2addr v6, v1

    add-int/2addr v3, v6

    add-int/2addr v2, v5

    invoke-virtual {v7, v6, v5, v3, v2}, Landroid/graphics/Rect;->set(IIII)V

    :goto_0
    iget v1, v0, Landroidx/picker/widget/j1;->G:I

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne v1, v4, :cond_2

    iget v1, v0, Landroidx/picker/widget/j1;->H:I

    iget v4, v0, Landroidx/picker/widget/j1;->K:I

    add-int/2addr v4, v2

    sub-int/2addr v1, v4

    add-int/2addr v1, v2

    add-int/2addr v1, p1

    const/4 v4, 0x7

    rem-int/2addr v1, v4

    if-nez v1, :cond_1

    move v1, v4

    :cond_1
    sub-int v5, p1, v1

    add-int/2addr v5, v3

    sub-int/2addr v4, v1

    add-int/2addr v4, p1

    invoke-virtual {p0, v5, v4}, Landroidx/picker/widget/g1;->e(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lz0/g;->k(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p0, p1}, Landroidx/picker/widget/g1;->d(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lz0/g;->k(Ljava/lang/CharSequence;)V

    :goto_1
    invoke-virtual {p2, v7}, Lz0/g;->f(Landroid/graphics/Rect;)V

    const/16 p0, 0x10

    invoke-virtual {p2, p0}, Lz0/g;->a(I)V

    iget p0, v0, Landroidx/picker/widget/j1;->J:I

    if-eq p0, v2, :cond_3

    if-ne p1, p0, :cond_3

    const/4 p0, 0x4

    invoke-virtual {p2, p0}, Lz0/g;->a(I)V

    invoke-virtual {p2, v3}, Lz0/g;->i(Z)V

    invoke-virtual {p2, v3}, Lz0/g;->g(Z)V

    iget-object p0, p2, Lz0/g;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    :cond_3
    return-void
.end method
