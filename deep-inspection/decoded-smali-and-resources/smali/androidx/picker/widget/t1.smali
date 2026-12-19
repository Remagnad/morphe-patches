.class public final Landroidx/picker/widget/t1;
.super Landroidx/picker/widget/k1;
.source "SourceFile"


# instance fields
.field public A:F

.field public final A0:F

.field public B:Landroidx/picker/widget/r1;

.field public final B0:Landroid/animation/ValueAnimator;

.field public C:F

.field public final C0:Landroid/animation/ValueAnimator;

.field public D:J

.field public final D0:Landroid/animation/ValueAnimator;

.field public E:F

.field public final E0:Landroid/animation/ValueAnimator;

.field public F:Landroid/view/VelocityTracker;

.field public final F0:Landroidx/dynamicanimation/animation/q;

.field public final G:I

.field public G0:Z

.field public final H:I

.field public final H0:Landroid/view/accessibility/AccessibilityManager;

.field public final I:I

.field public final I0:Landroidx/picker/widget/o1;

.field public final J:I

.field public final J0:Landroidx/picker/widget/o1;

.field public K:I

.field public final K0:Landroidx/picker/widget/p1;

.field public L:Z

.field public final L0:Landroidx/picker/widget/a1;

.field public M:Z

.field public N:I

.field public O:I

.field public P:I

.field public Q:I

.field public R:Z

.field public S:Z

.field public T:I

.field public U:Z

.field public V:Z

.field public W:Z

.field public X:I

.field public Y:Landroidx/picker/widget/q1;

.field public final Z:Landroidx/picker/widget/s1;

.field public final a0:Landroid/media/AudioManager;

.field public final b0:Landroidx/picker/widget/c1;

.field public final c:Ljava/lang/String;

.field public final c0:I

.field public final d:Landroid/widget/EditText;

.field public final d0:I

.field public final e:I

.field public e0:Z

.field public final f:I

.field public f0:Z

.field public final g:I

.field public g0:Z

.field public h:I

.field public final h0:Landroid/widget/Scroller;

.field public final i:Z

.field public final i0:Landroid/widget/Scroller;

.field public final j:I

.field public j0:I

.field public final k:Ljava/util/Calendar;

.field public final k0:I

.field public final l:Ljava/util/Calendar;

.field public l0:Z

.field public final m:Ljava/util/Calendar;

.field public m0:Z

.field public n:Landroidx/picker/widget/l1;

.field public n0:Landroid/graphics/Typeface;

.field public o:J

.field public o0:Landroid/graphics/Typeface;

.field public final p:Ljava/util/HashMap;

.field public p0:Landroid/graphics/Typeface;

