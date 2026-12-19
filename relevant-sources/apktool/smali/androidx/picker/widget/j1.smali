.class public final Landroidx/picker/widget/j1;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final A:I

.field public final B:I

.field public final C:I

.field public final D:I

.field public final E:I

.field public final F:[I

.field public G:I

.field public H:I

.field public final I:I

.field public J:I

.field public K:I

.field public final L:I

.field public M:I

.field public N:I

.field public O:I

.field public P:Z

.field public Q:Landroid/graphics/Paint;

.field public R:Landroid/graphics/Paint;

.field public S:Landroid/graphics/Paint;

.field public T:Landroid/graphics/Paint;

.field public final U:Ljava/util/Calendar;

.field public V:Ljava/util/Calendar;

.field public W:Ljava/util/Calendar;

.field public final a0:Ljava/util/Calendar;

.field public final b0:Landroidx/picker/widget/g1;

.field public c0:Landroidx/picker/widget/h1;

.field public final d0:Z

.field public final e:I

.field public e0:Z

.field public f0:Z

.field public g0:Ldalvik/system/PathClassLoader;

.field public final h:I

.field public h0:Landroidx/picker/widget/i1;

.field public final i:I

.field public i0:Z

.field public j:Z

.field public j0:Z

.field public final k:Landroid/content/Context;

.field public k0:Z

.field public l:I

.field public l0:Z

.field public m:I

.field public m0:I

.field public n:I

.field public n0:Z

.field public o:I

.field public p:I

.field public q:I

.field public final r:I

.field public s:I

.field public t:I

.field public u:I

.field public v:I

.field public w:I

.field public x:I

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v1, 0x7

    new-array v2, v1, [I

    iput-object v2, p0, Landroidx/picker/widget/j1;->F:[I

    const/4 v2, 0x0

    iput v2, p0, Landroidx/picker/widget/j1;->G:I

    iput v2, p0, Landroidx/picker/widget/j1;->H:I

    iput v2, p0, Landroidx/picker/widget/j1;->I:I

    const/4 v3, -0x1

    iput v3, p0, Landroidx/picker/widget/j1;->J:I

    const/4 v4, 0x1

    iput v4, p0, Landroidx/picker/widget/j1;->K:I

    iput v1, p0, Landroidx/picker/widget/j1;->L:I

    iput v1, p0, Landroidx/picker/widget/j1;->M:I

    iput v4, p0, Landroidx/picker/widget/j1;->N:I

    const/16 v1, 0x1f

    iput v1, p0, Landroidx/picker/widget/j1;->O:I

    iput-boolean v2, p0, Landroidx/picker/widget/j1;->P:Z

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    iput-object v1, p0, Landroidx/picker/widget/j1;->U:Ljava/util/Calendar;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    iput-object v1, p0, Landroidx/picker/widget/j1;->V:Ljava/util/Calendar;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    iput-object v1, p0, Landroidx/picker/widget/j1;->W:Ljava/util/Calendar;

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    iput-object v1, p0, Landroidx/picker/widget/j1;->a0:Ljava/util/Calendar;

    iput-boolean v2, p0, Landroidx/picker/widget/j1;->e0:Z

    iput-boolean v2, p0, Landroidx/picker/widget/j1;->f0:Z

    iput-object v0, p0, Landroidx/picker/widget/j1;->g0:Ldalvik/system/PathClassLoader;

    iput-boolean v2, p0, Landroidx/picker/widget/j1;->i0:Z

    iput-boolean v2, p0, Landroidx/picker/widget/j1;->j0:Z

    iput-boolean v2, p0, Landroidx/picker/widget/j1;->k0:Z

    iput-boolean v2, p0, Landroidx/picker/widget/j1;->l0:Z

    iput v3, p0, Landroidx/picker/widget/j1;->m0:I

    iput-boolean v2, p0, Landroidx/picker/widget/j1;->n0:Z

    iput-object p1, p0, Landroidx/picker/widget/j1;->k:Landroid/content/Context;

    invoke-static {}, Landroidx/picker/widget/j1;->i()Z

    move-result v1

    iput-boolean v1, p0, Landroidx/picker/widget/j1;->j:Z

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-instance v3, Landroid/util/TypedValue;

    invoke-direct {v3}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v5

    const v6, 0x7f04012d

    invoke-virtual {v5, v6, v3, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v5, v3, Landroid/util/TypedValue;->resourceId:I

    if-eqz v5, :cond_0

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    iput v3, p0, Landroidx/picker/widget/j1;->D:I

    goto :goto_0

    :cond_0
    iget v3, v3, Landroid/util/TypedValue;->data:I

    iput v3, p0, Landroidx/picker/widget/j1;->D:I

    :goto_0
    const v3, 0x7f060468

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    iput v3, p0, Landroidx/picker/widget/j1;->B:I

    const v3, 0x7f060464

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    iput v3, p0, Landroidx/picker/widget/j1;->C:I

    sget-object v3, Ls1/a;->a:[I

    const v5, 0x101035c

    invoke-virtual {p1, v0, v3, v5, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    const v2, 0x7f060461

    :try_start_0
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    const/4 v3, 0x5

    invoke-virtual {v0, v3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    iput v2, p0, Landroidx/picker/widget/j1;->A:I

    const v2, 0x7f060467

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    const/16 v3, 0x9

    invoke-virtual {v0, v3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    iput v2, p0, Landroidx/picker/widget/j1;->E:I

    const v2, 0x7f0b00ef

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-virtual {v0, v3, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v2

    iput v2, p0, Landroidx/picker/widget/j1;->e:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    const v0, 0x7f0707ee

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/j1;->n:I

    const v0, 0x7f0707f8

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/j1;->q:I

    const v0, 0x7f0707f9

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/j1;->r:I

    const v0, 0x7f0707ef

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/j1;->p:I

    const v0, 0x7f0707ed

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/j1;->o:I

    const v0, 0x7f0707ec

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/j1;->I:I

    new-instance v0, Landroidx/picker/widget/g1;

    invoke-direct {v0, p0, p0}, Landroidx/picker/widget/g1;-><init>(Landroidx/picker/widget/j1;Landroid/view/View;)V

    iput-object v0, p0, Landroidx/picker/widget/j1;->b0:Landroidx/picker/widget/g1;

    invoke-static {p0, v0}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    invoke-virtual {p0, v4}, Landroid/view/View;->setImportantForAccessibility(I)V

    iput-boolean v4, p0, Landroidx/picker/widget/j1;->d0:Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "current_sec_active_themepackage"

    invoke-static {p1, v0}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f0b00f0

    if-eqz p1, :cond_1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Landroidx/picker/widget/j1;->e:I

    :cond_1
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Landroidx/picker/widget/j1;->h:I

    const p1, 0x7f0b00ea

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Landroidx/picker/widget/j1;->i:I

    invoke-virtual {p0}, Landroidx/picker/widget/j1;->f()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    throw p0
.end method

.method public static d(II)I
    .locals 2

    packed-switch p0, :pswitch_data_0

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid Month"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_0
    const/16 p0, 0x1e

    return p0

    :pswitch_1
    rem-int/lit8 p0, p1, 0x4

    const/16 v0, 0x1c

    if-nez p0, :cond_2

    rem-int/lit8 p0, p1, 0x64

    const/16 v1, 0x1d

    if-nez p0, :cond_1

    rem-int/lit16 p1, p1, 0x190

    if-nez p1, :cond_0

    return v1

    :cond_0
    return v0

    :cond_1
    return v1

    :cond_2
    return v0

    :pswitch_2
    const/16 p0, 0x1f

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public static i()Z
    .locals 4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ur"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    :cond_0
    invoke-virtual {v0, v0}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->getDirectionality(C)B

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    :cond_1
    move v2, v1

    :cond_2
    return v2
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object p0, p0, Landroidx/picker/widget/j1;->b0:Landroidx/picker/widget/g1;

    invoke-virtual {p0}, Landroidx/customview/widget/b;->getFocusedVirtualView()I

    move-result v0

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_0

    iget-object v1, p0, Landroidx/picker/widget/g1;->i:Landroidx/picker/widget/j1;

    invoke-virtual {p0, v1}, Landroidx/customview/widget/b;->getAccessibilityNodeProvider(Landroid/view/View;)Lz0/k;

    move-result-object p0

    const/16 v1, 0x80

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lz0/k;->c(IILandroid/os/Bundle;)Z

    :cond_0
    return-void
.end method

.method public final b()I
    .locals 2

    iget v0, p0, Landroidx/picker/widget/j1;->H:I

    iget v1, p0, Landroidx/picker/widget/j1;->K:I

    if-ge v0, v1, :cond_0

    iget p0, p0, Landroidx/picker/widget/j1;->L:I

    add-int/2addr v0, p0

    :cond_0
    sub-int/2addr v0, v1

    return v0
.end method

.method public final c(FF)I
    .locals 3

    iget-boolean v0, p0, Landroidx/picker/widget/j1;->j:Z

    if-eqz v0, :cond_0

    iget v0, p0, Landroidx/picker/widget/j1;->o:I

    int-to-float v0, v0

    sub-float p1, v0, p1

    :cond_0
    iget v0, p0, Landroidx/picker/widget/j1;->I:I

    int-to-float v1, v0

    cmpg-float v2, p1, v1

    if-ltz v2, :cond_2

    iget v2, p0, Landroidx/picker/widget/j1;->o:I

    add-int/2addr v0, v2

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    float-to-int p2, p2

    iget v0, p0, Landroidx/picker/widget/j1;->n:I

    div-int/2addr p2, v0

    sub-float/2addr p1, v1

    iget v0, p0, Landroidx/picker/widget/j1;->L:I

    int-to-float v1, v0

    mul-float/2addr p1, v1

    int-to-float v1, v2

    div-float/2addr p1, v1

    float-to-int p1, p1

    invoke-virtual {p0}, Landroidx/picker/widget/j1;->b()I

    move-result p0

    sub-int/2addr p1, p0

    add-int/lit8 p1, p1, 0x1

    mul-int/2addr p2, v0

    add-int/2addr p2, p1

    return p2

    :cond_2
    :goto_0
    const/4 p0, -0x1

    return p0
.end method

.method public final dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/j1;->b0:Landroidx/picker/widget/g1;

    invoke-virtual {v0, p1}, Landroidx/customview/widget/b;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/view/View;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final e(IIZ)I
    .locals 0

    invoke-static {p1, p2}, Landroidx/picker/widget/j1;->d(II)I

    move-result p0

    const-string p1, "SeslSimpleMonthView"

    const-string p2, "getDaysInMonthLunar, mSolarLunarConverter is null"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public final f()V
    .locals 9

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v0, p0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    iget v2, p0, Landroidx/picker/widget/j1;->D:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, p0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    iget v2, p0, Landroidx/picker/widget/j1;->r:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    iget-object v0, p0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v0, Landroid/graphics/Paint;

    iget-object v2, p0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v0, p0, Landroidx/picker/widget/j1;->T:Landroid/graphics/Paint;

    iget v2, p0, Landroidx/picker/widget/j1;->A:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Landroidx/picker/widget/j1;->T:Landroid/graphics/Paint;

    iget v2, p0, Landroidx/picker/widget/j1;->i:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v0, p0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    iget v2, p0, Landroidx/picker/widget/j1;->p:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v2, "sec"

    const-string v3, "sec-roboto-light"

    const/4 v4, 0x0

    const/16 v5, 0x22

    if-lt v0, v5, :cond_0

    invoke-static {v2, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    iget-object v7, p0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    const/16 v8, 0x190

    invoke-static {v6, v8, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    iget-object v6, p0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :goto_0
    iget-object v6, p0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v6, p0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v6, p0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    new-instance v6, Landroid/graphics/Paint;

    iget-object v7, p0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    invoke-direct {v6, v7}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v6, p0, Landroidx/picker/widget/j1;->R:Landroid/graphics/Paint;

    if-lt v0, v5, :cond_1

    invoke-static {v2, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iget-object p0, p0, Landroidx/picker/widget/j1;->R:Landroid/graphics/Paint;

    const/16 v1, 0x258

    invoke-static {v0, v1, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    goto :goto_1

    :cond_1
    invoke-static {v3, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v6, p0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :goto_1
    return-void
.end method

.method public final g()Z
    .locals 7

    iget-boolean v0, p0, Landroidx/picker/widget/j1;->e0:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    iget v0, p0, Landroidx/picker/widget/j1;->l:I

    int-to-float v0, v0

    iget v3, p0, Landroidx/picker/widget/j1;->x:I

    int-to-float v3, v3

    iget-boolean v4, p0, Landroidx/picker/widget/j1;->f0:Z

    const/high16 v5, 0x3f000000    # 0.5f

    if-eqz v4, :cond_0

    add-float/2addr v0, v5

    :cond_0
    iget v4, p0, Landroidx/picker/widget/j1;->z:I

    if-ne v4, v2, :cond_1

    add-float/2addr v3, v5

    :cond_1
    sub-float/2addr v3, v0

    iget v0, p0, Landroidx/picker/widget/j1;->m:I

    iget v4, p0, Landroidx/picker/widget/j1;->w:I

    const/high16 v5, 0x3f800000    # 1.0f

    if-ne v0, v4, :cond_2

    cmpg-float v6, v3, v5

    if-ltz v6, :cond_3

    cmpl-float v6, v3, v5

    if-nez v6, :cond_2

    iget-boolean v6, p0, Landroidx/picker/widget/j1;->l0:Z

    if-eqz v6, :cond_3

    :cond_2
    sub-int/2addr v4, v2

    if-ne v0, v4, :cond_4

    const/high16 v0, 0x41400000    # 12.0f

    add-float/2addr v3, v0

    cmpg-float v0, v3, v5

    if-ltz v0, :cond_3

    cmpl-float v0, v3, v5

    if-nez v0, :cond_4

    iget-boolean p0, p0, Landroidx/picker/widget/j1;->l0:Z

    if-nez p0, :cond_4

    :cond_3
    move v1, v2

    :cond_4
    return v1

    :cond_5
    iget v0, p0, Landroidx/picker/widget/j1;->m:I

    iget v3, p0, Landroidx/picker/widget/j1;->w:I

    if-ne v0, v3, :cond_6

    iget v4, p0, Landroidx/picker/widget/j1;->l:I

    iget v5, p0, Landroidx/picker/widget/j1;->x:I

    sub-int/2addr v5, v2

    if-eq v4, v5, :cond_7

    :cond_6
    sub-int/2addr v3, v2

    if-ne v0, v3, :cond_8

    iget v0, p0, Landroidx/picker/widget/j1;->l:I

    const/16 v3, 0xb

    if-ne v0, v3, :cond_8

    iget p0, p0, Landroidx/picker/widget/j1;->x:I

    if-nez p0, :cond_8

    :cond_7
    move v1, v2

    :cond_8
    return v1
.end method

.method public final h()Z
    .locals 7

    iget-boolean v0, p0, Landroidx/picker/widget/j1;->e0:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    iget v0, p0, Landroidx/picker/widget/j1;->l:I

    int-to-float v0, v0

    iget v3, p0, Landroidx/picker/widget/j1;->t:I

    int-to-float v3, v3

    iget-boolean v4, p0, Landroidx/picker/widget/j1;->f0:Z

    const/high16 v5, 0x3f000000    # 0.5f

    if-eqz v4, :cond_0

    add-float/2addr v0, v5

    :cond_0
    iget v4, p0, Landroidx/picker/widget/j1;->v:I

    if-ne v4, v2, :cond_1

    add-float/2addr v3, v5

    :cond_1
    sub-float/2addr v0, v3

    iget v3, p0, Landroidx/picker/widget/j1;->m:I

    iget v4, p0, Landroidx/picker/widget/j1;->s:I

    const/high16 v5, 0x3f800000    # 1.0f

    if-ne v3, v4, :cond_2

    cmpg-float v6, v0, v5

    if-ltz v6, :cond_3

    cmpl-float v6, v0, v5

    if-nez v6, :cond_2

    iget-boolean v6, p0, Landroidx/picker/widget/j1;->k0:Z

    if-eqz v6, :cond_3

    :cond_2
    add-int/2addr v4, v2

    if-ne v3, v4, :cond_4

    const/high16 v3, 0x41400000    # 12.0f

    add-float/2addr v0, v3

    cmpg-float v3, v0, v5

    if-ltz v3, :cond_3

    cmpl-float v0, v0, v5

    if-nez v0, :cond_4

    iget-boolean p0, p0, Landroidx/picker/widget/j1;->k0:Z

    if-nez p0, :cond_4

    :cond_3
    move v1, v2

    :cond_4
    return v1

    :cond_5
    iget v0, p0, Landroidx/picker/widget/j1;->m:I

    iget v3, p0, Landroidx/picker/widget/j1;->s:I

    if-ne v0, v3, :cond_6

    iget v4, p0, Landroidx/picker/widget/j1;->l:I

    iget v5, p0, Landroidx/picker/widget/j1;->t:I

    add-int/2addr v5, v2

    if-eq v4, v5, :cond_7

    :cond_6
    add-int/2addr v3, v2

    if-ne v0, v3, :cond_8

    iget v0, p0, Landroidx/picker/widget/j1;->l:I

    if-nez v0, :cond_8

    iget p0, p0, Landroidx/picker/widget/j1;->t:I

    const/16 v0, 0xb

    if-ne p0, v0, :cond_8

    :cond_7
    move v1, v2

    :cond_8
    return v1
.end method

.method public final j(IIIZ)V
    .locals 6

    iget-boolean v0, p0, Landroidx/picker/widget/j1;->e0:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Landroidx/picker/widget/j1;->a0:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->clear()V

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/Calendar;->set(III)V

    if-eqz p4, :cond_0

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p4

    invoke-virtual {p4}, Ljava/util/Calendar;->clear()V

    iget-object v2, p0, Landroidx/picker/widget/j1;->V:Ljava/util/Calendar;

    invoke-virtual {v2, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    iget-object v3, p0, Landroidx/picker/widget/j1;->V:Ljava/util/Calendar;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    iget-object v4, p0, Landroidx/picker/widget/j1;->V:Ljava/util/Calendar;

    const/4 v5, 0x5

    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {p4, v2, v3, v4}, Ljava/util/Calendar;->set(III)V

    invoke-virtual {v0, p4}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    return-void

    :cond_0
    iget-object p4, p0, Landroidx/picker/widget/j1;->W:Ljava/util/Calendar;

    invoke-virtual {v0, p4}, Ljava/util/Calendar;->after(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    return-void

    :cond_1
    iget-object p4, p0, Landroidx/picker/widget/j1;->h0:Landroidx/picker/widget/i1;

    if-eqz p4, :cond_3

    const/4 p4, 0x0

    invoke-virtual {p0, p4}, Landroid/view/View;->playSoundEffect(I)V

    iget-object p4, p0, Landroidx/picker/widget/j1;->h0:Landroidx/picker/widget/i1;

    check-cast p4, Landroidx/picker/widget/SeslDatePicker;

    iput-boolean v1, p4, Landroidx/picker/widget/SeslDatePicker;->j:Z

    invoke-virtual {p4}, Landroidx/picker/widget/SeslDatePicker;->getMinYear()I

    move-result v0

    sub-int v0, p1, v0

    mul-int/lit8 v0, v0, 0xc

    invoke-virtual {p4}, Landroidx/picker/widget/SeslDatePicker;->getMinMonth()I

    move-result v2

    sub-int v2, p2, v2

    add-int/2addr v2, v0

    iget-object v0, p4, Landroidx/picker/widget/SeslDatePicker;->T:Landroidx/picker/widget/h0;

    iget-object v0, v0, Landroidx/picker/widget/h0;->c:Landroid/util/SparseArray;

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/picker/widget/j1;

    if-nez v0, :cond_2

    move v2, v1

    goto :goto_0

    :cond_2
    iget v2, v0, Landroidx/picker/widget/j1;->H:I

    iget v0, v0, Landroidx/picker/widget/j1;->K:I

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v2, v0

    :goto_0
    iput v2, p4, Landroidx/picker/widget/SeslDatePicker;->D:I

    invoke-virtual {p4, p0, p1, p2, p3}, Landroidx/picker/widget/SeslDatePicker;->k(Landroidx/picker/widget/j1;III)V

    invoke-virtual {p4, v1}, Landroidx/picker/widget/SeslDatePicker;->n(Z)V

    :cond_3
    iget-object p0, p0, Landroidx/picker/widget/j1;->b0:Landroidx/picker/widget/g1;

    invoke-virtual {p0, p3, v1}, Landroidx/customview/widget/b;->sendEventForVirtualView(II)Z

    return-void
.end method

.method public final k(IIIIIILjava/util/Calendar;Ljava/util/Calendar;IIIIIIIII)V
    .locals 10

    move-object v0, p0

    move v1, p2

    move v2, p4

    move-object/from16 v3, p7

    move-object/from16 v4, p8

    move/from16 v5, p17

    iput v5, v0, Landroidx/picker/widget/j1;->G:I

    iget v5, v0, Landroidx/picker/widget/j1;->n:I

    const/16 v6, 0xa

    if-ge v5, v6, :cond_0

    iput v6, v0, Landroidx/picker/widget/j1;->n:I

    :cond_0
    move v5, p1

    iput v5, v0, Landroidx/picker/widget/j1;->J:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ltz v1, :cond_1

    const/16 v7, 0xb

    if-gt v1, v7, :cond_1

    move v7, v6

    goto :goto_0

    :cond_1
    move v7, v5

    :goto_0
    if-eqz v7, :cond_2

    iput v1, v0, Landroidx/picker/widget/j1;->l:I

    :cond_2
    move v1, p3

    iput v1, v0, Landroidx/picker/widget/j1;->m:I

    iget-object v1, v0, Landroidx/picker/widget/j1;->U:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->clear()V

    iget v7, v0, Landroidx/picker/widget/j1;->l:I

    const/4 v8, 0x2

    invoke-virtual {v1, v8, v7}, Ljava/util/Calendar;->set(II)V

    iget v7, v0, Landroidx/picker/widget/j1;->m:I

    invoke-virtual {v1, v6, v7}, Ljava/util/Calendar;->set(II)V

    const/4 v7, 0x5

    invoke-virtual {v1, v7, v6}, Ljava/util/Calendar;->set(II)V

    iput-object v3, v0, Landroidx/picker/widget/j1;->V:Ljava/util/Calendar;

    iput-object v4, v0, Landroidx/picker/widget/j1;->W:Ljava/util/Calendar;

    iget-boolean v7, v0, Landroidx/picker/widget/j1;->e0:Z

    const/4 v7, 0x7

    invoke-virtual {v1, v7}, Ljava/util/Calendar;->get(I)I

    move-result v8

    iput v8, v0, Landroidx/picker/widget/j1;->H:I

    iget v8, v0, Landroidx/picker/widget/j1;->l:I

    iget v9, v0, Landroidx/picker/widget/j1;->m:I

    invoke-static {v8, v9}, Landroidx/picker/widget/j1;->d(II)I

    move-result v8

    iput v8, v0, Landroidx/picker/widget/j1;->M:I

    if-lt v2, v6, :cond_3

    if-gt v2, v7, :cond_3

    move v5, v6

    :cond_3
    if-eqz v5, :cond_4

    iput v2, v0, Landroidx/picker/widget/j1;->K:I

    goto :goto_1

    :cond_4
    invoke-virtual {v1}, Ljava/util/Calendar;->getFirstDayOfWeek()I

    move-result v1

    iput v1, v0, Landroidx/picker/widget/j1;->K:I

    :goto_1
    iget v1, v0, Landroidx/picker/widget/j1;->l:I

    const/4 v2, 0x2

    invoke-virtual {v3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v5

    if-ne v1, v5, :cond_5

    iget v1, v0, Landroidx/picker/widget/j1;->m:I

    invoke-virtual {v3, v6}, Ljava/util/Calendar;->get(I)I

    move-result v5

    if-ne v1, v5, :cond_5

    const/4 v1, 0x5

    invoke-virtual {v3, v1}, Ljava/util/Calendar;->get(I)I

    move-result v3

    goto :goto_2

    :cond_5
    const/4 v1, 0x5

    move v3, p5

    :goto_2
    iget v5, v0, Landroidx/picker/widget/j1;->l:I

    invoke-virtual {v4, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v5, v2, :cond_6

    iget v2, v0, Landroidx/picker/widget/j1;->m:I

    invoke-virtual {v4, v6}, Ljava/util/Calendar;->get(I)I

    move-result v5

    if-ne v2, v5, :cond_6

    invoke-virtual {v4, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    goto :goto_3

    :cond_6
    move/from16 v1, p6

    :goto_3
    const/16 v2, 0x20

    if-lez v3, :cond_7

    if-ge v1, v2, :cond_7

    iput v3, v0, Landroidx/picker/widget/j1;->N:I

    :cond_7
    if-lez v1, :cond_8

    if-ge v1, v2, :cond_8

    if-lt v1, v3, :cond_8

    iput v1, v0, Landroidx/picker/widget/j1;->O:I

    :cond_8
    iget-object v1, v0, Landroidx/picker/widget/j1;->b0:Landroidx/picker/widget/g1;

    invoke-virtual {v1}, Landroidx/customview/widget/b;->invalidateRoot()V

    move/from16 v1, p9

    iput v1, v0, Landroidx/picker/widget/j1;->s:I

    move/from16 v1, p10

    iput v1, v0, Landroidx/picker/widget/j1;->t:I

    move/from16 v1, p11

    iput v1, v0, Landroidx/picker/widget/j1;->u:I

    move/from16 v1, p12

    iput v1, v0, Landroidx/picker/widget/j1;->v:I

    move/from16 v1, p13

    iput v1, v0, Landroidx/picker/widget/j1;->w:I

    move/from16 v1, p14

    iput v1, v0, Landroidx/picker/widget/j1;->x:I

    move/from16 v1, p15

    iput v1, v0, Landroidx/picker/widget/j1;->y:I

    move/from16 v1, p16

    iput v1, v0, Landroidx/picker/widget/j1;->z:I

    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-static {}, Landroidx/picker/widget/j1;->i()Z

    move-result p1

    iput-boolean p1, p0, Landroidx/picker/widget/j1;->j:Z

    iget-object p1, p0, Landroidx/picker/widget/j1;->b0:Landroidx/picker/widget/g1;

    invoke-virtual {p1}, Landroidx/customview/widget/b;->invalidateRoot()V

    iget-object p1, p0, Landroidx/picker/widget/j1;->k:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0707ee

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/j1;->n:I

    const v0, 0x7f0707f8

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/j1;->q:I

    const v0, 0x7f0707ef

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Landroidx/picker/widget/j1;->p:I

    invoke-virtual {p0}, Landroidx/picker/widget/j1;->f()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 40

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    iget v1, v0, Landroidx/picker/widget/j1;->n:I

    const/4 v8, 0x2

    mul-int/2addr v1, v8

    const/4 v9, 0x3

    div-int/2addr v1, v9

    iget v2, v0, Landroidx/picker/widget/j1;->o:I

    iget v10, v0, Landroidx/picker/widget/j1;->L:I

    mul-int/lit8 v3, v10, 0x2

    div-int v11, v2, v3

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/j1;->b()I

    move-result v12

    iget v2, v0, Landroidx/picker/widget/j1;->p:I

    int-to-float v2, v2

    const v3, 0x402ccccd    # 2.7f

    div-float v13, v2, v3

    iget v14, v0, Landroidx/picker/widget/j1;->s:I

    iget v2, v0, Landroidx/picker/widget/j1;->t:I

    int-to-float v2, v2

    iget v15, v0, Landroidx/picker/widget/j1;->u:I

    iget v6, v0, Landroidx/picker/widget/j1;->w:I

    iget v3, v0, Landroidx/picker/widget/j1;->x:I

    int-to-float v3, v3

    iget v5, v0, Landroidx/picker/widget/j1;->y:I

    iget-boolean v4, v0, Landroidx/picker/widget/j1;->e0:Z

    const/4 v9, 0x1

    const/high16 v17, 0x3f000000    # 0.5f

    if-eqz v4, :cond_0

    iget v8, v0, Landroidx/picker/widget/j1;->v:I

    if-ne v8, v9, :cond_0

    add-float v2, v2, v17

    :cond_0
    move v8, v2

    if-eqz v4, :cond_1

    iget v2, v0, Landroidx/picker/widget/j1;->z:I

    if-ne v2, v9, :cond_1

    add-float v3, v3, v17

    :cond_1
    move/from16 v19, v3

    iget v3, v0, Landroidx/picker/widget/j1;->m:I

    iget v2, v0, Landroidx/picker/widget/j1;->l:I

    int-to-float v2, v2

    if-eqz v4, :cond_2

    iget-boolean v4, v0, Landroidx/picker/widget/j1;->f0:Z

    if-eqz v4, :cond_2

    add-float v2, v2, v17

    :cond_2
    move/from16 v17, v2

    mul-int/lit16 v2, v14, 0x2710

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float v9, v8, v4

    float-to-int v9, v9

    add-int/2addr v2, v9

    mul-int/lit16 v9, v6, 0x2710

    move/from16 v21, v1

    mul-float v1, v19, v4

    float-to-int v1, v1

    add-int/2addr v9, v1

    mul-int/lit16 v1, v3, 0x2710

    mul-float v4, v4, v17

    float-to-int v4, v4

    add-int/2addr v1, v4

    iget v4, v0, Landroidx/picker/widget/j1;->G:I

    const/16 v22, 0x0

    if-eqz v4, :cond_4

    add-int v4, v2, v15

    move/from16 v23, v12

    add-int v12, v9, v5

    if-le v4, v12, :cond_3

    const/4 v4, 0x1

    goto :goto_0

    :cond_3
    move/from16 v4, v22

    :goto_0
    move v12, v4

    goto :goto_1

    :cond_4
    move/from16 v23, v12

    move/from16 v12, v22

    :goto_1
    if-nez v12, :cond_9

    if-ne v14, v6, :cond_5

    cmpl-float v24, v8, v19

    if-nez v24, :cond_5

    if-ne v3, v14, :cond_5

    cmpl-float v24, v17, v8

    if-nez v24, :cond_5

    move v1, v5

    goto :goto_2

    :cond_5
    if-ge v2, v1, :cond_7

    if-ge v1, v9, :cond_7

    if-ne v3, v6, :cond_6

    cmpl-float v1, v17, v19

    if-eqz v1, :cond_7

    :cond_6
    iget v1, v0, Landroidx/picker/widget/j1;->M:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    goto :goto_3

    :cond_7
    const/4 v2, 0x1

    if-ne v3, v14, :cond_8

    cmpl-float v1, v17, v8

    if-nez v1, :cond_8

    iget v1, v0, Landroidx/picker/widget/j1;->M:I

    add-int/2addr v1, v2

    :goto_2
    move v9, v1

    move v2, v15

    goto :goto_4

    :cond_8
    if-ne v3, v6, :cond_9

    cmpl-float v1, v17, v19

    if-nez v1, :cond_9

    move v1, v5

    :goto_3
    move v9, v1

    move/from16 v2, v22

    goto :goto_4

    :cond_9
    const/4 v2, -0x1

    const/4 v9, -0x1

    :goto_4
    invoke-static/range {p0 .. p0}, Lzn/a;->J(Landroid/view/View;)Z

    move-result v1

    iput-boolean v1, v0, Landroidx/picker/widget/j1;->P:Z

    move/from16 v26, v9

    move/from16 v1, v21

    move/from16 v24, v22

    move/from16 v25, v23

    const/4 v4, 0x1

    :goto_5
    iget v9, v0, Landroidx/picker/widget/j1;->M:I

    move/from16 v27, v2

    const-string v2, "%d"

    move-object/from16 v28, v2

    iget-object v2, v0, Landroidx/picker/widget/j1;->F:[I

    iget v7, v0, Landroidx/picker/widget/j1;->e:I

    move/from16 v29, v13

    iget v13, v0, Landroidx/picker/widget/j1;->I:I

    move/from16 v30, v1

    iget v1, v0, Landroidx/picker/widget/j1;->E:I

    if-gt v4, v9, :cond_1e

    iget-boolean v9, v0, Landroidx/picker/widget/j1;->j:Z

    if-eqz v9, :cond_a

    add-int/lit8 v9, v10, -0x1

    sub-int v9, v9, v25

    const/16 v18, 0x2

    mul-int/lit8 v9, v9, 0x2

    goto :goto_6

    :cond_a
    mul-int/lit8 v9, v25, 0x2

    :goto_6
    const/16 v20, 0x1

    add-int/lit8 v9, v9, 0x1

    mul-int/2addr v9, v11

    add-int/2addr v9, v13

    iget v13, v0, Landroidx/picker/widget/j1;->K:I

    add-int v13, v25, v13

    rem-int/2addr v13, v10

    move/from16 v31, v10

    iget-object v10, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    aget v2, v2, v13

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, v0, Landroidx/picker/widget/j1;->N:I

    if-lt v4, v2, :cond_b

    iget v2, v0, Landroidx/picker/widget/j1;->O:I

    if-le v4, v2, :cond_c

    :cond_b
    iget-object v2, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    :cond_c
    iget-object v2, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    iget-boolean v10, v0, Landroidx/picker/widget/j1;->P:Z

    if-eqz v10, :cond_d

    invoke-virtual {v2}, Landroid/graphics/Paint;->getAlpha()I

    move-result v10

    if-eq v10, v7, :cond_d

    iget-object v2, v0, Landroidx/picker/widget/j1;->R:Landroid/graphics/Paint;

    iget-object v7, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->getColor()I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Landroidx/picker/widget/j1;->R:Landroid/graphics/Paint;

    :cond_d
    move-object v7, v2

    if-eqz v12, :cond_14

    if-ne v14, v3, :cond_e

    cmpl-float v2, v8, v17

    if-nez v2, :cond_e

    if-ne v15, v4, :cond_e

    iget v2, v0, Landroidx/picker/widget/j1;->G:I

    const/4 v10, 0x2

    if-eq v2, v10, :cond_f

    const/4 v10, 0x3

    if-eq v2, v10, :cond_f

    :cond_e
    if-ne v6, v3, :cond_10

    cmpl-float v2, v19, v17

    if-nez v2, :cond_10

    if-ne v5, v4, :cond_10

    iget v2, v0, Landroidx/picker/widget/j1;->G:I

    const/4 v10, 0x1

    if-eq v2, v10, :cond_f

    const/4 v10, 0x3

    if-ne v2, v10, :cond_10

    :cond_f
    int-to-float v2, v9

    move/from16 v10, v30

    int-to-float v13, v10

    sub-float v13, v13, v29

    move/from16 v30, v12

    iget v12, v0, Landroidx/picker/widget/j1;->q:I

    int-to-float v12, v12

    move/from16 v32, v11

    iget-object v11, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    move/from16 v33, v10

    move-object/from16 v10, p1

    invoke-virtual {v10, v2, v13, v12, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_7

    :cond_10
    move-object/from16 v10, p1

    move/from16 v32, v11

    move/from16 v33, v30

    move/from16 v30, v12

    :goto_7
    if-ne v6, v3, :cond_11

    cmpl-float v2, v19, v17

    if-nez v2, :cond_11

    if-ne v5, v4, :cond_11

    iget v2, v0, Landroidx/picker/widget/j1;->G:I

    const/4 v11, 0x2

    if-eq v2, v11, :cond_13

    const/4 v11, 0x3

    if-eq v2, v11, :cond_13

    :cond_11
    if-ne v14, v3, :cond_12

    cmpl-float v2, v8, v17

    if-nez v2, :cond_12

    if-ne v15, v4, :cond_12

    iget v2, v0, Landroidx/picker/widget/j1;->G:I

    const/4 v11, 0x1

    if-eq v2, v11, :cond_13

    const/4 v11, 0x3

    if-ne v2, v11, :cond_12

    goto :goto_8

    :cond_12
    move/from16 v11, v33

    move/from16 v33, v1

    goto :goto_9

    :cond_13
    :goto_8
    int-to-float v2, v9

    move/from16 v11, v33

    int-to-float v12, v11

    sub-float v12, v12, v29

    iget v13, v0, Landroidx/picker/widget/j1;->q:I

    int-to-float v13, v13

    move/from16 v33, v1

    iget-object v1, v0, Landroidx/picker/widget/j1;->T:Landroid/graphics/Paint;

    invoke-virtual {v10, v2, v12, v13, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_9
    move v13, v4

    move/from16 v34, v5

    move/from16 v35, v6

    move/from16 v36, v15

    move-object/from16 v21, v28

    move/from16 v15, v32

    move/from16 v28, v14

    move/from16 v14, v27

    move/from16 v27, v26

    move/from16 v26, v3

    move/from16 v39, v33

    move/from16 v33, v8

    move/from16 v8, v39

    goto/16 :goto_e

    :cond_14
    move-object/from16 v10, p1

    move/from16 v33, v1

    move/from16 v32, v11

    move/from16 v2, v27

    move/from16 v11, v30

    move/from16 v30, v12

    if-ge v2, v4, :cond_16

    move/from16 v12, v26

    if-ge v4, v12, :cond_15

    sub-int v1, v9, v32

    int-to-float v13, v1

    int-to-float v1, v11

    sub-float v1, v1, v29

    move/from16 v27, v2

    iget v2, v0, Landroidx/picker/widget/j1;->q:I

    move/from16 v26, v3

    int-to-float v3, v2

    sub-float v3, v1, v3

    mul-int/lit8 v1, v32, 0x2

    int-to-float v1, v1

    add-float v34, v13, v1

    const/4 v1, 0x2

    mul-int/2addr v2, v1

    int-to-float v1, v2

    add-float v35, v3, v1

    iget-object v2, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    move/from16 v39, v33

    move/from16 v33, v8

    move/from16 v8, v39

    move-object/from16 v1, p1

    move/from16 v36, v15

    move-object/from16 v15, v28

    move/from16 v28, v14

    move/from16 v14, v27

    move-object/from16 v27, v2

    move v2, v13

    move v13, v4

    move-object/from16 v21, v15

    const/4 v15, -0x1

    move/from16 v4, v34

    move/from16 v34, v5

    move/from16 v5, v35

    move/from16 v35, v6

    move-object/from16 v6, v27

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_b

    :cond_15
    move/from16 v26, v3

    move v13, v4

    move/from16 v34, v5

    move/from16 v35, v6

    move/from16 v36, v15

    move-object/from16 v21, v28

    const/4 v15, -0x1

    goto :goto_a

    :cond_16
    move v13, v4

    move/from16 v34, v5

    move/from16 v35, v6

    move/from16 v36, v15

    move/from16 v12, v26

    move-object/from16 v21, v28

    const/4 v15, -0x1

    move/from16 v26, v3

    :goto_a
    move/from16 v28, v14

    move v14, v2

    move/from16 v39, v33

    move/from16 v33, v8

    move/from16 v8, v39

    :goto_b
    if-eq v14, v15, :cond_17

    if-ne v14, v12, :cond_17

    if-ne v13, v14, :cond_17

    int-to-float v1, v9

    int-to-float v2, v11

    sub-float v2, v2, v29

    iget v3, v0, Landroidx/picker/widget/j1;->q:I

    int-to-float v3, v3

    iget-object v4, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    move/from16 v27, v12

    move/from16 v15, v32

    goto/16 :goto_e

    :cond_17
    if-ne v12, v13, :cond_19

    int-to-float v1, v11

    sub-float v6, v1, v29

    iget-boolean v1, v0, Landroidx/picker/widget/j1;->j:Z

    if-eqz v1, :cond_18

    int-to-float v1, v9

    goto :goto_c

    :cond_18
    sub-int v1, v9, v32

    int-to-float v1, v1

    :goto_c
    move v2, v1

    iget v1, v0, Landroidx/picker/widget/j1;->q:I

    int-to-float v3, v1

    sub-float v3, v6, v3

    move/from16 v5, v32

    int-to-float v4, v5

    add-float/2addr v4, v2

    const/16 v18, 0x2

    mul-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float v27, v3, v1

    iget-object v1, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    move-object/from16 v32, v1

    move-object/from16 v1, p1

    move v15, v5

    move/from16 v5, v27

    move/from16 v27, v12

    move v12, v6

    move-object/from16 v6, v32

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    int-to-float v1, v9

    iget v2, v0, Landroidx/picker/widget/j1;->q:I

    int-to-float v2, v2

    iget-object v3, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_e

    :cond_19
    move/from16 v27, v12

    move/from16 v15, v32

    if-ne v14, v13, :cond_1b

    int-to-float v1, v11

    sub-float v12, v1, v29

    iget-boolean v1, v0, Landroidx/picker/widget/j1;->j:Z

    if-eqz v1, :cond_1a

    sub-int v1, v9, v15

    int-to-float v1, v1

    goto :goto_d

    :cond_1a
    int-to-float v1, v9

    :goto_d
    move v2, v1

    iget v1, v0, Landroidx/picker/widget/j1;->q:I

    int-to-float v3, v1

    sub-float v3, v12, v3

    int-to-float v4, v15

    add-float/2addr v4, v2

    const/4 v5, 0x2

    mul-int/2addr v1, v5

    int-to-float v1, v1

    add-float v5, v3, v1

    iget-object v6, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    int-to-float v1, v9

    iget v2, v0, Landroidx/picker/widget/j1;->q:I

    int-to-float v2, v2

    iget-object v3, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v12, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    :cond_1b
    :goto_e
    iget v1, v0, Landroidx/picker/widget/j1;->G:I

    move/from16 v12, v27

    if-nez v1, :cond_1c

    if-ne v13, v12, :cond_1c

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    :cond_1c
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v22

    move-object/from16 v6, v21

    invoke-static {v6, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    int-to-float v2, v9

    int-to-float v3, v11

    invoke-virtual {v10, v1, v2, v3, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v25, 0x1

    move/from16 v7, v31

    if-ne v1, v7, :cond_1d

    iget v1, v0, Landroidx/picker/widget/j1;->n:I

    add-int/2addr v1, v11

    add-int/lit8 v24, v24, 0x1

    move/from16 v25, v22

    goto :goto_f

    :cond_1d
    move/from16 v25, v1

    move v1, v11

    :goto_f
    add-int/lit8 v4, v13, 0x1

    move v2, v14

    move v11, v15

    move/from16 v3, v26

    move/from16 v14, v28

    move/from16 v13, v29

    move/from16 v8, v33

    move/from16 v5, v34

    move/from16 v6, v35

    move/from16 v15, v36

    move/from16 v26, v12

    move/from16 v12, v30

    move-object/from16 v39, v10

    move v10, v7

    move-object/from16 v7, v39

    goto/16 :goto_5

    :cond_1e
    move v8, v1

    move v9, v7

    move v7, v10

    move v15, v11

    move/from16 v12, v26

    move/from16 v14, v27

    move-object/from16 v6, v28

    move/from16 v11, v30

    move-object/from16 v10, p1

    iget-boolean v1, v0, Landroidx/picker/widget/j1;->j0:Z

    iget v4, v0, Landroidx/picker/widget/j1;->h:I

    iget-object v3, v0, Landroidx/picker/widget/j1;->a0:Ljava/util/Calendar;

    if-nez v1, :cond_2c

    move/from16 v27, v14

    move/from16 v14, v24

    const/4 v1, 0x1

    :goto_10
    const/4 v5, 0x6

    if-eq v14, v5, :cond_2b

    iget-boolean v5, v0, Landroidx/picker/widget/j1;->j:Z

    if-eqz v5, :cond_1f

    add-int/lit8 v5, v7, -0x1

    sub-int v5, v5, v25

    const/16 v18, 0x2

    mul-int/lit8 v5, v5, 0x2

    goto :goto_11

    :cond_1f
    mul-int/lit8 v5, v25, 0x2

    :goto_11
    const/16 v19, 0x1

    add-int/lit8 v5, v5, 0x1

    mul-int/2addr v5, v15

    add-int/2addr v5, v13

    move-object/from16 v19, v3

    iget v3, v0, Landroidx/picker/widget/j1;->K:I

    add-int v3, v25, v3

    rem-int/2addr v3, v7

    move-object/from16 v28, v6

    iget-object v6, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    aget v3, v2, v3

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v3, v0, Landroidx/picker/widget/j1;->G:I

    if-eqz v3, :cond_23

    iget v3, v0, Landroidx/picker/widget/j1;->M:I

    const/4 v6, 0x1

    add-int/2addr v3, v6

    if-ne v12, v3, :cond_23

    iget v3, v0, Landroidx/picker/widget/j1;->y:I

    if-lt v1, v3, :cond_22

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/j1;->g()Z

    move-result v3

    if-nez v3, :cond_20

    goto :goto_13

    :cond_20
    iget v3, v0, Landroidx/picker/widget/j1;->y:I

    if-ne v1, v3, :cond_23

    int-to-float v3, v11

    sub-float v6, v3, v29

    iget-boolean v3, v0, Landroidx/picker/widget/j1;->j:Z

    if-eqz v3, :cond_21

    int-to-float v3, v5

    goto :goto_12

    :cond_21
    sub-int v3, v5, v15

    int-to-float v3, v3

    :goto_12
    move/from16 v21, v1

    iget v1, v0, Landroidx/picker/widget/j1;->q:I

    move-object/from16 v24, v2

    int-to-float v2, v1

    sub-float v26, v6, v2

    int-to-float v2, v15

    add-float v30, v3, v2

    const/4 v2, 0x2

    mul-int/2addr v1, v2

    int-to-float v1, v1

    add-float v31, v26, v1

    iget-object v2, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    move/from16 v32, v13

    move/from16 v13, v21

    move-object/from16 v1, p1

    move-object/from16 v21, v2

    move v2, v3

    move-object/from16 v33, v19

    move/from16 v3, v26

    move/from16 v37, v4

    move/from16 v4, v30

    move/from16 v19, v14

    move v14, v5

    move/from16 v5, v31

    move/from16 v31, v7

    move-object/from16 v38, v28

    move v7, v6

    move-object/from16 v6, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    int-to-float v1, v14

    iget v2, v0, Landroidx/picker/widget/j1;->q:I

    int-to-float v2, v2

    iget-object v3, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v7, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_14

    :cond_22
    :goto_13
    move-object/from16 v24, v2

    move/from16 v37, v4

    move/from16 v31, v7

    move/from16 v32, v13

    move-object/from16 v33, v19

    move-object/from16 v38, v28

    move v13, v1

    move/from16 v19, v14

    move v14, v5

    sub-int v5, v14, v15

    int-to-float v2, v5

    int-to-float v1, v11

    sub-float v1, v1, v29

    iget v3, v0, Landroidx/picker/widget/j1;->q:I

    int-to-float v4, v3

    sub-float v4, v1, v4

    mul-int/lit8 v1, v15, 0x2

    int-to-float v1, v1

    add-float v5, v2, v1

    const/4 v1, 0x2

    mul-int/2addr v3, v1

    int-to-float v1, v3

    add-float v6, v4, v1

    iget-object v7, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v4

    move v4, v5

    move v5, v6

    move-object v6, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_14

    :cond_23
    move-object/from16 v24, v2

    move/from16 v37, v4

    move/from16 v31, v7

    move/from16 v32, v13

    move-object/from16 v33, v19

    move-object/from16 v38, v28

    move v13, v1

    move/from16 v19, v14

    move v14, v5

    :goto_14
    iget-boolean v1, v0, Landroidx/picker/widget/j1;->e0:Z

    if-nez v1, :cond_25

    iget v1, v0, Landroidx/picker/widget/j1;->l:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iget v2, v0, Landroidx/picker/widget/j1;->m:I

    const/16 v7, 0xb

    if-le v1, v7, :cond_24

    add-int/lit8 v2, v2, 0x1

    move/from16 v1, v22

    :cond_24
    invoke-virtual/range {v33 .. v33}, Ljava/util/Calendar;->clear()V

    move-object/from16 v6, v33

    invoke-virtual {v6, v2, v1, v13}, Ljava/util/Calendar;->set(III)V

    iget-object v1, v0, Landroidx/picker/widget/j1;->W:Ljava/util/Calendar;

    invoke-virtual {v6, v1}, Ljava/util/Calendar;->after(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object v1, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_15

    :cond_25
    move-object/from16 v6, v33

    const/16 v7, 0xb

    :cond_26
    :goto_15
    iget-object v1, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    iget-boolean v2, v0, Landroidx/picker/widget/j1;->P:Z

    if-eqz v2, :cond_27

    invoke-virtual {v1}, Landroid/graphics/Paint;->getAlpha()I

    move-result v2

    if-eq v2, v9, :cond_27

    iget-object v1, v0, Landroidx/picker/widget/j1;->R:Landroid/graphics/Paint;

    iget-object v2, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Landroidx/picker/widget/j1;->R:Landroid/graphics/Paint;

    :cond_27
    iget v2, v0, Landroidx/picker/widget/j1;->G:I

    if-eqz v2, :cond_29

    iget v2, v0, Landroidx/picker/widget/j1;->M:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    if-ne v12, v2, :cond_29

    iget v2, v0, Landroidx/picker/widget/j1;->y:I

    if-le v13, v2, :cond_28

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/j1;->g()Z

    move-result v2

    if-nez v2, :cond_29

    :cond_28
    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setColor(I)V

    :cond_29
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v22

    move-object/from16 v5, v38

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    int-to-float v3, v14

    int-to-float v4, v11

    invoke-virtual {v10, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v25, 0x1

    move/from16 v14, v31

    if-ne v1, v14, :cond_2a

    iget v1, v0, Landroidx/picker/widget/j1;->n:I

    add-int/2addr v11, v1

    add-int/lit8 v1, v19, 0x1

    move/from16 v25, v22

    goto :goto_16

    :cond_2a
    move/from16 v25, v1

    move/from16 v1, v19

    :goto_16
    add-int/lit8 v2, v13, 0x1

    move-object v3, v6

    move v7, v14

    move/from16 v13, v32

    move/from16 v4, v37

    move v14, v1

    move v1, v2

    move-object v6, v5

    move-object/from16 v2, v24

    goto/16 :goto_10

    :cond_2b
    move-object/from16 v24, v2

    move/from16 v37, v4

    move-object v5, v6

    move v14, v7

    move/from16 v32, v13

    const/16 v7, 0xb

    move-object v6, v3

    goto :goto_17

    :cond_2c
    move-object/from16 v24, v2

    move/from16 v37, v4

    move-object v5, v6

    move/from16 v32, v13

    move/from16 v27, v14

    move-object v6, v3

    move v14, v7

    const/16 v7, 0xb

    :goto_17
    if-lez v23, :cond_3a

    iget-boolean v1, v0, Landroidx/picker/widget/j1;->i0:Z

    if-nez v1, :cond_3a

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Calendar;->clear()V

    iget v2, v0, Landroidx/picker/widget/j1;->m:I

    iget v3, v0, Landroidx/picker/widget/j1;->l:I

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Ljava/util/Calendar;->set(III)V

    move/from16 v11, v23

    neg-int v2, v11

    const/4 v12, 0x5

    invoke-virtual {v1, v12, v2}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v1, v12}, Ljava/util/Calendar;->get(I)I

    move-result v1

    iget-boolean v2, v0, Landroidx/picker/widget/j1;->e0:Z

    if-eqz v2, :cond_2e

    iget v1, v0, Landroidx/picker/widget/j1;->m:I

    iget v2, v0, Landroidx/picker/widget/j1;->l:I

    iget-boolean v3, v0, Landroidx/picker/widget/j1;->f0:Z

    xor-int/2addr v3, v4

    sub-int/2addr v2, v3

    if-gez v2, :cond_2d

    add-int/lit8 v1, v1, -0x1

    move v2, v7

    :cond_2d
    iget-boolean v3, v0, Landroidx/picker/widget/j1;->k0:Z

    invoke-virtual {v0, v2, v1, v3}, Landroidx/picker/widget/j1;->e(IIZ)I

    move-result v1

    sub-int/2addr v1, v11

    add-int/2addr v1, v4

    :cond_2e
    move v13, v1

    move/from16 v4, v22

    :goto_18
    if-ge v4, v11, :cond_3a

    iget-boolean v1, v0, Landroidx/picker/widget/j1;->j:Z

    if-eqz v1, :cond_2f

    add-int/lit8 v1, v14, -0x1

    sub-int/2addr v1, v4

    const/4 v2, 0x2

    mul-int/2addr v1, v2

    goto :goto_19

    :cond_2f
    const/4 v2, 0x2

    mul-int/lit8 v1, v4, 0x2

    :goto_19
    const/4 v3, 0x1

    add-int/2addr v1, v3

    mul-int/2addr v1, v15

    add-int v3, v1, v32

    iget v1, v0, Landroidx/picker/widget/j1;->n:I

    mul-int/2addr v1, v2

    const/16 v16, 0x3

    div-int/lit8 v2, v1, 0x3

    iget v1, v0, Landroidx/picker/widget/j1;->K:I

    add-int/2addr v1, v4

    rem-int/2addr v1, v14

    iget-object v7, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    aget v1, v24, v1

    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    move/from16 v7, v37

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v1, v0, Landroidx/picker/widget/j1;->G:I

    if-eqz v1, :cond_33

    if-nez v27, :cond_33

    iget v1, v0, Landroidx/picker/widget/j1;->u:I

    if-gt v13, v1, :cond_32

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/j1;->h()Z

    move-result v1

    if-nez v1, :cond_30

    goto :goto_1b

    :cond_30
    iget v1, v0, Landroidx/picker/widget/j1;->u:I

    if-ne v13, v1, :cond_33

    int-to-float v1, v2

    sub-float v1, v1, v29

    iget-boolean v12, v0, Landroidx/picker/widget/j1;->j:Z

    if-eqz v12, :cond_31

    sub-int v12, v3, v15

    int-to-float v12, v12

    goto :goto_1a

    :cond_31
    int-to-float v12, v3

    :goto_1a
    move/from16 v21, v2

    iget v2, v0, Landroidx/picker/widget/j1;->q:I

    move/from16 v23, v3

    int-to-float v3, v2

    sub-float v3, v1, v3

    move/from16 v25, v1

    int-to-float v1, v15

    add-float v26, v12, v1

    const/4 v1, 0x2

    mul-int/2addr v2, v1

    int-to-float v1, v2

    add-float v28, v3, v1

    iget-object v2, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    move/from16 v37, v7

    move/from16 v7, v25

    move-object/from16 v1, p1

    move/from16 v25, v11

    move/from16 v11, v21

    move-object/from16 v21, v2

    move v2, v12

    move/from16 v12, v23

    move/from16 v23, v4

    move/from16 v4, v26

    move/from16 v31, v14

    move-object v14, v5

    move/from16 v5, v28

    move-object/from16 v33, v6

    move-object/from16 v6, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    int-to-float v1, v12

    iget v2, v0, Landroidx/picker/widget/j1;->q:I

    int-to-float v2, v2

    iget-object v3, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v7, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_1c

    :cond_32
    :goto_1b
    move v12, v3

    move/from16 v23, v4

    move-object/from16 v33, v6

    move/from16 v37, v7

    move/from16 v25, v11

    move/from16 v31, v14

    move v11, v2

    move-object v14, v5

    sub-int v3, v12, v15

    int-to-float v2, v3

    int-to-float v1, v11

    sub-float v1, v1, v29

    iget v3, v0, Landroidx/picker/widget/j1;->q:I

    int-to-float v4, v3

    sub-float v4, v1, v4

    mul-int/lit8 v1, v15, 0x2

    int-to-float v1, v1

    add-float v5, v2, v1

    const/4 v1, 0x2

    mul-int/2addr v3, v1

    int-to-float v1, v3

    add-float v6, v4, v1

    iget-object v7, v0, Landroidx/picker/widget/j1;->S:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v4

    move v4, v5

    move v5, v6

    move-object v6, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_1c

    :cond_33
    move v12, v3

    move/from16 v23, v4

    move-object/from16 v33, v6

    move/from16 v37, v7

    move/from16 v25, v11

    move/from16 v31, v14

    move v11, v2

    move-object v14, v5

    :goto_1c
    iget-boolean v1, v0, Landroidx/picker/widget/j1;->e0:Z

    if-nez v1, :cond_35

    iget v1, v0, Landroidx/picker/widget/j1;->l:I

    const/4 v2, -0x1

    add-int/lit8 v5, v1, -0x1

    iget v1, v0, Landroidx/picker/widget/j1;->m:I

    if-gez v5, :cond_34

    add-int/lit8 v1, v1, -0x1

    const/16 v5, 0xb

    :cond_34
    invoke-virtual/range {v33 .. v33}, Ljava/util/Calendar;->clear()V

    move-object/from16 v3, v33

    invoke-virtual {v3, v1, v5, v13}, Ljava/util/Calendar;->set(III)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Calendar;->clear()V

    iget-object v4, v0, Landroidx/picker/widget/j1;->V:Ljava/util/Calendar;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    iget-object v5, v0, Landroidx/picker/widget/j1;->V:Ljava/util/Calendar;

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Ljava/util/Calendar;->get(I)I

    move-result v5

    iget-object v7, v0, Landroidx/picker/widget/j1;->V:Ljava/util/Calendar;

    const/4 v2, 0x5

    invoke-virtual {v7, v2}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v1, v4, v5, v7}, Ljava/util/Calendar;->set(III)V

    iget-object v1, v0, Landroidx/picker/widget/j1;->V:Ljava/util/Calendar;

    invoke-virtual {v3, v1}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    iget-object v1, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_1d

    :cond_35
    move-object/from16 v3, v33

    const/4 v2, 0x5

    const/4 v6, 0x2

    :cond_36
    :goto_1d
    iget-object v1, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    iget-boolean v4, v0, Landroidx/picker/widget/j1;->P:Z

    if-eqz v4, :cond_37

    invoke-virtual {v1}, Landroid/graphics/Paint;->getAlpha()I

    move-result v4

    if-eq v4, v9, :cond_37

    iget-object v1, v0, Landroidx/picker/widget/j1;->R:Landroid/graphics/Paint;

    iget-object v4, v0, Landroidx/picker/widget/j1;->Q:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getColor()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Landroidx/picker/widget/j1;->R:Landroid/graphics/Paint;

    :cond_37
    iget v4, v0, Landroidx/picker/widget/j1;->G:I

    if-eqz v4, :cond_39

    if-nez v27, :cond_39

    iget v4, v0, Landroidx/picker/widget/j1;->u:I

    if-ge v13, v4, :cond_38

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/j1;->h()Z

    move-result v4

    if-nez v4, :cond_39

    :cond_38
    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setColor(I)V

    :cond_39
    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v22

    invoke-static {v14, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    int-to-float v7, v12

    int-to-float v11, v11

    invoke-virtual {v10, v5, v7, v11, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v1, v23, 0x1

    move v4, v1

    move v12, v2

    move-object v6, v3

    move-object v5, v14

    move/from16 v11, v25

    move/from16 v14, v31

    const/16 v7, 0xb

    goto/16 :goto_18

    :cond_3a
    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 5

    iget-boolean v0, p0, Landroidx/picker/widget/j1;->n0:Z

    const v1, 0x8000

    iget-object v2, p0, Landroidx/picker/widget/j1;->b0:Landroidx/picker/widget/g1;

    const/4 v3, -0x1

    if-nez v0, :cond_0

    iget v4, p0, Landroidx/picker/widget/j1;->m0:I

    if-ne v4, v3, :cond_0

    iget v4, p0, Landroidx/picker/widget/j1;->J:I

    if-eq v4, v3, :cond_0

    invoke-virtual {p0}, Landroidx/picker/widget/j1;->b()I

    move-result v0

    add-int/2addr v0, v4

    invoke-virtual {v2, v0, v1}, Landroidx/customview/widget/b;->sendEventForVirtualView(II)Z

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    iget v0, p0, Landroidx/picker/widget/j1;->m0:I

    if-eq v0, v3, :cond_1

    invoke-virtual {p0}, Landroidx/picker/widget/j1;->b()I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {v2, v3, v1}, Landroidx/customview/widget/b;->sendEventForVirtualView(II)Z

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {v2}, Landroidx/customview/widget/b;->invalidateRoot()V

    :cond_2
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    return-void
.end method

.method public final onMeasure(II)V
    .locals 5

    iget v0, p0, Landroidx/picker/widget/j1;->o:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    const/high16 v3, -0x80000000

    const/high16 v4, 0x40000000    # 2.0f

    if-eq v2, v3, :cond_3

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iput v1, p0, Landroidx/picker/widget/j1;->o:I

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Unknown measure mode: "

    invoke-static {p1, v2}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {v0, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    goto :goto_0

    :cond_3
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Landroidx/picker/widget/j1;->o:I

    invoke-static {p1, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    :goto_0
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    return-void
.end method

.method public final onSizeChanged(IIII)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/j1;->b0:Landroidx/picker/widget/g1;

    invoke-virtual {p0}, Landroidx/customview/widget/b;->invalidateRoot()V

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroidx/picker/widget/j1;->c(FF)I

    move-result p1

    iget-boolean v0, p0, Landroidx/picker/widget/j1;->i0:Z

    if-eqz v0, :cond_1

    iget v0, p0, Landroidx/picker/widget/j1;->N:I

    if-lt p1, v0, :cond_2

    :cond_1
    iget-boolean v0, p0, Landroidx/picker/widget/j1;->j0:Z

    if-eqz v0, :cond_3

    iget v0, p0, Landroidx/picker/widget/j1;->O:I

    if-le p1, v0, :cond_3

    :cond_2
    return v1

    :cond_3
    const/16 v0, 0xb

    const/4 v2, 0x2

    const/4 v3, 0x5

    if-gtz p1, :cond_6

    iget-boolean v4, p0, Landroidx/picker/widget/j1;->e0:Z

    if-eqz v4, :cond_5

    iget v2, p0, Landroidx/picker/widget/j1;->m:I

    iget v3, p0, Landroidx/picker/widget/j1;->l:I

    iget-boolean v4, p0, Landroidx/picker/widget/j1;->f0:Z

    xor-int/2addr v4, v1

    sub-int/2addr v3, v4

    if-gez v3, :cond_4

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_4
    move v0, v3

    :goto_0
    iget-boolean v3, p0, Landroidx/picker/widget/j1;->k0:Z

    invoke-virtual {p0, v0, v2, v3}, Landroidx/picker/widget/j1;->e(IIZ)I

    move-result v3

    add-int/2addr v3, p1

    invoke-virtual {p0, v2, v0, v3, v1}, Landroidx/picker/widget/j1;->j(IIIZ)V

    goto/16 :goto_1

    :cond_5
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->clear()V

    iget v4, p0, Landroidx/picker/widget/j1;->m:I

    iget v5, p0, Landroidx/picker/widget/j1;->l:I

    invoke-virtual {v0, v4, v5, v1}, Ljava/util/Calendar;->set(III)V

    sub-int/2addr p1, v1

    invoke-virtual {v0, v3, p1}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p0, p1, v2, v0, v1}, Landroidx/picker/widget/j1;->j(IIIZ)V

    goto :goto_1

    :cond_6
    iget v4, p0, Landroidx/picker/widget/j1;->M:I

    const/4 v5, 0x0

    if-le p1, v4, :cond_9

    iget-boolean v6, p0, Landroidx/picker/widget/j1;->e0:Z

    if-eqz v6, :cond_8

    iget v2, p0, Landroidx/picker/widget/j1;->m:I

    iget v3, p0, Landroidx/picker/widget/j1;->l:I

    iget-boolean v6, p0, Landroidx/picker/widget/j1;->l0:Z

    xor-int/2addr v6, v1

    add-int/2addr v3, v6

    if-le v3, v0, :cond_7

    add-int/lit8 v2, v2, 0x1

    move v3, v5

    :cond_7
    sub-int/2addr p1, v4

    invoke-virtual {p0, v2, v3, p1, v5}, Landroidx/picker/widget/j1;->j(IIIZ)V

    goto :goto_1

    :cond_8
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->clear()V

    iget v4, p0, Landroidx/picker/widget/j1;->m:I

    iget v6, p0, Landroidx/picker/widget/j1;->l:I

    iget v7, p0, Landroidx/picker/widget/j1;->M:I

    invoke-virtual {v0, v4, v6, v7}, Ljava/util/Calendar;->set(III)V

    iget v4, p0, Landroidx/picker/widget/j1;->M:I

    sub-int/2addr p1, v4

    invoke-virtual {v0, v3, p1}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p0, p1, v2, v0, v5}, Landroidx/picker/widget/j1;->j(IIIZ)V

    goto :goto_1

    :cond_9
    iget v0, p0, Landroidx/picker/widget/j1;->m:I

    iget v2, p0, Landroidx/picker/widget/j1;->l:I

    iget-object v3, p0, Landroidx/picker/widget/j1;->c0:Landroidx/picker/widget/h1;

    if-eqz v3, :cond_a

    invoke-virtual {p0, v5}, Landroid/view/View;->playSoundEffect(I)V

    iget-object v3, p0, Landroidx/picker/widget/j1;->c0:Landroidx/picker/widget/h1;

    check-cast v3, Landroidx/picker/widget/SeslDatePicker;

    invoke-virtual {v3, p0, v0, v2, p1}, Landroidx/picker/widget/SeslDatePicker;->k(Landroidx/picker/widget/j1;III)V

    :cond_a
    invoke-virtual {p0}, Landroidx/picker/widget/j1;->b()I

    move-result v0

    add-int/2addr v0, p1

    iget-object p0, p0, Landroidx/picker/widget/j1;->b0:Landroidx/picker/widget/g1;

    invoke-virtual {p0, v0, v1}, Landroidx/customview/widget/b;->sendEventForVirtualView(II)Z

    :goto_1
    return v1
.end method

.method public final setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V
    .locals 1

    iget-boolean v0, p0, Landroidx/picker/widget/j1;->d0:Z

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    :cond_0
    return-void
.end method