.field public final q:[Ljava/util/Calendar;

.field public final q0:Landroid/graphics/Typeface;

.field public final r:Landroid/graphics/Paint;

.field public final r0:F

.field public final s:Landroid/graphics/drawable/ColorDrawable;

.field public s0:I

.field public t:I

.field public t0:I

.field public u:I

.field public u0:Z

.field public v:I

.field public final v0:Landroid/view/animation/PathInterpolator;

.field public w:Landroid/widget/Scroller;

.field public final w0:Landroid/view/animation/PathInterpolator;

.field public final x:Landroid/widget/OverScroller;

.field public final x0:F

.field public final y:Landroid/widget/Scroller;

.field public final y0:F

.field public z:I

.field public z0:F


# direct methods
.method public constructor <init>(Landroidx/picker/widget/SeslSpinningDatePickerSpinner;Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-direct/range {p0 .. p2}, Landroidx/picker/widget/k1;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    const-wide/16 v4, 0x12c

    iput-wide v4, v0, Landroidx/picker/widget/t1;->o:J

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, v0, Landroidx/picker/widget/t1;->p:Ljava/util/HashMap;

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/util/Calendar;

    iput-object v4, v0, Landroidx/picker/widget/t1;->q:[Ljava/util/Calendar;

    const/high16 v4, -0x80000000

    iput v4, v0, Landroidx/picker/widget/t1;->u:I

    const/4 v4, 0x0

    iput v4, v0, Landroidx/picker/widget/t1;->K:I

    const/4 v5, 0x1

    iput v5, v0, Landroidx/picker/widget/t1;->Q:I

    iput-boolean v4, v0, Landroidx/picker/widget/t1;->e0:Z

    iput-boolean v4, v0, Landroidx/picker/widget/t1;->f0:Z

    iput-boolean v4, v0, Landroidx/picker/widget/t1;->g0:Z

    iput-boolean v4, v0, Landroidx/picker/widget/t1;->l0:Z

    iput-boolean v4, v0, Landroidx/picker/widget/t1;->u0:Z

    new-instance v6, Landroid/view/animation/PathInterpolator;

    const/high16 v7, 0x3f000000    # 0.5f

    const/4 v8, 0x0

    const v9, 0x3ecccccd    # 0.4f

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    iput-object v6, v0, Landroidx/picker/widget/t1;->v0:Landroid/view/animation/PathInterpolator;

    new-instance v6, Landroid/view/animation/PathInterpolator;

    const v7, 0x3e2e147b    # 0.17f

    const v11, 0x3f547ae1    # 0.83f

    invoke-direct {v6, v7, v7, v11, v11}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    iput-object v6, v0, Landroidx/picker/widget/t1;->w0:Landroid/view/animation/PathInterpolator;

    iput v9, v0, Landroidx/picker/widget/t1;->x0:F

    const v6, 0x3dcccccd    # 0.1f

    iput v6, v0, Landroidx/picker/widget/t1;->y0:F

    iput v6, v0, Landroidx/picker/widget/t1;->z0:F

    iput v10, v0, Landroidx/picker/widget/t1;->A0:F

    new-instance v6, Landroidx/picker/widget/o1;

    invoke-direct {v6, v0, v4}, Landroidx/picker/widget/o1;-><init>(Landroidx/picker/widget/t1;I)V

    iput-object v6, v0, Landroidx/picker/widget/t1;->I0:Landroidx/picker/widget/o1;

    new-instance v6, Landroidx/picker/widget/o1;

    invoke-direct {v6, v0, v5}, Landroidx/picker/widget/o1;-><init>(Landroidx/picker/widget/t1;I)V

    iput-object v6, v0, Landroidx/picker/widget/t1;->J0:Landroidx/picker/widget/o1;

    new-instance v6, Landroidx/picker/widget/p1;

    invoke-direct {v6, v4, v0}, Landroidx/picker/widget/p1;-><init>(ILjava/lang/Object;)V

    iput-object v6, v0, Landroidx/picker/widget/t1;->K0:Landroidx/picker/widget/p1;

    new-instance v6, Landroidx/picker/widget/a1;

    invoke-direct {v6, v5, v0}, Landroidx/picker/widget/a1;-><init>(ILjava/lang/Object;)V

    iput-object v6, v0, Landroidx/picker/widget/t1;->L0:Landroidx/picker/widget/a1;

    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0708a2

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    const v11, 0x7f0708a3

    invoke-virtual {v6, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v11

    const v12, 0x7f0708a1

    invoke-virtual {v6, v12}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v12

    int-to-float v12, v12

    int-to-float v13, v7

    div-float/2addr v12, v13

    iput v12, v0, Landroidx/picker/widget/t1;->r0:F

    sget-object v12, Ls1/a;->b:[I

    invoke-virtual {v2, v3, v12, v4, v4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v12

    const/4 v13, 0x2

    const/4 v14, -0x1

    invoke-virtual {v12, v13, v14}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v15

    iput v15, v0, Landroidx/picker/widget/t1;->e:I

    invoke-virtual {v12, v4, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v7

    iput v7, v0, Landroidx/picker/widget/t1;->f:I

    const/4 v8, 0x3

    invoke-virtual {v12, v8, v11}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v8

    iput v8, v0, Landroidx/picker/widget/t1;->g:I

    invoke-virtual {v12, v5, v14}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v11

    iput v11, v0, Landroidx/picker/widget/t1;->h:I

    invoke-virtual {v12}, Landroid/content/res/TypedArray;->recycle()V

    iget-object v11, v0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    invoke-static {v11, v12}, Landroidx/picker/widget/t1;->m(Ljava/util/Calendar;Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v11

    iput-object v11, v0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    iget-object v11, v0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    invoke-static {v11, v12}, Landroidx/picker/widget/t1;->m(Ljava/util/Calendar;Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v11

    iput-object v11, v0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    iget-object v12, v0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v12, v9}, Landroidx/picker/widget/t1;->m(Ljava/util/Calendar;Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v9

    iput-object v9, v0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    sget-object v12, Ls1/a;->a:[I

    invoke-virtual {v2, v3, v12, v4, v4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v3

    const/16 v12, 0x76e

    :try_start_0
    invoke-virtual {v3, v4, v12}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v12

    invoke-virtual {v11, v12, v4, v5}, Ljava/util/Calendar;->set(III)V

    const/16 v11, 0x834

    invoke-virtual {v3, v5, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v11

    const/16 v12, 0xb

    const/16 v10, 0x1f

    invoke-virtual {v9, v11, v12, v10}, Ljava/util/Calendar;->set(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    if-eq v15, v14, :cond_1

    if-eq v7, v14, :cond_1

    if-gt v15, v7, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "minHeight > maxHeight"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    if-eq v8, v14, :cond_3

    iget v3, v0, Landroidx/picker/widget/t1;->h:I

    if-eq v3, v14, :cond_3

    if-gt v8, v3, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "minWidth > maxWidth"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_1
    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v5, v7, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    iput v3, v0, Landroidx/picker/widget/t1;->J:I

    iget v3, v0, Landroidx/picker/widget/t1;->h:I

    if-ne v3, v14, :cond_4

    move v3, v5

    goto :goto_2

    :cond_4
    move v3, v4

    :goto_2
    iput-boolean v3, v0, Landroidx/picker/widget/t1;->i:Z

    new-instance v3, Landroid/util/TypedValue;

    invoke-direct {v3}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v8

    const v9, 0x7f04012f

    invoke-virtual {v8, v9, v3, v5}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v8, v3, Landroid/util/TypedValue;->resourceId:I

    const/4 v9, 0x0

    const v10, 0xffffff

    if-eqz v8, :cond_5

    sget-object v3, Lq0/p;->a:Ljava/lang/ThreadLocal;

    invoke-static {v6, v8, v9}, Lq0/j;->a(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)I

    move-result v3

    goto :goto_3

    :cond_5
    iget v3, v3, Landroid/util/TypedValue;->data:I

    :goto_3
    and-int/2addr v3, v10

    const/high16 v8, 0x33000000

    or-int/2addr v3, v8

    new-instance v8, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v8, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object v8, v0, Landroidx/picker/widget/t1;->s:Landroid/graphics/drawable/ColorDrawable;

    invoke-static/range {p2 .. p2}, Lk9/a;->a0(Landroid/content/Context;)Z

    move-result v3

    const v8, 0x3e4ccccd    # 0.2f

    if-nez v3, :cond_6

    iput v8, v0, Landroidx/picker/widget/t1;->y0:F

    iput v8, v0, Landroidx/picker/widget/t1;->z0:F

    :cond_6
    new-instance v3, Landroidx/picker/widget/s1;

    invoke-direct {v3, v4, v0}, Landroidx/picker/widget/s1;-><init>(ILjava/lang/Object;)V

    iput-object v3, v0, Landroidx/picker/widget/t1;->Z:Landroidx/picker/widget/s1;

    invoke-virtual {v1, v4}, Landroid/view/View;->setWillNotDraw(Z)V

    const-string v3, "layout_inflater"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/LayoutInflater;

    const v10, 0x7f0d01af

    invoke-virtual {v3, v10, v1, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    const v3, 0x7f0a0183

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, v0, Landroidx/picker/widget/t1;->d:Landroid/widget/EditText;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-static {v5}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, v0, Landroidx/picker/widget/t1;->q0:Landroid/graphics/Typeface;

    const-string v3, "sec-roboto-condensed-light"

    invoke-static {v3, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x22

    if-lt v10, v11, :cond_7

    const-string v10, "sec"

    invoke-static {v10, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    const/16 v11, 0x258

    invoke-static {v10, v11, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v10

    iput-object v10, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    goto :goto_4

    :cond_7
    const-string v10, "sec-roboto-light"

    invoke-static {v10, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    iput-object v10, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    :goto_4
    iget-object v10, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-virtual {v1, v10}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-virtual {v3, v1}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    iput-object v3, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    goto :goto_5

    :cond_8
    const-string v1, "sans-serif-thin"

    invoke-static {v1, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    :cond_9
    :goto_5
    iget-object v1, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-static {v1, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, v0, Landroidx/picker/widget/t1;->o0:Landroid/graphics/Typeface;

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-static {v1}, Ltm/a;->T(Landroid/content/res/Configuration;)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "theme_font_clock"

    invoke-static {v1, v3}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_a

    :try_start_1
    invoke-static {v1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_6

    :catch_0
    :cond_a
    move-object v1, v9

    :goto_6
    iput-object v1, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-static {v1, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, v0, Landroidx/picker/widget/t1;->o0:Landroid/graphics/Typeface;

    goto :goto_7

    :cond_b
    iput v8, v0, Landroidx/picker/widget/t1;->y0:F

    iput v8, v0, Landroidx/picker/widget/t1;->z0:F

    :cond_c
    :goto_7
    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/t1;->p()Z

    move-result v1

    if-eqz v1, :cond_d

    iget-object v1, v0, Landroidx/picker/widget/t1;->q0:Landroid/graphics/Typeface;

    iput-object v1, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-static {v1, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, v0, Landroidx/picker/widget/t1;->o0:Landroid/graphics/Typeface;

    :cond_d
    iget-object v1, v0, Landroidx/picker/widget/t1;->d:Landroid/widget/EditText;

    invoke-static {v1}, Lzn/a;->J(Landroid/view/View;)Z

    move-result v1

    iput-boolean v1, v0, Landroidx/picker/widget/t1;->m0:Z

    iget-object v1, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-static {v1, v5}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, v0, Landroidx/picker/widget/t1;->p0:Landroid/graphics/Typeface;

    iget-object v1, v0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v5, v7, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/t1;->L()V

    iget-object v1, v0, Landroidx/picker/widget/t1;->d:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v1

    iget-object v3, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;->a()[I

    move-result-object v3

    invoke-virtual {v1, v3, v14}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v1

    invoke-virtual/range {p2 .. p2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    sget-object v7, Lq0/p;->a:Ljava/lang/ThreadLocal;

    const v7, 0x7f0604ed

    invoke-static {v6, v7, v3}, Lq0/j;->a(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)I

    move-result v3

    iput v3, v0, Landroidx/picker/widget/t1;->k0:I

    iput v1, v0, Landroidx/picker/widget/t1;->j0:I

    invoke-static/range {p2 .. p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v6

    iput v6, v0, Landroidx/picker/widget/t1;->G:I

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v6

    mul-int/2addr v6, v13

    iput v6, v0, Landroidx/picker/widget/t1;->H:I

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v2

    div-int/lit8 v2, v2, 0x4

    iput v2, v0, Landroidx/picker/widget/t1;->I:I

    iget-object v2, v0, Landroidx/picker/widget/t1;->d:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/TextView;->getTextSize()F

    move-result v2

    float-to-int v2, v2

    iput v2, v0, Landroidx/picker/widget/t1;->j:I

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    int-to-float v2, v2

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v2, v0, Landroidx/picker/widget/t1;->j0:I

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    iput-object v6, v0, Landroidx/picker/widget/t1;->r:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->getAlpha()I

    move-result v2

    int-to-float v2, v2

    const/high16 v6, 0x437f0000    # 255.0f

    div-float/2addr v2, v6

    iput v2, v0, Landroidx/picker/widget/t1;->A0:F

    new-instance v2, Landroid/widget/Scroller;

    iget-object v6, v0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    iget-object v7, v0, Landroidx/picker/widget/t1;->v0:Landroid/view/animation/PathInterpolator;

    invoke-direct {v2, v6, v7, v5}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;Z)V

    iput-object v2, v0, Landroidx/picker/widget/t1;->h0:Landroid/widget/Scroller;

    new-instance v2, Landroid/widget/Scroller;

    iget-object v6, v0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-direct {v2, v6, v9, v5}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;Z)V

    iput-object v2, v0, Landroidx/picker/widget/t1;->i0:Landroid/widget/Scroller;

    iput-object v2, v0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    new-instance v2, Landroid/widget/Scroller;

    iget-object v6, v0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    new-instance v7, Landroid/view/animation/PathInterpolator;

    const v8, 0x3e99999a    # 0.3f

    const/4 v10, 0x0

    const v11, 0x3ecccccd    # 0.4f

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v7, v11, v10, v8, v12}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-direct {v2, v6, v7}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v2, v0, Landroidx/picker/widget/t1;->y:Landroid/widget/Scroller;

    new-instance v2, Landroid/widget/OverScroller;

    iget-object v6, v0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    new-instance v7, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v7}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-direct {v2, v6, v7}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v2, v0, Landroidx/picker/widget/t1;->x:Landroid/widget/OverScroller;

    new-instance v2, Landroidx/dynamicanimation/animation/p;

    invoke-direct {v2}, Landroidx/dynamicanimation/animation/p;-><init>()V

    new-instance v6, Landroidx/dynamicanimation/animation/q;

    invoke-direct {v6, v2}, Landroidx/dynamicanimation/animation/q;-><init>(Landroidx/dynamicanimation/animation/p;)V

    iput-object v6, v0, Landroidx/picker/widget/t1;->F0:Landroidx/dynamicanimation/animation/q;

    new-instance v2, Landroidx/dynamicanimation/animation/r;

    invoke-direct {v2}, Landroidx/dynamicanimation/animation/r;-><init>()V

    iput-object v2, v6, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v6, v2}, Landroidx/dynamicanimation/animation/k;->e(F)V

    iget-object v2, v0, Landroidx/picker/widget/t1;->K0:Landroidx/picker/widget/p1;

    invoke-virtual {v6, v2}, Landroidx/dynamicanimation/animation/k;->b(Landroidx/dynamicanimation/animation/i;)V

    iget-object v2, v0, Landroidx/picker/widget/t1;->L0:Landroidx/picker/widget/a1;

    invoke-virtual {v6, v2}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    iget-object v2, v6, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const/high16 v7, 0x40e00000    # 7.0f

    invoke-virtual {v2, v7}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iget-object v2, v6, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const v6, 0x3f7d70a4    # 0.99f

    invoke-virtual {v2, v6}, Landroidx/dynamicanimation/animation/r;->a(F)V

    sget-object v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;->h:Landroidx/picker/widget/l1;

    iget-object v6, v0, Landroidx/picker/widget/t1;->n:Landroidx/picker/widget/l1;

    if-ne v2, v6, :cond_e

    goto :goto_8

    :cond_e
    iput-object v2, v0, Landroidx/picker/widget/t1;->n:Landroidx/picker/widget/l1;

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/t1;->o()V

    :goto_8
    iget-object v2, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    iget-object v2, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v2}, Landroid/view/View;->getImportantForAccessibility()I

    move-result v2

    if-nez v2, :cond_f

    iget-object v2, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v2, v5}, Landroid/view/View;->setImportantForAccessibility(I)V

    :cond_f
    iget-object v2, v0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    const-string v6, "audio"

    invoke-virtual {v2, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;

    iput-object v2, v0, Landroidx/picker/widget/t1;->a0:Landroid/media/AudioManager;

    new-instance v2, Landroidx/picker/widget/c1;

    invoke-direct {v2, v9}, Landroidx/picker/widget/c1;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Landroidx/picker/widget/t1;->b0:Landroidx/picker/widget/c1;

    const/16 v2, 0x20

    invoke-static {v2}, Ltm/a;->n0(I)I

    move-result v2

    iput v2, v0, Landroidx/picker/widget/t1;->c0:I

    const-string v2, "SOUND_TIME_PICKER_SCROLL"

    invoke-static {v2}, Lk9/c;->H(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    if-eqz v2, :cond_10

    invoke-static {v9, v2}, Lk9/c;->u(Ljava/lang/Object;Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object v2

    instance-of v6, v2, Ljava/lang/Integer;

    if-eqz v6, :cond_10

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_9

    :cond_10
    move v2, v4

    :goto_9
    iput v2, v0, Landroidx/picker/widget/t1;->d0:I

    iget-object v2, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v2, v4}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    iget-object v2, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    const/high16 v6, 0x20000

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    iget-object v2, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v2, v4}, Landroid/view/View;->setDefaultFocusHighlightEnabled(Z)V

    const-string v2, ""

    iput-object v2, v0, Landroidx/picker/widget/t1;->c:Ljava/lang/String;

    iget-object v2, v0, Landroidx/picker/widget/t1;->d:Landroid/widget/EditText;

    invoke-static {v2}, Lzn/a;->W(Landroid/widget/EditText;)V

    iget-object v2, v0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    const-string v6, "accessibility"

    invoke-virtual {v2, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityManager;

    iput-object v2, v0, Landroidx/picker/widget/t1;->H0:Landroid/view/accessibility/AccessibilityManager;

    new-array v2, v13, [F

    iget v6, v0, Landroidx/picker/widget/t1;->x0:F

    aput v6, v2, v4

    iget v6, v0, Landroidx/picker/widget/t1;->y0:F

    aput v6, v2, v5

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, v0, Landroidx/picker/widget/t1;->C0:Landroid/animation/ValueAnimator;

    iget-object v6, v0, Landroidx/picker/widget/t1;->w0:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v2, v6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v6, 0xc8

    invoke-virtual {v2, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    const-wide/16 v8, 0x64

    invoke-virtual {v2, v8, v9}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    iget-object v10, v0, Landroidx/picker/widget/t1;->I0:Landroidx/picker/widget/o1;

    invoke-virtual {v2, v10}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-array v2, v13, [F

    iget v10, v0, Landroidx/picker/widget/t1;->y0:F

    aput v10, v2, v4

    iget v10, v0, Landroidx/picker/widget/t1;->x0:F

    aput v10, v2, v5

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, v0, Landroidx/picker/widget/t1;->B0:Landroid/animation/ValueAnimator;

    iget-object v10, v0, Landroidx/picker/widget/t1;->w0:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v2, v10}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v2, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v10, v0, Landroidx/picker/widget/t1;->I0:Landroidx/picker/widget/o1;

    invoke-virtual {v2, v10}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v2, Landroid/animation/ArgbEvaluator;

    invoke-direct {v2}, Landroid/animation/ArgbEvaluator;-><init>()V

    new-array v10, v13, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v5

    invoke-static {v2, v10}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, v0, Landroidx/picker/widget/t1;->D0:Landroid/animation/ValueAnimator;

    iget-object v10, v0, Landroidx/picker/widget/t1;->w0:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v2, v10}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v2, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v10, v0, Landroidx/picker/widget/t1;->J0:Landroidx/picker/widget/o1;

    invoke-virtual {v2, v10}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v2, Landroid/animation/ArgbEvaluator;

    invoke-direct {v2}, Landroid/animation/ArgbEvaluator;-><init>()V

    new-array v10, v13, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v10, v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v10, v5

    invoke-static {v2, v10}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, v0, Landroidx/picker/widget/t1;->E0:Landroid/animation/ValueAnimator;

    iget-object v2, v0, Landroidx/picker/widget/t1;->w0:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v1, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v8, v9}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    iget-object v0, v0, Landroidx/picker/widget/t1;->J0:Landroidx/picker/widget/o1;

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Ljava/text/DateFormatSymbols;

    invoke-direct {v0}, Ljava/text/DateFormatSymbols;-><init>()V

    invoke-virtual {v0}, Ljava/text/DateFormatSymbols;->getShortMonths()[Ljava/lang/String;

    new-instance v0, Ljava/text/DateFormatSymbols;

    invoke-direct {v0}, Ljava/text/DateFormatSymbols;-><init>()V

    invoke-virtual {v0}, Ljava/text/DateFormatSymbols;->getMonths()[Ljava/lang/String;

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    throw v0
.end method

.method public static m(Ljava/util/Calendar;Ljava/util/Locale;)Ljava/util/Calendar;
    .locals 2

    invoke-static {p1}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object p1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    :cond_0
    const/16 p0, 0xb

    const/16 v0, 0xc

    invoke-virtual {p1, p0, v0}, Ljava/util/Calendar;->set(II)V

    const/4 p0, 0x0

    invoke-virtual {p1, v0, p0}, Ljava/util/Calendar;->set(II)V

    const/16 v0, 0xd

    invoke-virtual {p1, v0, p0}, Ljava/util/Calendar;->set(II)V

    const/16 v0, 0xe

    invoke-virtual {p1, v0, p0}, Ljava/util/Calendar;->set(II)V

    return-object p1
.end method


# virtual methods
.method public final A(Z)V
    .locals 8

    iget-object v0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    iget-object v3, p0, Landroidx/picker/widget/t1;->d:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    int-to-float v6, v2

    iget v7, p0, Landroidx/picker/widget/t1;->r0:F

    mul-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, p0, Landroidx/picker/widget/t1;->s0:I

    sub-int/2addr v1, v4

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v2, v5

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v4, v1

    add-int/2addr v5, v2

    invoke-virtual {v3, v1, v2, v4, v5}, Landroid/view/View;->layout(IIII)V

    if-eqz p1, :cond_6

    iget-boolean p1, p0, Landroidx/picker/widget/t1;->f0:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/t1;->r(Landroid/widget/Scroller;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Landroidx/picker/widget/t1;->y:Landroid/widget/Scroller;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/t1;->r(Landroid/widget/Scroller;)Z

    :cond_0
    invoke-virtual {p0}, Landroidx/picker/widget/t1;->O()V

    :cond_1
    iget-boolean p1, p0, Landroidx/picker/widget/t1;->f0:Z

    if-nez p1, :cond_2

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->o()V

    :cond_2
    iget p1, p0, Landroidx/picker/widget/t1;->j:I

    mul-int/lit8 v1, p1, 0x3

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v6

    sub-int/2addr v4, v6

    sub-int/2addr v4, v1

    int-to-float v1, v4

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v1, v4

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v1, v4

    float-to-int v1, v1

    add-int/2addr p1, v1

    iput p1, p0, Landroidx/picker/widget/t1;->t:I

    iget v1, p0, Landroidx/picker/widget/t1;->s0:I

    if-le v1, p1, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result p1

    div-int/lit8 v1, p1, 0x3

    :cond_3
    iput v1, p0, Landroidx/picker/widget/t1;->t0:I

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result p1

    iget v1, p0, Landroidx/picker/widget/t1;->s0:I

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, p1

    iget p1, p0, Landroidx/picker/widget/t1;->t:I

    sub-int/2addr v1, p1

    iput v1, p0, Landroidx/picker/widget/t1;->u:I

    iput v1, p0, Landroidx/picker/widget/t1;->v:I

    iget-object p1, p0, Landroidx/picker/widget/t1;->r:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->descent()F

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    sub-float/2addr v1, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    invoke-virtual {p1}, Landroid/graphics/Paint;->descent()F

    move-result p1

    sub-float/2addr v1, p1

    float-to-int p1, v1

    invoke-virtual {v3}, Landroid/view/View;->getBaseline()I

    move-result v1

    iget v4, p0, Landroidx/picker/widget/t1;->s0:I

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v1, v4

    sub-int/2addr p1, v1

    check-cast v3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner$CustomEditText;

    iput p1, v3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner$CustomEditText;->e:I

    iget-boolean p1, p0, Landroidx/picker/widget/t1;->g0:Z

    if-eqz p1, :cond_4

    iget p1, p0, Landroidx/picker/widget/t1;->x0:F

    iput p1, p0, Landroidx/picker/widget/t1;->z0:F

    new-instance p1, Landroidx/picker/widget/n1;

    const/4 v1, 0x0

    invoke-direct {p1, v1, v1, p0}, Landroidx/picker/widget/n1;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    iput-boolean v1, p0, Landroidx/picker/widget/t1;->g0:Z

    :cond_4
    iget p1, p0, Landroidx/picker/widget/t1;->s0:I

    iget v0, p0, Landroidx/picker/widget/t1;->t:I

    if-le p1, v0, :cond_5

    iget p1, p0, Landroidx/picker/widget/t1;->t0:I

    iput p1, p0, Landroidx/picker/widget/t1;->N:I

    mul-int/lit8 p1, p1, 0x2

    iput p1, p0, Landroidx/picker/widget/t1;->O:I

    goto :goto_0

    :cond_5
    iput v2, p0, Landroidx/picker/widget/t1;->N:I

    iput v5, p0, Landroidx/picker/widget/t1;->O:I

    :cond_6
    :goto_0
    return-void
.end method

.method public final B(II)V
    .locals 5

    iget v0, p0, Landroidx/picker/widget/t1;->h:I

    invoke-virtual {p0, p1, v0}, Landroidx/picker/widget/t1;->q(II)I

    move-result v0

    iget v1, p0, Landroidx/picker/widget/t1;->f:I

    invoke-virtual {p0, p2, v1}, Landroidx/picker/widget/t1;->q(II)I

    move-result v1

    iget-object v2, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v2, v0, v1}, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;->c(II)V

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    const/4 v1, 0x0

    const/4 v3, -0x1

    iget v4, p0, Landroidx/picker/widget/t1;->g:I

    if-eq v4, v3, :cond_0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0, p1, v1}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result v0

    :cond_0
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    iget p0, p0, Landroidx/picker/widget/t1;->e:I

    if-eq p0, v3, :cond_1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p0, p2, v1}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result p1

    :cond_1
    invoke-virtual {v2, v0, p1}, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;->b(II)V

    return-void
.end method

.method public final C(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->l()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p0

    check-cast p0, Landroidx/picker/widget/q1;

    sget v0, Landroidx/picker/widget/q1;->e:I

    invoke-virtual {p0}, Landroidx/picker/widget/q1;->c()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final D(I)V
    .locals 1

    iget v0, p0, Landroidx/picker/widget/t1;->K:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Landroidx/picker/widget/t1;->K:I

    return-void
.end method

.method public final E(Landroid/view/MotionEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v1, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v1}, Landroid/view/View;->isEnabled()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_14

    iget-boolean v2, v0, Landroidx/picker/widget/t1;->f0:Z

    if-eqz v2, :cond_0

    goto/16 :goto_7

    :cond_0
    iget-object v2, v0, Landroidx/picker/widget/t1;->F:Landroid/view/VelocityTracker;

    if-nez v2, :cond_1

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    iput-object v2, v0, Landroidx/picker/widget/t1;->F:Landroid/view/VelocityTracker;

    :cond_1
    iget-object v2, v0, Landroidx/picker/widget/t1;->F:Landroid/view/VelocityTracker;

    move-object/from16 v4, p1

    invoke-virtual {v2, v4}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    iget v5, v0, Landroidx/picker/widget/t1;->G:I

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v2, v7, :cond_7

    if-eq v2, v6, :cond_3

    const/4 v1, 0x3

    if-eq v2, v1, :cond_2

    goto/16 :goto_6

    :cond_2
    invoke-virtual {v0, v3}, Landroidx/picker/widget/t1;->j(I)Z

    invoke-virtual {v0, v7}, Landroidx/picker/widget/t1;->N(Z)V

    invoke-virtual {v0, v3}, Landroidx/picker/widget/t1;->D(I)V

    goto/16 :goto_6

    :cond_3
    iget-boolean v2, v0, Landroidx/picker/widget/t1;->L:Z

    if-eqz v2, :cond_4

    goto/16 :goto_6

    :cond_4
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v4, v0, Landroidx/picker/widget/t1;->K:I

    if-eq v4, v7, :cond_5

    iget v1, v0, Landroidx/picker/widget/t1;->C:F

    sub-float v1, v2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-int v1, v1

    if-le v1, v5, :cond_6

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/t1;->I()V

    invoke-virtual {v0, v3}, Landroidx/picker/widget/t1;->N(Z)V

    invoke-virtual {v0, v7}, Landroidx/picker/widget/t1;->D(I)V

    goto :goto_0

    :cond_5
    iget v3, v0, Landroidx/picker/widget/t1;->E:F

    sub-float v3, v2, v3

    float-to-int v3, v3

    invoke-virtual {v0, v3}, Landroidx/picker/widget/t1;->J(I)V

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    :cond_6
    :goto_0
    iput v2, v0, Landroidx/picker/widget/t1;->E:F

    goto/16 :goto_6

    :cond_7
    iget-boolean v2, v0, Landroidx/picker/widget/t1;->l0:Z

    if-eqz v2, :cond_8

    iput-boolean v3, v0, Landroidx/picker/widget/t1;->l0:Z

    iget v2, v0, Landroidx/picker/widget/t1;->u:I

    iput v2, v0, Landroidx/picker/widget/t1;->v:I

    :cond_8
    iput-boolean v3, v0, Landroidx/picker/widget/t1;->U:Z

    iput-boolean v3, v0, Landroidx/picker/widget/t1;->V:Z

    iput-boolean v3, v0, Landroidx/picker/widget/t1;->W:Z

    iput v7, v0, Landroidx/picker/widget/t1;->Q:I

    const-wide/16 v8, 0x12c

    iput-wide v8, v0, Landroidx/picker/widget/t1;->o:J

    iget-object v2, v0, Landroidx/picker/widget/t1;->B:Landroidx/picker/widget/r1;

    if-eqz v2, :cond_9

    invoke-virtual {v1, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_9
    iget-object v2, v0, Landroidx/picker/widget/t1;->Z:Landroidx/picker/widget/s1;

    invoke-virtual {v2}, Landroidx/picker/widget/s1;->c()V

    iget-object v8, v0, Landroidx/picker/widget/t1;->F:Landroid/view/VelocityTracker;

    iget v9, v0, Landroidx/picker/widget/t1;->I:I

    int-to-float v9, v9

    const/16 v10, 0x3e8

    invoke-virtual {v8, v10, v9}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    invoke-virtual {v8}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v8

    float-to-int v8, v8

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    float-to-int v9, v9

    int-to-float v10, v9

    iget v11, v0, Landroidx/picker/widget/t1;->C:F

    sub-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    float-to-int v10, v10

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v11

    iget v12, v0, Landroidx/picker/widget/t1;->H:I

    if-le v11, v12, :cond_e

    if-gt v10, v5, :cond_a

    iget-boolean v2, v0, Landroidx/picker/widget/t1;->M:Z

    if-eqz v2, :cond_a

    iput-boolean v3, v0, Landroidx/picker/widget/t1;->M:Z

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/t1;->O()V

    invoke-virtual {v0, v3}, Landroidx/picker/widget/t1;->D(I)V

    goto/16 :goto_5

    :cond_a
    iget-object v2, v0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    if-lez v8, :cond_b

    iget-object v4, v0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-virtual {v2, v4}, Ljava/util/Calendar;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-virtual {v0, v7}, Landroidx/picker/widget/t1;->N(Z)V

    goto :goto_2

    :cond_b
    if-gez v8, :cond_c

    iget-object v4, v0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {v2, v4}, Ljava/util/Calendar;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-virtual {v0, v7}, Landroidx/picker/widget/t1;->N(Z)V

    goto :goto_2

    :cond_c
    iput v3, v0, Landroidx/picker/widget/t1;->z:I

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    iget v2, v0, Landroidx/picker/widget/t1;->v:I

    int-to-float v2, v2

    iput v2, v0, Landroidx/picker/widget/t1;->A:F

    int-to-float v2, v8

    iget-object v3, v0, Landroidx/picker/widget/t1;->F0:Landroidx/dynamicanimation/animation/q;

    iput v2, v3, Landroidx/dynamicanimation/animation/k;->a:F

    iget-object v2, v0, Landroidx/picker/widget/t1;->x:Landroid/widget/OverScroller;

    invoke-virtual {v2, v7}, Landroid/widget/OverScroller;->forceFinished(Z)V

    const/4 v10, 0x0

    iget v11, v0, Landroidx/picker/widget/t1;->v:I

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/high16 v16, -0x80000000

    const v17, 0x7fffffff

    move-object v9, v2

    move v13, v8

    invoke-virtual/range {v9 .. v17}, Landroid/widget/OverScroller;->fling(IIIIIIII)V

    invoke-virtual {v2}, Landroid/widget/OverScroller;->getFinalY()I

    move-result v2

    iget v4, v0, Landroidx/picker/widget/t1;->v:I

    add-int/2addr v2, v4

    int-to-float v2, v2

    iget v4, v0, Landroidx/picker/widget/t1;->t:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v4, v0, Landroidx/picker/widget/t1;->t:I

    mul-int/2addr v2, v4

    iget v5, v0, Landroidx/picker/widget/t1;->u:I

    add-int/2addr v2, v5

    if-lez v8, :cond_d

    add-int/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_1

    :cond_d
    neg-int v4, v4

    add-int/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_1
    int-to-float v2, v2

    iget v4, v0, Landroidx/picker/widget/t1;->v:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroidx/dynamicanimation/animation/k;->g(F)V

    iput-boolean v7, v0, Landroidx/picker/widget/t1;->G0:Z

    invoke-virtual {v3, v2}, Landroidx/dynamicanimation/animation/q;->k(F)V

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    :goto_2
    invoke-virtual {v0, v6}, Landroidx/picker/widget/t1;->D(I)V

    goto :goto_5

    :cond_e
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v11

    iget-wide v13, v0, Landroidx/picker/widget/t1;->D:J

    sub-long/2addr v11, v13

    if-gt v10, v5, :cond_12

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v1

    int-to-long v4, v1

    cmp-long v1, v11, v4

    if-gez v1, :cond_12

    iget-boolean v1, v0, Landroidx/picker/widget/t1;->M:Z

    if-eqz v1, :cond_f

    iput-boolean v3, v0, Landroidx/picker/widget/t1;->M:Z

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/t1;->O()V

    goto :goto_4

    :cond_f
    iget v1, v0, Landroidx/picker/widget/t1;->O:I

    if-le v9, v1, :cond_10

    invoke-virtual {v0, v7}, Landroidx/picker/widget/t1;->a(Z)V

    invoke-virtual {v2, v7}, Landroidx/picker/widget/s1;->b(I)V

    goto :goto_3

    :cond_10
    iget v1, v0, Landroidx/picker/widget/t1;->N:I

    if-ge v9, v1, :cond_11

    invoke-virtual {v0, v3}, Landroidx/picker/widget/t1;->a(Z)V

    invoke-virtual {v2, v6}, Landroidx/picker/widget/s1;->b(I)V

    goto :goto_3

    :cond_11
    invoke-virtual {v0, v10}, Landroidx/picker/widget/t1;->j(I)Z

    :goto_3
    invoke-virtual {v0, v7}, Landroidx/picker/widget/t1;->N(Z)V

    goto :goto_4

    :cond_12
    iget-boolean v1, v0, Landroidx/picker/widget/t1;->e0:Z

    if-eqz v1, :cond_13

    iput-boolean v3, v0, Landroidx/picker/widget/t1;->e0:Z

    :cond_13
    invoke-virtual {v0, v10}, Landroidx/picker/widget/t1;->j(I)Z

    invoke-virtual {v0, v7}, Landroidx/picker/widget/t1;->N(Z)V

    :goto_4
    iput-boolean v3, v0, Landroidx/picker/widget/t1;->u0:Z

    invoke-virtual {v0, v3}, Landroidx/picker/widget/t1;->D(I)V

    :goto_5
    iget-object v1, v0, Landroidx/picker/widget/t1;->F:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v1, 0x0

    iput-object v1, v0, Landroidx/picker/widget/t1;->F:Landroid/view/VelocityTracker;

    :goto_6
    return v7

    :cond_14
    :goto_7
    return v3
.end method

.method public final F(Z)V
    .locals 2

    iget-boolean p1, p0, Landroidx/picker/widget/t1;->f0:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    :cond_0
    iget-object p1, p0, Landroidx/picker/widget/t1;->y:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    :cond_1
    iget-object p1, p0, Landroidx/picker/widget/t1;->x:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p1, v0}, Landroid/widget/OverScroller;->forceFinished(Z)V

    :cond_2
    iget-object p1, p0, Landroidx/picker/widget/t1;->F0:Landroidx/dynamicanimation/animation/q;

    iget-boolean v0, p1, Landroidx/dynamicanimation/animation/k;->f:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroidx/dynamicanimation/animation/k;->c()V

    iput-boolean v1, p0, Landroidx/picker/widget/t1;->G0:Z

    :cond_3
    invoke-virtual {p0, v1}, Landroidx/picker/widget/t1;->j(I)Z

    :cond_4
    iget-object p1, p0, Landroidx/picker/widget/t1;->d:Landroid/widget/EditText;

    invoke-static {p1}, Lzn/a;->J(Landroid/view/View;)Z

    move-result p1

    iput-boolean p1, p0, Landroidx/picker/widget/t1;->m0:Z

    iget-object p1, p0, Landroidx/picker/widget/t1;->r:Landroid/graphics/Paint;

    iget v0, p0, Landroidx/picker/widget/t1;->j:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->L()V

    return-void
.end method

.method public final G()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/picker/widget/t1;->L:Z

    iput-boolean v0, p0, Landroidx/picker/widget/t1;->e0:Z

    return-void
.end method

.method public final H(JZ)V
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/t1;->B:Landroidx/picker/widget/r1;

    iget-object v1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/picker/widget/r1;

    const/4 v2, 0x0

    invoke-direct {v0, v2, p0}, Landroidx/picker/widget/r1;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Landroidx/picker/widget/t1;->B:Landroidx/picker/widget/r1;

    goto :goto_0

    :cond_0
    move-object v2, v1

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v2, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/picker/widget/t1;->l0:Z

    iput-boolean v0, p0, Landroidx/picker/widget/t1;->U:Z

    iget-object p0, p0, Landroidx/picker/widget/t1;->B:Landroidx/picker/widget/r1;

    iget v0, p0, Landroidx/picker/widget/r1;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iput-boolean p3, p0, Landroidx/picker/widget/r1;->h:Z

    goto :goto_2

    :goto_1
    iput-boolean p3, p0, Landroidx/picker/widget/r1;->h:Z

    :goto_2
    check-cast v1, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v1, p0, p1, p2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final I()V
    .locals 2

    iget-boolean v0, p0, Landroidx/picker/widget/t1;->l0:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Landroidx/picker/widget/t1;->l0:Z

    iget v0, p0, Landroidx/picker/widget/t1;->u:I

    iput v0, p0, Landroidx/picker/widget/t1;->v:I

    :cond_0
    iput-boolean v1, p0, Landroidx/picker/widget/t1;->U:Z

    iput-boolean v1, p0, Landroidx/picker/widget/t1;->V:Z

    iput-boolean v1, p0, Landroidx/picker/widget/t1;->W:Z

    const/4 v0, 0x1

    iput v0, p0, Landroidx/picker/widget/t1;->Q:I

    const-wide/16 v0, 0x12c

    iput-wide v0, p0, Landroidx/picker/widget/t1;->o:J

    iget-object v0, p0, Landroidx/picker/widget/t1;->B:Landroidx/picker/widget/r1;

    if-eqz v0, :cond_1

    iget-object v1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v1, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v1, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_1
    iget-object p0, p0, Landroidx/picker/widget/t1;->Z:Landroidx/picker/widget/s1;

    invoke-virtual {p0}, Landroidx/picker/widget/s1;->c()V

    return-void
.end method

.method public final J(I)V
    .locals 14

    if-eqz p1, :cond_9

    iget v0, p0, Landroidx/picker/widget/t1;->t:I

    if-gtz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    iget v0, p0, Landroidx/picker/widget/t1;->v:I

    add-int/2addr v0, p1

    iget v1, p0, Landroidx/picker/widget/t1;->u:I

    iget-object v2, p0, Landroidx/picker/widget/t1;->F0:Landroidx/dynamicanimation/animation/q;

    iget-object v3, p0, Landroidx/picker/widget/t1;->x:Landroid/widget/OverScroller;

    iget-object v4, p0, Landroidx/picker/widget/t1;->y:Landroid/widget/Scroller;

    const/4 v5, 0x0

    iget-object v6, p0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    const/4 v7, 0x2

    iget-object v8, p0, Landroidx/picker/widget/t1;->q:[Ljava/util/Calendar;

    if-le v0, v1, :cond_1

    aget-object v0, v8, v7

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v0

    if-gtz v0, :cond_1

    iget-object p1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-virtual {v4}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-virtual {v3}, Landroid/widget/OverScroller;->abortAnimation()V

    invoke-virtual {v2}, Landroidx/dynamicanimation/animation/k;->c()V

    iput-boolean v5, p0, Landroidx/picker/widget/t1;->G0:Z

    iget p1, p0, Landroidx/picker/widget/t1;->u:I

    iget v0, p0, Landroidx/picker/widget/t1;->v:I

    sub-int/2addr p1, v0

    :cond_1
    iget v0, p0, Landroidx/picker/widget/t1;->v:I

    add-int/2addr v0, p1

    iget v1, p0, Landroidx/picker/widget/t1;->u:I

    iget-object v9, p0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    if-ge v0, v1, :cond_2

    aget-object v0, v8, v7

    invoke-virtual {v0, v9}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v0

    if-ltz v0, :cond_2

    iget-object p1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-virtual {v4}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-virtual {v3}, Landroid/widget/OverScroller;->abortAnimation()V

    invoke-virtual {v2}, Landroidx/dynamicanimation/animation/k;->c()V

    iput-boolean v5, p0, Landroidx/picker/widget/t1;->G0:Z

    iget p1, p0, Landroidx/picker/widget/t1;->u:I

    iget v0, p0, Landroidx/picker/widget/t1;->v:I

    sub-int/2addr p1, v0

    :cond_2
    iget v0, p0, Landroidx/picker/widget/t1;->v:I

    add-int/2addr v0, p1

    iput v0, p0, Landroidx/picker/widget/t1;->v:I

    :cond_3
    :goto_0
    iget p1, p0, Landroidx/picker/widget/t1;->v:I

    iget v0, p0, Landroidx/picker/widget/t1;->u:I

    sub-int v0, p1, v0

    iget v1, p0, Landroidx/picker/widget/t1;->t0:I

    iget v2, p0, Landroidx/picker/widget/t1;->c0:I

    iget-object v3, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    iget-object v4, p0, Landroidx/picker/widget/t1;->b0:Landroidx/picker/widget/c1;

    iget v10, p0, Landroidx/picker/widget/t1;->d0:I

    iget-object v11, p0, Landroidx/picker/widget/t1;->a0:Landroid/media/AudioManager;

    const/4 v12, 0x1

    const/4 v13, 0x5

    if-lt v0, v1, :cond_6

    iget v0, p0, Landroidx/picker/widget/t1;->t:I

    sub-int/2addr p1, v0

    iput p1, p0, Landroidx/picker/widget/t1;->v:I

    array-length p1, v8

    sub-int/2addr p1, v12

    invoke-static {v8, v5, v8, v12, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-object p1, v8, v12

    invoke-virtual {p1}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Calendar;

    const/4 v0, -0x1

    invoke-virtual {p1, v13, v0}, Ljava/util/Calendar;->add(II)V

    aput-object p1, v8, v5

    invoke-virtual {p0, p1}, Landroidx/picker/widget/t1;->i(Ljava/util/Calendar;)V

    iget-boolean p1, p0, Landroidx/picker/widget/t1;->f0:Z

    if-nez p1, :cond_5

    aget-object p1, v8, v7

    invoke-virtual {p0, p1}, Landroidx/picker/widget/t1;->M(Ljava/util/Calendar;)V

    iput-boolean v12, p0, Landroidx/picker/widget/t1;->u0:Z

    iget p1, p0, Landroidx/picker/widget/t1;->X:I

    if-lez p1, :cond_4

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Landroidx/picker/widget/t1;->X:I

    goto :goto_1

    :cond_4
    invoke-virtual {v11, v10}, Landroid/media/AudioManager;->playSoundEffect(I)V

    iget-boolean p1, v4, Landroidx/picker/widget/c1;->h:Z

    if-nez p1, :cond_5

    check-cast v3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v3, v2}, Landroid/view/View;->performHapticFeedback(I)Z

    iput-boolean v12, v4, Landroidx/picker/widget/c1;->h:Z

    :cond_5
    :goto_1
    aget-object p1, v8, v7

    invoke-virtual {p1, v6}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result p1

    if-gtz p1, :cond_3

    iget p1, p0, Landroidx/picker/widget/t1;->u:I

    iput p1, p0, Landroidx/picker/widget/t1;->v:I

    goto :goto_0

    :cond_6
    :goto_2
    iget p1, p0, Landroidx/picker/widget/t1;->v:I

    iget v0, p0, Landroidx/picker/widget/t1;->u:I

    sub-int v0, p1, v0

    iget v1, p0, Landroidx/picker/widget/t1;->t0:I

    neg-int v1, v1

    if-gt v0, v1, :cond_9

    iget v0, p0, Landroidx/picker/widget/t1;->t:I

    add-int/2addr p1, v0

    iput p1, p0, Landroidx/picker/widget/t1;->v:I

    array-length p1, v8

    sub-int/2addr p1, v12

    invoke-static {v8, v12, v8, v5, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p1, v8

    add-int/lit8 p1, p1, -0x2

    aget-object p1, v8, p1

    invoke-virtual {p1}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Calendar;

    invoke-virtual {p1, v13, v12}, Ljava/util/Calendar;->add(II)V

    array-length v0, v8

    sub-int/2addr v0, v12

    aput-object p1, v8, v0

    invoke-virtual {p0, p1}, Landroidx/picker/widget/t1;->i(Ljava/util/Calendar;)V

    iget-boolean p1, p0, Landroidx/picker/widget/t1;->f0:Z

    if-nez p1, :cond_8

    aget-object p1, v8, v7

    invoke-virtual {p0, p1}, Landroidx/picker/widget/t1;->M(Ljava/util/Calendar;)V

    iput-boolean v12, p0, Landroidx/picker/widget/t1;->u0:Z

    iget p1, p0, Landroidx/picker/widget/t1;->X:I

    if-lez p1, :cond_7

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Landroidx/picker/widget/t1;->X:I

    goto :goto_3

    :cond_7
    invoke-virtual {v11, v10}, Landroid/media/AudioManager;->playSoundEffect(I)V

    iget-boolean p1, v4, Landroidx/picker/widget/c1;->h:Z

    if-nez p1, :cond_8

    move-object p1, v3

    check-cast p1, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p1, v2}, Landroid/view/View;->performHapticFeedback(I)Z

    iput-boolean v12, v4, Landroidx/picker/widget/c1;->h:Z

    :cond_8
    :goto_3
    aget-object p1, v8, v7

    invoke-virtual {p1, v9}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result p1

    if-ltz p1, :cond_6

    iget p1, p0, Landroidx/picker/widget/t1;->u:I

    iput p1, p0, Landroidx/picker/widget/t1;->v:I

    goto :goto_2

    :cond_9
    :goto_4
    return-void
.end method

.method public final K(Z)V
    .locals 0

    if-nez p1, :cond_0

    iget p1, p0, Landroidx/picker/widget/t1;->K:I

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->O()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/picker/widget/t1;->D(I)V

    :cond_0
    return-void
.end method

.method public final L()V
    .locals 2

    iget-boolean v0, p0, Landroidx/picker/widget/t1;->m0:Z

    iget-object v1, p0, Landroidx/picker/widget/t1;->d:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/picker/widget/t1;->p0:Landroid/graphics/Typeface;

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :goto_0
    return-void
.end method

.method public final M(Ljava/util/Calendar;)V
    .locals 4

    iget-object v0, p0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    if-ltz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p1

    :goto_0
    check-cast p1, Ljava/util/Calendar;

    iget-object v0, p0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    if-gtz v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p1

    :goto_1
    check-cast p1, Ljava/util/Calendar;

    iget-object v1, p0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Calendar;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    const/4 v2, 0x5

    invoke-virtual {p1, v2}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v1, v2, p1}, Ljava/util/Calendar;->set(II)V

    iget-object p1, p0, Landroidx/picker/widget/t1;->H0:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    iget-object v2, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Landroidx/picker/widget/t1;->f0:Z

    if-nez p1, :cond_3

    invoke-virtual {p0, v1}, Landroidx/picker/widget/t1;->n(Ljava/util/Calendar;)Ljava/util/Calendar;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v0

    if-gtz v0, :cond_2

    invoke-virtual {p0, p1}, Landroidx/picker/widget/t1;->k(Ljava/util/Calendar;)Ljava/lang/String;

    :cond_2
    move-object p1, v2

    check-cast p1, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->sendAccessibilityEvent(I)V

    :cond_3
    invoke-virtual {p0}, Landroidx/picker/widget/t1;->o()V

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final N(Z)V
    .locals 6

    iget-object v0, p0, Landroidx/picker/widget/t1;->C0:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Landroidx/picker/widget/t1;->E0:Landroid/animation/ValueAnimator;

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    iget-object p1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->getDuration()I

    move-result p1

    add-int/lit8 p1, p1, 0x64

    int-to-long v3, p1

    invoke-virtual {v0, v3, v4}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    iget-object p1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p0}, Landroid/widget/Scroller;->getDuration()I

    move-result v2

    :goto_0
    add-int/lit8 v2, v2, 0x64

    int-to-long p0, v2

    invoke-virtual {v1, p0, p1}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_1

    :cond_1
    const/4 p1, 0x2

    new-array v3, p1, [F

    iget v4, p0, Landroidx/picker/widget/t1;->z0:F

    aput v4, v3, v2

    iget v4, p0, Landroidx/picker/widget/t1;->x0:F

    const/4 v5, 0x1

    aput v4, v3, v5

    iget-object v4, p0, Landroidx/picker/widget/t1;->B0:Landroid/animation/ValueAnimator;

    invoke-virtual {v4, v3}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    new-array p1, p1, [I

    iget v3, p0, Landroidx/picker/widget/t1;->j0:I

    aput v3, p1, v2

    iget v2, p0, Landroidx/picker/widget/t1;->k0:I

    aput v2, p1, v5

    iget-object p0, p0, Landroidx/picker/widget/t1;->D0:Landroid/animation/ValueAnimator;

    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->start()V

    :goto_1
    return-void
.end method

.method public final O()V
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    iget-object v0, p0, Landroidx/picker/widget/t1;->y:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    iget-object v1, p0, Landroidx/picker/widget/t1;->x:Landroid/widget/OverScroller;

    invoke-virtual {v1}, Landroid/widget/OverScroller;->abortAnimation()V

    iget-object v1, p0, Landroidx/picker/widget/t1;->F0:Landroidx/dynamicanimation/animation/q;

    invoke-virtual {v1}, Landroidx/dynamicanimation/animation/k;->c()V

    const/4 v1, 0x0

    iput-boolean v1, p0, Landroidx/picker/widget/t1;->G0:Z

    iget-boolean v2, p0, Landroidx/picker/widget/t1;->f0:Z

    if-nez v2, :cond_0

    iget-object v2, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p0, v2}, Landroidx/picker/widget/t1;->r(Landroid/widget/Scroller;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0, v0}, Landroidx/picker/widget/t1;->r(Landroid/widget/Scroller;)Z

    :cond_0
    invoke-virtual {p0, v1}, Landroidx/picker/widget/t1;->j(I)Z

    return-void
.end method

.method public final a(Z)V
    .locals 7

    iget-object v0, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p0, v0}, Landroidx/picker/widget/t1;->r(Landroid/widget/Scroller;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Landroidx/picker/widget/t1;->y:Landroid/widget/Scroller;

    invoke-virtual {p0, v0}, Landroidx/picker/widget/t1;->r(Landroid/widget/Scroller;)Z

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Landroidx/picker/widget/t1;->z:I

    const/4 v1, 0x1

    iput v1, p0, Landroidx/picker/widget/t1;->Q:I

    iget-boolean v2, p0, Landroidx/picker/widget/t1;->U:Z

    if-eqz v2, :cond_1

    iput-boolean v0, p0, Landroidx/picker/widget/t1;->U:Z

    iput-boolean v1, p0, Landroidx/picker/widget/t1;->V:Z

    goto :goto_0

    :cond_1
    iget-boolean v2, p0, Landroidx/picker/widget/t1;->V:Z

    const/16 v3, 0xa

    if-eqz v2, :cond_4

    iput-boolean v0, p0, Landroidx/picker/widget/t1;->V:Z

    iput-boolean v1, p0, Landroidx/picker/widget/t1;->W:Z

    iget-object v0, p0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    rem-int/2addr v4, v3

    if-nez v4, :cond_2

    iput v3, p0, Landroidx/picker/widget/t1;->Q:I

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_3

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    rem-int/2addr v0, v3

    sub-int/2addr v3, v0

    iput v3, p0, Landroidx/picker/widget/t1;->Q:I

    goto :goto_0

    :cond_3
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    rem-int/2addr v0, v3

    iput v0, p0, Landroidx/picker/widget/t1;->Q:I

    goto :goto_0

    :cond_4
    iget-boolean v0, p0, Landroidx/picker/widget/t1;->W:Z

    if-eqz v0, :cond_5

    iput v3, p0, Landroidx/picker/widget/t1;->Q:I

    :cond_5
    :goto_0
    iget-boolean v0, p0, Landroidx/picker/widget/t1;->l0:Z

    if-eqz v0, :cond_6

    iput v1, p0, Landroidx/picker/widget/t1;->Q:I

    const-wide/16 v0, 0x12c

    iput-wide v0, p0, Landroidx/picker/widget/t1;->o:J

    const/16 v0, 0x64

    goto :goto_1

    :cond_6
    const/16 v0, 0x1f4

    :goto_1
    move v6, v0

    iget v0, p0, Landroidx/picker/widget/t1;->Q:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Landroidx/picker/widget/t1;->X:I

    if-eqz p1, :cond_7

    iget-object v1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget p1, p0, Landroidx/picker/widget/t1;->t:I

    neg-int p1, p1

    mul-int v5, p1, v0

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_2

    :cond_7
    iget-object v1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget p1, p0, Landroidx/picker/widget/t1;->t:I

    mul-int v5, p1, v0

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    :goto_2
    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b()V
    .locals 3

    iget-boolean v0, p0, Landroidx/picker/widget/t1;->G0:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, p0, Landroidx/picker/widget/t1;->y:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    iget v2, p0, Landroidx/picker/widget/t1;->z:I

    if-nez v2, :cond_2

    invoke-virtual {v0}, Landroid/widget/Scroller;->getStartY()I

    move-result v2

    iput v2, p0, Landroidx/picker/widget/t1;->z:I

    :cond_2
    iget v2, p0, Landroidx/picker/widget/t1;->z:I

    sub-int v2, v1, v2

    invoke-virtual {p0, v2}, Landroidx/picker/widget/t1;->J(I)V

    iput v1, p0, Landroidx/picker/widget/t1;->z:I

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    if-ne v0, v1, :cond_4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/picker/widget/t1;->D(I)V

    goto :goto_0

    :cond_3
    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_4
    :goto_0
    return-void
.end method

.method public final c()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    return p0
.end method

.method public final d()I
    .locals 5

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object v1, p0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    iget-object v3, p0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toDays(J)J

    move-result-wide v0

    long-to-int v0, v0

    add-int/lit8 v0, v0, 0x1

    iget p0, p0, Landroidx/picker/widget/t1;->t:I

    mul-int/2addr v0, p0

    return v0
.end method

.method public final e(Landroid/view/MotionEvent;)Z
    .locals 7

    iget-object v0, p0, Landroidx/picker/widget/t1;->H0:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iget v2, p0, Landroidx/picker/widget/t1;->N:I

    const/4 v3, 0x1

    if-gt v0, v2, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    iget v2, p0, Landroidx/picker/widget/t1;->O:I

    if-gt v2, v0, :cond_1

    const/4 v0, 0x3

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/16 v2, 0x100

    const/16 v4, 0x80

    const/4 v5, 0x7

    const/high16 v6, -0x80000000

    if-eq p1, v5, :cond_5

    const/16 v5, 0x9

    if-eq p1, v5, :cond_5

    const/16 v0, 0xa

    if-eq p1, v0, :cond_2

    return v1

    :cond_2
    iget p1, p0, Landroidx/picker/widget/t1;->P:I

    if-eq p1, v6, :cond_4

    if-ne p1, v6, :cond_3

    goto :goto_1

    :cond_3
    iput v6, p0, Landroidx/picker/widget/t1;->P:I

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->l()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p0

    check-cast p0, Landroidx/picker/widget/q1;

    invoke-virtual {p0, v6, v4}, Landroidx/picker/widget/q1;->h(II)V

    invoke-virtual {p0, p1, v2}, Landroidx/picker/widget/q1;->h(II)V

    :goto_1
    return v3

    :cond_4
    return v1

    :cond_5
    iget p1, p0, Landroidx/picker/widget/t1;->P:I

    if-ne p1, v0, :cond_6

    goto :goto_2

    :cond_6
    iput v0, p0, Landroidx/picker/widget/t1;->P:I

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->l()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p0

    check-cast p0, Landroidx/picker/widget/q1;

    invoke-virtual {p0, v0, v4}, Landroidx/picker/widget/q1;->h(II)V

    invoke-virtual {p0, p1, v2}, Landroidx/picker/widget/q1;->h(II)V

    :goto_2
    if-eq v0, v6, :cond_7

    move v1, v3

    :cond_7
    return v1
.end method

.method public final f(Landroid/view/KeyEvent;)Z
    .locals 10

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    iget-object v1, p0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    iget-object v2, p0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    const/4 v3, 0x3

    const/16 v4, 0x42

    iget-object v5, p0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eq p1, v4, :cond_d

    const/16 v9, 0xa0

    if-eq p1, v9, :cond_d

    iget-object v9, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    if-nez v0, :cond_13

    const/16 p0, 0x15

    if-eq p1, p0, :cond_2

    const/16 p0, 0x16

    if-eq p1, p0, :cond_0

    goto/16 :goto_0

    :cond_0
    check-cast v9, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v9, v4}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, v4}, Landroid/view/View;->requestFocus(I)Z

    :cond_1
    return v8

    :cond_2
    check-cast v9, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    const/16 p0, 0x11

    invoke-virtual {v9, p0}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1, p0}, Landroid/view/View;->requestFocus(I)Z

    :cond_3
    return v8

    :pswitch_1
    if-nez v0, :cond_b

    const/16 v0, 0x14

    if-ne p1, v0, :cond_7

    iget p1, p0, Landroidx/picker/widget/t1;->T:I

    if-eq p1, v8, :cond_6

    if-eq p1, v7, :cond_4

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v5, v2}, Ljava/util/Calendar;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    return v6

    :cond_5
    iput v3, p0, Landroidx/picker/widget/t1;->T:I

    check-cast v9, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v9}, Landroid/view/View;->invalidate()V

    return v8

    :cond_6
    iput v7, p0, Landroidx/picker/widget/t1;->T:I

    check-cast v9, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v9}, Landroid/view/View;->invalidate()V

    return v8

    :cond_7
    const/16 v0, 0x13

    if-ne p1, v0, :cond_13

    iget p1, p0, Landroidx/picker/widget/t1;->T:I

    if-eq p1, v7, :cond_9

    if-eq p1, v3, :cond_8

    goto/16 :goto_0

    :cond_8
    iput v7, p0, Landroidx/picker/widget/t1;->T:I

    check-cast v9, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v9}, Landroid/view/View;->invalidate()V

    return v8

    :cond_9
    invoke-virtual {v5, v1}, Ljava/util/Calendar;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    return v6

    :cond_a
    iput v8, p0, Landroidx/picker/widget/t1;->T:I

    check-cast v9, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v9}, Landroid/view/View;->invalidate()V

    return v8

    :cond_b
    if-ne v0, v8, :cond_13

    iget-object p1, p0, Landroidx/picker/widget/t1;->H0:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_13

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->l()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p1

    check-cast p1, Landroidx/picker/widget/q1;

    if-eqz p1, :cond_c

    iget p0, p0, Landroidx/picker/widget/t1;->T:I

    const/16 v0, 0x40

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v0, v1}, Landroidx/picker/widget/q1;->performAction(IILandroid/os/Bundle;)Z

    :cond_c
    return v8

    :cond_d
    :pswitch_2
    if-nez v0, :cond_13

    iget p1, p0, Landroidx/picker/widget/t1;->T:I

    if-ne p1, v7, :cond_e

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->O()V

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->I()V

    goto :goto_0

    :cond_e
    iget-object p1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-eqz p1, :cond_13

    iget p1, p0, Landroidx/picker/widget/t1;->T:I

    const/4 v0, 0x5

    if-eq p1, v8, :cond_11

    if-eq p1, v3, :cond_f

    goto :goto_0

    :cond_f
    invoke-virtual {p0, v6}, Landroidx/picker/widget/t1;->N(Z)V

    invoke-virtual {p0, v8}, Landroidx/picker/widget/t1;->a(Z)V

    invoke-virtual {v2}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Calendar;

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v5, p1}, Ljava/util/Calendar;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    iput v7, p0, Landroidx/picker/widget/t1;->T:I

    :cond_10
    invoke-virtual {p0, v8}, Landroidx/picker/widget/t1;->N(Z)V

    goto :goto_0

    :cond_11
    invoke-virtual {p0, v6}, Landroidx/picker/widget/t1;->N(Z)V

    invoke-virtual {p0, v6}, Landroidx/picker/widget/t1;->a(Z)V

    invoke-virtual {v1}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Calendar;

    invoke-virtual {p1, v0, v8}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v5, p1}, Ljava/util/Calendar;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    iput v7, p0, Landroidx/picker/widget/t1;->T:I

    :cond_12
    invoke-virtual {p0, v8}, Landroidx/picker/widget/t1;->N(Z)V

    :cond_13
    :goto_0
    return v6

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public final g(Landroid/view/MotionEvent;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/picker/widget/t1;->I()V

    :goto_0
    return-void
.end method

.method public final h(Landroid/view/MotionEvent;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/picker/widget/t1;->I()V

    :goto_0
    return-void
.end method

.method public final i(Ljava/util/Calendar;)V
    .locals 4

    iget-object v0, p0, Landroidx/picker/widget/t1;->p:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    if-ltz v1, :cond_3

    iget-object v1, p0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Landroidx/picker/widget/t1;->n:Landroidx/picker/widget/l1;

    if-nez v1, :cond_2

    new-instance p0, Landroid/icu/text/SimpleDateFormat;

    const-string v1, "EEE, MMM d"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/icu/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    iget-object v1, v1, Landroidx/picker/widget/l1;->a:[Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    const v3, 0x8001a

    iget-object p0, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-static {p0, v1, v2, v3}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_3
    :goto_0
    const-string p0, ""

    :goto_1
    invoke-virtual {v0, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final j(I)Z
    .locals 9

    iget v0, p0, Landroidx/picker/widget/t1;->u:I

    const/high16 v1, -0x80000000

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    return v2

    :cond_0
    iget v1, p0, Landroidx/picker/widget/t1;->v:I

    sub-int/2addr v0, v1

    if-eqz v0, :cond_4

    iput v2, p0, Landroidx/picker/widget/t1;->z:I

    iget-boolean v1, p0, Landroidx/picker/widget/t1;->u0:Z

    if-nez v1, :cond_1

    if-eqz p1, :cond_1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v1, p0, Landroidx/picker/widget/t1;->t:I

    if-ge p1, v1, :cond_1

    if-lez v0, :cond_2

    goto :goto_0

    :cond_1
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v1, p0, Landroidx/picker/widget/t1;->t:I

    div-int/lit8 v3, v1, 0x2

    if-le p1, v3, :cond_3

    if-lez v0, :cond_2

    :goto_0
    neg-int v1, v1

    :cond_2
    add-int/2addr v0, v1

    :cond_3
    move v7, v0

    iget-object v3, p0, Landroidx/picker/widget/t1;->y:Landroid/widget/Scroller;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v8, 0x12c

    invoke-virtual/range {v3 .. v8}, Landroid/widget/Scroller;->startScroll(IIIII)V

    iget-object p1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    iput-boolean v2, p0, Landroidx/picker/widget/t1;->u0:Z

    const/4 p0, 0x1

    return p0

    :cond_4
    iput-boolean v2, p0, Landroidx/picker/widget/t1;->u0:Z

    return v2
.end method

.method public final k(Ljava/util/Calendar;)Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/t1;->n:Landroidx/picker/widget/l1;

    if-nez v0, :cond_0

    new-instance p0, Landroid/icu/text/SimpleDateFormat;

    const-string v0, "EEE, MMM d"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/icu/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    const/16 p1, 0x1a

    iget-object p0, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-static {p0, v0, v1, p1}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final l()Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/t1;->Y:Landroidx/picker/widget/q1;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/picker/widget/q1;

    invoke-direct {v0, p0}, Landroidx/picker/widget/q1;-><init>(Landroidx/picker/widget/t1;)V

    iput-object v0, p0, Landroidx/picker/widget/t1;->Y:Landroidx/picker/widget/q1;

    :cond_0
    iget-object p0, p0, Landroidx/picker/widget/t1;->Y:Landroidx/picker/widget/q1;

    return-object p0
.end method

.method public final n(Ljava/util/Calendar;)Ljava/util/Calendar;
    .locals 8

    iget-object v0, p0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    const/4 v2, 0x5

    iget-object p0, p0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    if-lez v1, :cond_0

    invoke-virtual {p0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Calendar;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toDays(J)J

    move-result-wide v4

    long-to-int p1, v4

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toDays(J)J

    move-result-wide v3

    long-to-int p0, v3

    add-int/lit8 p0, p0, 0x1

    rem-int/2addr p1, p0

    invoke-virtual {v1, v2, p1}, Ljava/util/Calendar;->add(II)V

    return-object v1

    :cond_0
    invoke-virtual {p1, p0}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    if-gez v1, :cond_1

    invoke-virtual {v0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Calendar;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toDays(J)J

    move-result-wide v4

    long-to-int p1, v4

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toDays(J)J

    move-result-wide v3

    long-to-int p0, v3

    add-int/lit8 p0, p0, 0x1

    rem-int/2addr p1, p0

    neg-int p0, p1

    invoke-virtual {v1, v2, p0}, Ljava/util/Calendar;->add(II)V

    return-object v1

    :cond_1
    return-object p1
.end method

.method public final o()V
    .locals 5

    iget-object v0, p0, Landroidx/picker/widget/t1;->p:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Landroidx/picker/widget/t1;->q:[Ljava/util/Calendar;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    invoke-virtual {v2}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Calendar;

    add-int/lit8 v3, v0, -0x2

    const/4 v4, 0x5

    invoke-virtual {v2, v4, v3}, Ljava/util/Calendar;->add(II)V

    aput-object v2, v1, v0

    invoke-virtual {p0, v2}, Landroidx/picker/widget/t1;->i(Ljava/util/Calendar;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final p()Z
    .locals 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ar"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "fa"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "my"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method public final q(II)I
    .locals 3

    const/4 p0, -0x1

    if-ne p2, p0, :cond_0

    return p1

    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    const/high16 v1, -0x80000000

    const/high16 v2, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_3

    if-eqz v0, :cond_2

    if-ne v0, v2, :cond_1

    return p1

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Unknown measure mode: "

    invoke-static {p1, v0}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    return p0

    :cond_3
    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    return p0
.end method

.method public final r(Landroid/widget/Scroller;)Z
    .locals 5

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    invoke-virtual {p1}, Landroid/widget/Scroller;->getFinalY()I

    move-result v1

    invoke-virtual {p1}, Landroid/widget/Scroller;->getCurrY()I

    move-result p1

    sub-int/2addr v1, p1

    iget p1, p0, Landroidx/picker/widget/t1;->t:I

    const/4 v2, 0x0

    if-nez p1, :cond_0

    return v2

    :cond_0
    iget v3, p0, Landroidx/picker/widget/t1;->v:I

    add-int/2addr v3, v1

    iget v4, p0, Landroidx/picker/widget/t1;->u:I

    sub-int/2addr v4, v3

    if-eqz v4, :cond_3

    rem-int/2addr v4, p1

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v2, p0, Landroidx/picker/widget/t1;->t:I

    div-int/lit8 v3, v2, 0x2

    if-le p1, v3, :cond_2

    if-lez v4, :cond_1

    sub-int/2addr v4, v2

    goto :goto_0

    :cond_1
    add-int/2addr v4, v2

    :cond_2
    :goto_0
    add-int/2addr v1, v4

    invoke-virtual {p0, v1}, Landroidx/picker/widget/t1;->J(I)V

    return v0

    :cond_3
    return v2
.end method

.method public final s()V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object p0, p0, Landroidx/picker/widget/t1;->b0:Landroidx/picker/widget/c1;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void
.end method

.method public final t()V
    .locals 11

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->p()Z

    move-result v0

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/picker/widget/t1;->d:Landroid/widget/EditText;

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget-object v0, p0, Landroidx/picker/widget/t1;->q0:Landroid/graphics/Typeface;

    iput-object v0, p0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Landroidx/picker/widget/t1;->o0:Landroid/graphics/Typeface;

    iget-object v0, p0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-static {v0, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Landroidx/picker/widget/t1;->p0:Landroid/graphics/Typeface;

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->L()V

    return-void

    :cond_0
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->L()V

    iget-boolean v0, p0, Landroidx/picker/widget/t1;->i:Z

    if-nez v0, :cond_1

    goto/16 :goto_4

    :cond_1
    const/4 v0, 0x0

    move v5, v0

    move v4, v1

    :goto_0
    iget-object v6, p0, Landroidx/picker/widget/t1;->r:Landroid/graphics/Paint;

    const/16 v7, 0x9

    if-gt v4, v7, :cond_3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    new-array v8, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v1

    const-string v9, "%d"

    invoke-static {v7, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    cmpl-float v7, v6, v5

    if-lez v7, :cond_2

    move v5, v6

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    const/4 v3, 0x2

    int-to-float v3, v3

    mul-float/2addr v3, v5

    float-to-int v3, v3

    int-to-float v3, v3

    new-instance v4, Landroid/icu/text/DateFormatSymbols;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/icu/text/DateFormatSymbols;-><init>(Ljava/util/Locale;)V

    invoke-virtual {v4}, Landroid/icu/text/DateFormatSymbols;->getShortWeekdays()[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v8, v0

    move v7, v1

    :goto_1
    if-ge v7, v5, :cond_5

    aget-object v9, v4, v7

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v9

    cmpl-float v10, v9, v8

    if-lez v10, :cond_4

    move v8, v9

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_5
    new-instance v4, Landroid/icu/text/DateFormatSymbols;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/icu/text/DateFormatSymbols;-><init>(Ljava/util/Locale;)V

    invoke-virtual {v4}, Landroid/icu/text/DateFormatSymbols;->getShortMonths()[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    :goto_2
    if-ge v1, v5, :cond_7

    aget-object v7, v4, v1

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    cmpl-float v9, v7, v0

    if-lez v9, :cond_6

    move v0, v7

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_7
    const-string v1, " "

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v1, v4

    const-string v5, ","

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    add-float/2addr v3, v8

    add-float/2addr v3, v0

    add-float/2addr v3, v1

    add-float/2addr v3, v5

    float-to-int v0, v3

    invoke-virtual {v2}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    add-int/2addr v3, v1

    add-int/2addr v3, v0

    invoke-static {v2}, Lzn/a;->J(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {v6}, Lt5/f;->n(Landroid/graphics/Paint;)F

    move-result v0

    div-float/2addr v0, v4

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    mul-int/lit8 v0, v0, 0xd

    add-int/2addr v3, v0

    :cond_8
    iget v0, p0, Landroidx/picker/widget/t1;->h:I

    if-eq v0, v3, :cond_a

    iget v0, p0, Landroidx/picker/widget/t1;->g:I

    if-le v3, v0, :cond_9

    iput v3, p0, Landroidx/picker/widget/t1;->h:I

    goto :goto_3

    :cond_9
    iput v0, p0, Landroidx/picker/widget/t1;->h:I

    :goto_3
    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_a
    :goto_4
    return-void
.end method

.method public final u()V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/t1;->x:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    iget-object v0, p0, Landroidx/picker/widget/t1;->F0:Landroidx/dynamicanimation/animation/q;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/k;->c()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/picker/widget/t1;->G0:Z

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->I()V

    iget-object v0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object p0, p0, Landroidx/picker/widget/t1;->b0:Landroidx/picker/widget/c1;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void
.end method

.method public final v(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v3

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v4

    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v5

    sub-int v4, v3, v4

    int-to-float v4, v4

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    iget v7, v0, Landroidx/picker/widget/t1;->v:I

    iget v8, v0, Landroidx/picker/widget/t1;->t:I

    sub-int/2addr v7, v8

    int-to-float v7, v7

    iget-object v8, v0, Landroidx/picker/widget/t1;->s:Landroid/graphics/drawable/ColorDrawable;

    const/4 v9, 0x0

    if-eqz v8, :cond_3

    iget v10, v0, Landroidx/picker/widget/t1;->K:I

    if-nez v10, :cond_3

    iget v10, v0, Landroidx/picker/widget/t1;->T:I

    const/4 v11, 0x1

    if-eq v10, v11, :cond_2

    const/4 v11, 0x2

    if-eq v10, v11, :cond_1

    const/4 v11, 0x3

    if-eq v10, v11, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Landroid/view/View;->getDrawableState()[I

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    iget v2, v0, Landroidx/picker/widget/t1;->O:I

    invoke-virtual {v8, v9, v2, v3, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v8, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->getDrawableState()[I

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    iget v2, v0, Landroidx/picker/widget/t1;->N:I

    iget v10, v0, Landroidx/picker/widget/t1;->O:I

    invoke-virtual {v8, v9, v2, v3, v10}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v8, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Landroid/view/View;->getDrawableState()[I

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    iget v2, v0, Landroidx/picker/widget/t1;->N:I

    invoke-virtual {v8, v9, v9, v3, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v8, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_3
    :goto_0
    iget-object v2, v0, Landroidx/picker/widget/t1;->q:[Ljava/util/Calendar;

    array-length v8, v2

    move v10, v9

    :goto_1
    if-ge v10, v8, :cond_7

    aget-object v11, v2, v10

    iget-object v12, v0, Landroidx/picker/widget/t1;->p:Ljava/util/HashMap;

    invoke-virtual {v12, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    iget v12, v0, Landroidx/picker/widget/t1;->z0:F

    iget v13, v0, Landroidx/picker/widget/t1;->y0:F

    cmpg-float v14, v12, v13

    if-gez v14, :cond_4

    move v12, v13

    :cond_4
    iget-object v13, v0, Landroidx/picker/widget/t1;->r:Landroid/graphics/Paint;

    invoke-virtual {v13}, Landroid/graphics/Paint;->descent()F

    move-result v14

    invoke-virtual {v13}, Landroid/graphics/Paint;->ascent()F

    move-result v15

    sub-float/2addr v14, v15

    div-float/2addr v14, v6

    add-float/2addr v14, v7

    invoke-virtual {v13}, Landroid/graphics/Paint;->descent()F

    move-result v15

    sub-float/2addr v14, v15

    float-to-int v14, v14

    iget v15, v0, Landroidx/picker/widget/t1;->N:I

    iget v9, v0, Landroidx/picker/widget/t1;->u:I

    sub-int v6, v15, v9

    int-to-float v6, v6

    cmpl-float v6, v7, v6

    move-object/from16 v16, v2

    iget v2, v0, Landroidx/picker/widget/t1;->A0:F

    const/high16 v17, 0x437f0000    # 255.0f

    if-ltz v6, :cond_6

    iget v6, v0, Landroidx/picker/widget/t1;->O:I

    add-int/2addr v9, v6

    int-to-float v9, v9

    cmpg-float v9, v7, v9

    if-gtz v9, :cond_6

    add-int/2addr v15, v6

    int-to-float v6, v15

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v6, v9

    cmpg-float v6, v7, v6

    if-gtz v6, :cond_5

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v6, v0, Landroidx/picker/widget/t1;->N:I

    iget v15, v0, Landroidx/picker/widget/t1;->O:I

    const/4 v9, 0x0

    invoke-virtual {v1, v9, v6, v3, v15}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    iget v6, v0, Landroidx/picker/widget/t1;->j0:I

    invoke-virtual {v13, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v6, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-virtual {v13, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    int-to-float v6, v14

    invoke-virtual {v1, v11, v4, v6, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v14, v0, Landroidx/picker/widget/t1;->N:I

    invoke-virtual {v1, v9, v9, v3, v14}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    iget-object v9, v0, Landroidx/picker/widget/t1;->o0:Landroid/graphics/Typeface;

    invoke-virtual {v13, v9}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    mul-float v12, v12, v17

    mul-float/2addr v12, v2

    float-to-int v2, v12

    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {v1, v11, v4, v6, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    const/4 v15, 0x0

    goto :goto_2

    :cond_5
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v6, v0, Landroidx/picker/widget/t1;->N:I

    iget v9, v0, Landroidx/picker/widget/t1;->O:I

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v6, v3, v9}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    iget-object v6, v0, Landroidx/picker/widget/t1;->n0:Landroid/graphics/Typeface;

    invoke-virtual {v13, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v6, v0, Landroidx/picker/widget/t1;->j0:I

    invoke-virtual {v13, v6}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v6, v14

    invoke-virtual {v1, v11, v4, v6, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v9, v0, Landroidx/picker/widget/t1;->O:I

    invoke-virtual {v1, v15, v9, v3, v5}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    mul-float v12, v12, v17

    mul-float/2addr v12, v2

    float-to-int v2, v12

    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Landroidx/picker/widget/t1;->o0:Landroid/graphics/Typeface;

    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v1, v11, v4, v6, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_2

    :cond_6
    const/4 v15, 0x0

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    mul-float v12, v12, v17

    mul-float/2addr v12, v2

    float-to-int v2, v12

    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Landroidx/picker/widget/t1;->o0:Landroid/graphics/Typeface;

    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    int-to-float v2, v14

    invoke-virtual {v1, v11, v4, v2, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :goto_2
    iget v2, v0, Landroidx/picker/widget/t1;->t:I

    int-to-float v2, v2

    add-float/2addr v7, v2

    add-int/lit8 v10, v10, 0x1

    move v9, v15

    move-object/from16 v2, v16

    const/high16 v6, 0x40000000    # 2.0f

    goto/16 :goto_1

    :cond_7
    return-void
.end method

.method public final w(Z)V
    .locals 5

    const/4 v0, 0x0

    iget-object v1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    iget-object v2, p0, Landroidx/picker/widget/t1;->H0:Landroid/view/accessibility/AccessibilityManager;

    if-nez p1, :cond_1

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->l()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p1

    check-cast p1, Landroidx/picker/widget/q1;

    if-eqz p1, :cond_0

    iget v2, p0, Landroidx/picker/widget/t1;->T:I

    const/16 v3, 0x80

    invoke-virtual {p1, v2, v3, v0}, Landroidx/picker/widget/q1;->performAction(IILandroid/os/Bundle;)Z

    :cond_0
    const/4 p1, -0x1

    iput p1, p0, Landroidx/picker/widget/t1;->T:I

    const/high16 p1, -0x80000000

    iput p1, p0, Landroidx/picker/widget/t1;->P:I

    goto :goto_0

    :cond_1
    iget-object p1, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    const-string v3, "input_method"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_2

    move-object v3, v1

    check-cast v3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v3}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_2
    const/4 p1, 0x1

    iput p1, p0, Landroidx/picker/widget/t1;->T:I

    iget-object p1, p0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    iget-object v3, p0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-virtual {p1, v3}, Ljava/util/Calendar;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x2

    iput p1, p0, Landroidx/picker/widget/t1;->T:I

    :cond_3
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->l()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p1

    check-cast p1, Landroidx/picker/widget/q1;

    if-eqz p1, :cond_4

    iget p0, p0, Landroidx/picker/widget/t1;->T:I

    const/16 v2, 0x40

    invoke-virtual {p1, p0, v2, v0}, Landroidx/picker/widget/q1;->performAction(IILandroid/os/Bundle;)Z

    :cond_4
    :goto_0
    check-cast v1, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final x(Landroid/view/MotionEvent;)Z
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Landroidx/picker/widget/t1;->f0:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v2, 0x8

    if-ne v0, v2, :cond_2

    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p1

    const/4 v0, 0x0

    cmpl-float v2, p1, v0

    if-eqz v2, :cond_2

    invoke-virtual {p0, v1}, Landroidx/picker/widget/t1;->N(Z)V

    cmpg-float p1, p1, v0

    const/4 v0, 0x1

    if-gez p1, :cond_1

    move v1, v0

    :cond_1
    invoke-virtual {p0, v1}, Landroidx/picker/widget/t1;->a(Z)V

    invoke-virtual {p0, v0}, Landroidx/picker/widget/t1;->N(Z)V

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public final y(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 6

    const-class v0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setScrollable(Z)V

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object v1, p0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    iget-object v3, p0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    sub-long/2addr v1, v4

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toDays(J)J

    move-result-wide v1

    long-to-int v1, v1

    iget v2, p0, Landroidx/picker/widget/t1;->t:I

    mul-int/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityRecord;->setScrollY(I)V

    iget-object v1, p0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toDays(J)J

    move-result-wide v0

    long-to-int v0, v0

    iget p0, p0, Landroidx/picker/widget/t1;->t:I

    mul-int/2addr v0, p0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setMaxScrollY(I)V

    return-void
.end method

.method public final z(Landroid/view/MotionEvent;)Z
    .locals 6

    iget-object v0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    iget-boolean v1, p0, Landroidx/picker/widget/t1;->f0:Z

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-nez v1, :cond_a

    invoke-virtual {p0}, Landroidx/picker/widget/t1;->I()V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Landroidx/picker/widget/t1;->C:F

    iput v1, p0, Landroidx/picker/widget/t1;->E:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v3

    iput-wide v3, p0, Landroidx/picker/widget/t1;->D:J

    iput-boolean v2, p0, Landroidx/picker/widget/t1;->L:Z

    iput-boolean v2, p0, Landroidx/picker/widget/t1;->M:Z

    iput-boolean v2, p0, Landroidx/picker/widget/t1;->u0:Z

    iget p1, p0, Landroidx/picker/widget/t1;->C:F

    iget v1, p0, Landroidx/picker/widget/t1;->N:I

    int-to-float v1, v1

    cmpg-float v1, p1, v1

    iget-object v3, p0, Landroidx/picker/widget/t1;->Z:Landroidx/picker/widget/s1;

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-gez v1, :cond_1

    invoke-virtual {p0, v2}, Landroidx/picker/widget/t1;->N(Z)V

    iget p1, p0, Landroidx/picker/widget/t1;->K:I

    if-nez p1, :cond_2

    invoke-virtual {v3, v4}, Landroidx/picker/widget/s1;->a(I)V

    goto :goto_0

    :cond_1
    iget v1, p0, Landroidx/picker/widget/t1;->O:I

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    invoke-virtual {p0, v2}, Landroidx/picker/widget/t1;->N(Z)V

    iget p1, p0, Landroidx/picker/widget/t1;->K:I

    if-nez p1, :cond_2

    invoke-virtual {v3, v5}, Landroidx/picker/widget/s1;->a(I)V

    :cond_2
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v5}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    iget-object p1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    iget-object v0, p0, Landroidx/picker/widget/t1;->y:Landroid/widget/Scroller;

    if-nez p1, :cond_4

    iget-object p1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p1, v5}, Landroid/widget/Scroller;->forceFinished(Z)V

    invoke-virtual {v0, v5}, Landroid/widget/Scroller;->forceFinished(Z)V

    iget p1, p0, Landroidx/picker/widget/t1;->K:I

    if-ne p1, v4, :cond_3

    iget-object p1, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    :cond_3
    invoke-virtual {p0, v2}, Landroidx/picker/widget/t1;->D(I)V

    goto :goto_1

    :cond_4
    iget-object p1, p0, Landroidx/picker/widget/t1;->F0:Landroidx/dynamicanimation/animation/q;

    iget-boolean v1, p1, Landroidx/dynamicanimation/animation/k;->f:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Landroidx/picker/widget/t1;->x:Landroid/widget/OverScroller;

    invoke-virtual {v1, v5}, Landroid/widget/OverScroller;->forceFinished(Z)V

    invoke-virtual {v0, v5}, Landroid/widget/Scroller;->forceFinished(Z)V

    invoke-virtual {p1}, Landroidx/dynamicanimation/animation/k;->c()V

    iput-boolean v2, p0, Landroidx/picker/widget/t1;->G0:Z

    iget p1, p0, Landroidx/picker/widget/t1;->K:I

    if-ne p1, v4, :cond_5

    invoke-virtual {v1}, Landroid/widget/OverScroller;->abortAnimation()V

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    :cond_5
    invoke-virtual {p0, v2}, Landroidx/picker/widget/t1;->D(I)V

    goto :goto_1

    :cond_6
    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p0, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {p0, v5}, Landroid/widget/Scroller;->forceFinished(Z)V

    invoke-virtual {v0, v5}, Landroid/widget/Scroller;->forceFinished(Z)V

    goto :goto_1

    :cond_7
    iget p1, p0, Landroidx/picker/widget/t1;->C:F

    iget v0, p0, Landroidx/picker/widget/t1;->N:I

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_8

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result p1

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1, v2}, Landroidx/picker/widget/t1;->H(JZ)V

    goto :goto_1

    :cond_8
    iget v0, p0, Landroidx/picker/widget/t1;->O:I

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_9

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result p1

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1, v5}, Landroidx/picker/widget/t1;->H(JZ)V

    goto :goto_1

    :cond_9
    iput-boolean v5, p0, Landroidx/picker/widget/t1;->M:Z

    :goto_1
    return v5

    :cond_a
    :goto_2
    return v2
.end method
