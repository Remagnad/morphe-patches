.class public final Landroidx/picker/widget/e1;
.super Landroidx/picker/widget/k1;
.source "SourceFile"


# static fields
.field public static final c1:[C


# instance fields
.field public A:I

.field public A0:Landroid/graphics/Typeface;

.field public B:I

.field public B0:Landroid/graphics/Typeface;

.field public C:Landroid/widget/Scroller;

.field public final C0:Landroid/graphics/Typeface;

.field public final D:Landroid/widget/OverScroller;

.field public final D0:F

.field public final E:Landroid/widget/Scroller;

.field public E0:I

.field public F:I

.field public F0:I

.field public G:F

.field public G0:Z

.field public H:Landroidx/picker/widget/y0;

.field public final H0:Landroid/view/animation/PathInterpolator;

.field public I:Landroidx/picker/widget/y0;

.field public final I0:Landroid/view/animation/PathInterpolator;

.field public J:F

.field public final J0:F

.field public K:F

.field public final K0:F

.field public L:Landroid/view/VelocityTracker;

.field public final L0:F

.field public final M:I

.field public M0:F

.field public final N:I

.field public final N0:Landroid/animation/ValueAnimator;

.field public final O:I

.field public final O0:Landroid/animation/ValueAnimator;

.field public P:Z

.field public final P0:Landroid/animation/ValueAnimator;

.field public Q:Z

.field public final Q0:Landroid/animation/ValueAnimator;

.field public final R:I

.field public final R0:Landroidx/dynamicanimation/animation/q;

.field public S:I

.field public S0:Z

.field public T:Z

.field public T0:F

.field public U:Z

.field public final U0:I

.field public V:Z

.field public V0:Ljava/lang/String;

.field public W:I

.field public W0:Landroid/widget/Toast;

.field public X:I

.field public final X0:Landroid/view/accessibility/AccessibilityManager;

.field public Y:I

.field public final Y0:Landroidx/picker/widget/z0;

.field public Z:Z

.field public final Z0:Landroidx/picker/widget/z0;

.field public a0:Z

.field public final a1:Landroidx/picker/widget/p1;

.field public b0:I

.field public final b1:Landroidx/picker/widget/a1;

.field public c:Ljava/lang/String;

.field public c0:Landroidx/picker/widget/b1;

.field public d:Ljava/lang/String;

.field public final d0:Landroidx/picker/widget/s1;

.field public final e:Landroid/widget/EditText;

.field public e0:Z

.field public final f:I

.field public f0:Z

.field public final g:I

.field public g0:Z

.field public final h:I

.field public final h0:Landroid/media/AudioManager;

.field public i:I

.field public final i0:Landroidx/picker/widget/c1;

.field public final j:Z

.field public final j0:I

.field public k:I

.field public final k0:I

.field public l:[Ljava/lang/String;

.field public l0:Z

.field public m:I

.field public m0:Z

.field public n:I

.field public n0:Z

.field public o:I

.field public final o0:Landroid/widget/Scroller;

.field public p:I

.field public final p0:Landroid/widget/Scroller;

.field public q:Z

.field public q0:I

.field public r:Z

.field public r0:I

.field public s:Landroidx/picker/widget/v0;

.field public s0:I

.field public t:Landroidx/picker/widget/t0;

.field public t0:I

.field public u:Landroidx/picker/widget/s0;

.field public u0:I

.field public final v:Landroid/util/SparseArray;

.field public v0:Z

.field public final w:[I

.field public w0:Z

.field public final x:Landroid/graphics/Paint;

.field public x0:Z

.field public final y:Landroid/graphics/drawable/ColorDrawable;

.field public y0:Z

.field public z:I

.field public z0:Landroid/graphics/Typeface;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x46

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Landroidx/picker/widget/e1;->c1:[C

    return-void

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x660s
        0x661s
        0x662s
        0x663s
        0x664s
        0x665s
        0x666s
        0x667s
        0x668s
        0x669s
        0x6f0s
        0x6f1s
        0x6f2s
        0x6f3s
        0x6f4s
        0x6f5s
        0x6f6s
        0x6f7s
        0x6f8s
        0x6f9s
        0x966s
        0x967s
        0x968s
        0x969s
        0x96as
        0x96bs
        0x96cs
        0x96ds
        0x96es
        0x96fs
        0x9e6s
        0x9e7s
        0x9e8s
        0x9e9s
        0x9eas
        0x9ebs
        0x9ecs
        0x9eds
        0x9ees
        0x9efs
        0xce6s
        0xce7s
        0xce8s
        0xce9s
        0xceas
        0xcebs
        0xcecs
        0xceds
        0xcees
        0xcefs
        0x1040s
        0x1041s
        0x1042s
        0x1043s
        0x1044s
        0x1045s
        0x1046s
        0x1047s
        0x1048s
        0x1049s
    .end array-data
.end method

.method public constructor <init>(Landroidx/picker/widget/SeslNumberPicker;Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 12

    invoke-direct {p0, p1, p2}, Landroidx/picker/widget/k1;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    const/4 v0, 0x1

    iput v0, p0, Landroidx/picker/widget/e1;->p:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->q:Z

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->r:Z

    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Landroidx/picker/widget/e1;->v:Landroid/util/SparseArray;

    const/4 v2, 0x5

    new-array v2, v2, [I

    iput-object v2, p0, Landroidx/picker/widget/e1;->w:[I

    const/high16 v2, -0x80000000

    iput v2, p0, Landroidx/picker/widget/e1;->A:I

    iput-boolean v0, p0, Landroidx/picker/widget/e1;->Q:Z

    iput v1, p0, Landroidx/picker/widget/e1;->S:I

    iput-boolean v0, p0, Landroidx/picker/widget/e1;->f0:Z

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->l0:Z

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->m0:Z

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->n0:Z

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->v0:Z

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->w0:Z

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->G0:Z

    new-instance v2, Landroid/view/animation/PathInterpolator;

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    const v5, 0x3ecccccd    # 0.4f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    iput-object v2, p0, Landroidx/picker/widget/e1;->H0:Landroid/view/animation/PathInterpolator;

    new-instance v2, Landroid/view/animation/PathInterpolator;

    const v3, 0x3e2e147b    # 0.17f

    const v7, 0x3f547ae1    # 0.83f

    invoke-direct {v2, v3, v3, v7, v7}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    iput-object v2, p0, Landroidx/picker/widget/e1;->I0:Landroid/view/animation/PathInterpolator;

    iput v5, p0, Landroidx/picker/widget/e1;->J0:F

    const v2, 0x3dcccccd    # 0.1f

    iput v2, p0, Landroidx/picker/widget/e1;->K0:F

    iput v6, p0, Landroidx/picker/widget/e1;->L0:F

    iput v2, p0, Landroidx/picker/widget/e1;->M0:F

    const/16 v2, 0x6a4

    iput v2, p0, Landroidx/picker/widget/e1;->U0:I

    new-instance v2, Landroidx/picker/widget/z0;

    invoke-direct {v2, p0, v1}, Landroidx/picker/widget/z0;-><init>(Landroidx/picker/widget/e1;I)V

    iput-object v2, p0, Landroidx/picker/widget/e1;->Y0:Landroidx/picker/widget/z0;

    new-instance v2, Landroidx/picker/widget/z0;

    invoke-direct {v2, p0, v0}, Landroidx/picker/widget/z0;-><init>(Landroidx/picker/widget/e1;I)V

    iput-object v2, p0, Landroidx/picker/widget/e1;->Z0:Landroidx/picker/widget/z0;

    new-instance v2, Landroidx/picker/widget/p1;

    invoke-direct {v2, v0, p0}, Landroidx/picker/widget/p1;-><init>(ILjava/lang/Object;)V

    iput-object v2, p0, Landroidx/picker/widget/e1;->a1:Landroidx/picker/widget/p1;

    new-instance v2, Landroidx/picker/widget/a1;

    invoke-direct {v2, v1, p0}, Landroidx/picker/widget/a1;-><init>(ILjava/lang/Object;)V

    iput-object v2, p0, Landroidx/picker/widget/e1;->b1:Landroidx/picker/widget/a1;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0708a2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const v7, 0x7f0708a3

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    const v8, 0x7f0708a1

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    int-to-float v8, v8

    int-to-float v9, v3

    div-float/2addr v8, v9

    iput v8, p0, Landroidx/picker/widget/e1;->D0:F

    sget-object v8, Ls1/a;->b:[I

    invoke-virtual {p2, p3, v8, v1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p3

    const/4 v8, 0x2

    const/4 v9, -0x1

    invoke-virtual {p3, v8, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v10

    iput v10, p0, Landroidx/picker/widget/e1;->f:I

    invoke-virtual {p3, v1, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    iput v3, p0, Landroidx/picker/widget/e1;->g:I

    const/4 v11, 0x3

    invoke-virtual {p3, v11, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v7

    iput v7, p0, Landroidx/picker/widget/e1;->h:I

    invoke-virtual {p3, v0, v9}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v11

    iput v11, p0, Landroidx/picker/widget/e1;->i:I

    invoke-virtual {p3}, Landroid/content/res/TypedArray;->recycle()V

    if-eq v10, v9, :cond_1

    if-eq v3, v9, :cond_1

    if-gt v10, v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "minHeight > maxHeight"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    if-eq v7, v9, :cond_3

    iget p3, p0, Landroidx/picker/widget/e1;->i:I

    if-eq p3, v9, :cond_3

    if-gt v7, p3, :cond_2

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "minWidth > maxWidth"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_1
    const/high16 p3, 0x40000000    # 2.0f

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v0, p3, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p3

    float-to-int p3, p3

    iput p3, p0, Landroidx/picker/widget/e1;->R:I

    iget p3, p0, Landroidx/picker/widget/e1;->i:I

    if-ne p3, v9, :cond_4

    move p3, v0

    goto :goto_2

    :cond_4
    move p3, v1

    :goto_2
    iput-boolean p3, p0, Landroidx/picker/widget/e1;->j:Z

    invoke-static {p2}, Lk9/a;->a0(Landroid/content/Context;)Z

    move-result p3

    const v3, 0x3e4ccccd    # 0.2f

    if-nez p3, :cond_5

    iput v3, p0, Landroidx/picker/widget/e1;->K0:F

    iput v3, p0, Landroidx/picker/widget/e1;->M0:F

    :cond_5
    new-instance p3, Landroidx/picker/widget/s1;

    invoke-direct {p3, v0, p0}, Landroidx/picker/widget/s1;-><init>(ILjava/lang/Object;)V

    iput-object p3, p0, Landroidx/picker/widget/e1;->d0:Landroidx/picker/widget/s1;

    invoke-virtual {p1, v1}, Landroid/view/View;->setWillNotDraw(Z)V

    const-string p3, "layout_inflater"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/LayoutInflater;

    const v7, 0x7f0d018b

    invoke-virtual {p3, v7, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    const p3, 0x7f0a038a

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/view/View;->setLongClickable(Z)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    new-instance p3, Landroidx/picker/widget/x0;

    invoke-direct {p3, v1, p0}, Landroidx/picker/widget/x0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    invoke-static {v0}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->C0:Landroid/graphics/Typeface;

    const-string p3, "sec-roboto-condensed-light"

    invoke-static {p3, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p3

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x22

    if-lt v7, v9, :cond_6

    const-string p1, "sec"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    const/16 p3, 0x258

    invoke-static {p1, p3, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    goto :goto_3

    :cond_6
    const-string v7, "sec-roboto-light"

    invoke-static {v7, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    iput-object v7, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-virtual {p1, v7}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-virtual {p3, p1}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    iput-object p3, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    goto :goto_3

    :cond_7
    const-string p1, "sans-serif-thin"

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    :cond_8
    :goto_3
    iget-object p1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->A0:Landroid/graphics/Typeface;

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-static {p1}, Ltm/a;->T(Landroid/content/res/Configuration;)Z

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_a

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v3, "theme_font_clock"

    invoke-static {p1, v3}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_9

    :try_start_0
    invoke-static {p1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    :cond_9
    move-object p1, p3

    :goto_4
    iput-object p1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->A0:Landroid/graphics/Typeface;

    goto :goto_5

    :cond_a
    iput v3, p0, Landroidx/picker/widget/e1;->K0:F

    iput v3, p0, Landroidx/picker/widget/e1;->M0:F

    :cond_b
    :goto_5
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->u()Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->C0:Landroid/graphics/Typeface;

    iput-object p1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->A0:Landroid/graphics/Typeface;

    :cond_c
    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-static {p1}, Lzn/a;->J(Landroid/view/View;)Z

    move-result p1

    iput-boolean p1, p0, Landroidx/picker/widget/e1;->x0:Z

    iget-object p1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->B0:Landroid/graphics/Typeface;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->Z()V

    iget-object p1, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->r(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    iget v3, p0, Landroidx/picker/widget/e1;->u0:I

    invoke-direct {p1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Landroidx/picker/widget/e1;->y:Landroid/graphics/drawable/ColorDrawable;

    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    new-instance v3, Landroidx/picker/widget/e0;

    invoke-direct {v3, v8, p0}, Landroidx/picker/widget/e0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    new-instance v3, Landroidx/picker/widget/z;

    invoke-direct {v3, v8, p0}, Landroidx/picker/widget/z;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    new-array v3, v0, [Landroid/text/InputFilter;

    new-instance v7, Landroidx/picker/widget/d1;

    invoke-direct {v7, p0}, Landroidx/picker/widget/d1;-><init>(Landroidx/picker/widget/e1;)V

    aput-object v7, v3, v1

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setRawInputType(I)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    const v3, 0x2000006

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setImeOptions(I)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setCursorVisible(Z)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-static {}, Lk9/a;->K()I

    move-result v3

    invoke-static {v3, p1}, Lzn/a;->X(ILandroid/view/View;)V

    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Landroidx/picker/widget/e1;->M:I

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p2

    mul-int/2addr p2, v8

    iput p2, p0, Landroidx/picker/widget/e1;->N:I

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result p1

    div-int/lit8 p1, p1, 0x4

    iput p1, p0, Landroidx/picker/widget/e1;->O:I

    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/TextView;->getTextSize()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Landroidx/picker/widget/e1;->k:I

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget p2, p0, Landroidx/picker/widget/e1;->k:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p2, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget p2, p0, Landroidx/picker/widget/e1;->q0:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iput-object p1, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getAlpha()I

    move-result p2

    int-to-float p2, p2

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr p2, v3

    iput p2, p0, Landroidx/picker/widget/e1;->L0:F

    iget-object p2, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string v3, "bold_text"

    invoke-static {p2, v3, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2

    if-eqz p2, :cond_d

    move p2, v0

    goto :goto_6

    :cond_d
    move p2, v1

    :goto_6
    iput-boolean p2, p0, Landroidx/picker/widget/e1;->y0:Z

    if-eqz p2, :cond_e

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    :cond_e
    new-instance p1, Landroid/widget/Scroller;

    iget-object p2, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    iget-object v3, p0, Landroidx/picker/widget/e1;->H0:Landroid/view/animation/PathInterpolator;

    invoke-direct {p1, p2, v3, v0}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;Z)V

    iput-object p1, p0, Landroidx/picker/widget/e1;->o0:Landroid/widget/Scroller;

    new-instance p1, Landroid/widget/Scroller;

    iget-object p2, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-direct {p1, p2, p3, v0}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;Z)V

    iput-object p1, p0, Landroidx/picker/widget/e1;->p0:Landroid/widget/Scroller;

    iput-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    new-instance p1, Landroid/widget/Scroller;

    iget-object p2, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v7, 0x3e99999a    # 0.3f

    invoke-direct {v3, v5, v4, v7, v6}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-direct {p1, p2, v3}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object p1, p0, Landroidx/picker/widget/e1;->E:Landroid/widget/Scroller;

    new-instance p1, Landroid/widget/OverScroller;

    iget-object p2, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-direct {p1, p2, v3}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object p1, p0, Landroidx/picker/widget/e1;->D:Landroid/widget/OverScroller;

    new-instance p1, Landroidx/dynamicanimation/animation/p;

    invoke-direct {p1}, Landroidx/dynamicanimation/animation/p;-><init>()V

    new-instance p2, Landroidx/dynamicanimation/animation/q;

    invoke-direct {p2, p1}, Landroidx/dynamicanimation/animation/q;-><init>(Landroidx/dynamicanimation/animation/p;)V

    iput-object p2, p0, Landroidx/picker/widget/e1;->R0:Landroidx/dynamicanimation/animation/q;

    new-instance p1, Landroidx/dynamicanimation/animation/r;

    invoke-direct {p1}, Landroidx/dynamicanimation/animation/r;-><init>()V

    iput-object p1, p2, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    invoke-virtual {p2, v6}, Landroidx/dynamicanimation/animation/k;->e(F)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->a1:Landroidx/picker/widget/p1;

    invoke-virtual {p2, p1}, Landroidx/dynamicanimation/animation/k;->b(Landroidx/dynamicanimation/animation/i;)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->b1:Landroidx/picker/widget/a1;

    invoke-virtual {p2, p1}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    iget-object p1, p2, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-virtual {p1, v3}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iget-object p1, p2, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const p2, 0x3f7d70a4    # 0.99f

    invoke-virtual {p1, p2}, Landroidx/dynamicanimation/animation/r;->a(F)V

    invoke-static {}, Landroidx/picker/widget/SeslNumberPicker;->getTwoDigitFormatter()Landroidx/picker/widget/s0;

    move-result-object p1

    iget-object p2, p0, Landroidx/picker/widget/e1;->u:Landroidx/picker/widget/s0;

    if-ne p1, p2, :cond_f

    goto :goto_7

    :cond_f
    iput-object p1, p0, Landroidx/picker/widget/e1;->u:Landroidx/picker/widget/s0;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    :goto_7
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    iget-object p1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    iget-object p1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p1}, Landroid/view/View;->getImportantForAccessibility()I

    move-result p1

    if-nez p1, :cond_10

    iget-object p1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p1, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    :cond_10
    iget-object p1, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    const-string p2, "audio"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Landroidx/picker/widget/e1;->h0:Landroid/media/AudioManager;

    new-instance p1, Landroidx/picker/widget/c1;

    invoke-direct {p1}, Landroidx/picker/widget/c1;-><init>()V

    iput-object p1, p0, Landroidx/picker/widget/e1;->i0:Landroidx/picker/widget/c1;

    const/16 p1, 0x20

    invoke-static {p1}, Ltm/a;->n0(I)I

    const-string p1, "SOUND_TIME_PICKER_SCROLL"

    invoke-static {p1}, Lk9/c;->H(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    if-eqz p1, :cond_11

    invoke-static {p3, p1}, Lk9/c;->u(Ljava/lang/Object;Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Ljava/lang/Integer;

    if-eqz p2, :cond_11

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    :cond_11
    const-string p1, "SOUND_TIME_PICKER_FAST"

    invoke-static {p1}, Lk9/c;->H(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    if-eqz p1, :cond_12

    invoke-static {p3, p1}, Lk9/c;->u(Ljava/lang/Object;Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Ljava/lang/Integer;

    if-eqz p2, :cond_12

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_8

    :cond_12
    move p1, v1

    :goto_8
    iput p1, p0, Landroidx/picker/widget/e1;->j0:I

    const-string p1, "SOUND_TIME_PICKER_SLOW"

    invoke-static {p1}, Lk9/c;->H(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    if-eqz p1, :cond_13

    invoke-static {p3, p1}, Lk9/c;->u(Ljava/lang/Object;Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Ljava/lang/Integer;

    if-eqz p2, :cond_13

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_9

    :cond_13
    move p1, v1

    :goto_9
    iput p1, p0, Landroidx/picker/widget/e1;->k0:I

    iget-object p1, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    new-array p2, v0, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v3, p2, v1

    const-string v3, "com.samsung.android.media.SemSoundAssistantManager"

    const-string v4, "setFastAudioOpenMode"

    invoke-static {v3, v4, p2}, Lk9/c;->D(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v4, v0, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    aput-object v5, v4, v1

    invoke-static {v3, v4}, Lk9/c;->y(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    if-eqz v3, :cond_14

    :try_start_1
    new-array v4, v0, [Ljava/lang/Object;

    aput-object p1, v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3
    :try_end_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_a

    :catch_1
    const-string p1, "SeslSemSoundAssistantManagerReflector"

    const-string v3, "Failed to instantiate class"

    invoke-static {p1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_14
    :goto_a
    if-eqz p2, :cond_15

    if-eqz p3, :cond_15

    new-array p1, v0, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v3, p1, v1

    invoke-static {p3, p2, p1}, Lk9/c;->m0(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    iget-object p1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p1, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    iget-object p1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    const/high16 p2, 0x20000

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    iget-object p1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p1, v1}, Landroid/view/View;->setDefaultFocusHighlightEnabled(Z)V

    const-string p1, ""

    iput-object p1, p0, Landroidx/picker/widget/e1;->d:Ljava/lang/String;

    const p2, 0x7f130322

    invoke-virtual {v2, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Landroidx/picker/widget/e1;->V0:Ljava/lang/String;

    iput-object p1, p0, Landroidx/picker/widget/e1;->c:Ljava/lang/String;

    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-static {p1}, Lzn/a;->W(Landroid/widget/EditText;)V

    iget-object p1, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    const-string p2, "accessibility"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityManager;

    iput-object p1, p0, Landroidx/picker/widget/e1;->X0:Landroid/view/accessibility/AccessibilityManager;

    new-array p1, v8, [F

    iget p2, p0, Landroidx/picker/widget/e1;->J0:F

    aput p2, p1, v1

    iget p2, p0, Landroidx/picker/widget/e1;->K0:F

    aput p2, p1, v0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->O0:Landroid/animation/ValueAnimator;

    iget-object p2, p0, Landroidx/picker/widget/e1;->I0:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 p2, 0xc8

    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x64

    invoke-virtual {p1, v2, v3}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    iget-object v4, p0, Landroidx/picker/widget/e1;->Y0:Landroidx/picker/widget/z0;

    invoke-virtual {p1, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-array p1, v8, [F

    iget v4, p0, Landroidx/picker/widget/e1;->K0:F

    aput v4, p1, v1

    iget v4, p0, Landroidx/picker/widget/e1;->J0:F

    aput v4, p1, v0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->N0:Landroid/animation/ValueAnimator;

    iget-object v4, p0, Landroidx/picker/widget/e1;->I0:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v4, p0, Landroidx/picker/widget/e1;->Y0:Landroidx/picker/widget/z0;

    invoke-virtual {p1, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    new-array v4, v8, [Ljava/lang/Object;

    iget v5, p0, Landroidx/picker/widget/e1;->r0:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    iget v5, p0, Landroidx/picker/widget/e1;->s0:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v0

    invoke-static {p1, v4}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->P0:Landroid/animation/ValueAnimator;

    iget-object v4, p0, Landroidx/picker/widget/e1;->I0:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v4, p0, Landroidx/picker/widget/e1;->Z0:Landroidx/picker/widget/z0;

    invoke-virtual {p1, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    new-array v4, v8, [Ljava/lang/Object;

    iget v5, p0, Landroidx/picker/widget/e1;->s0:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    iget v1, p0, Landroidx/picker/widget/e1;->r0:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v0

    invoke-static {p1, v4}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->Q0:Landroid/animation/ValueAnimator;

    iget-object v0, p0, Landroidx/picker/widget/e1;->I0:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {p1, v2, v3}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    iget-object p0, p0, Landroidx/picker/widget/e1;->Z0:Landroidx/picker/widget/z0;

    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public static a(Landroidx/picker/widget/e1;)V
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/e1;->V0:Ljava/lang/String;

    iget-object v1, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Landroidx/picker/widget/e1;->W0:Landroid/widget/Toast;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d017c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a0308

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Landroidx/picker/widget/e1;->V0:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Landroidx/picker/widget/e1;->W0:Landroid/widget/Toast;

    invoke-virtual {p0, v0}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final A(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslNumberPicker;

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

    iget v7, v0, Landroidx/picker/widget/e1;->B:I

    iget v8, v0, Landroidx/picker/widget/e1;->z:I

    sub-int/2addr v7, v8

    int-to-float v7, v7

    iget-object v8, v0, Landroidx/picker/widget/e1;->y:Landroid/graphics/drawable/ColorDrawable;

    const/4 v9, 0x0

    if-eqz v8, :cond_3

    iget v10, v0, Landroidx/picker/widget/e1;->S:I

    if-nez v10, :cond_3

    iget v10, v0, Landroidx/picker/widget/e1;->b0:I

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

    iget v2, v0, Landroidx/picker/widget/e1;->X:I

    invoke-virtual {v8, v9, v2, v3, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v8, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->getDrawableState()[I

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    iget v2, v0, Landroidx/picker/widget/e1;->W:I

    iget v10, v0, Landroidx/picker/widget/e1;->X:I

    invoke-virtual {v8, v9, v2, v3, v10}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v8, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Landroid/view/View;->getDrawableState()[I

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    iget v2, v0, Landroidx/picker/widget/e1;->W:I

    invoke-virtual {v8, v9, v9, v3, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v8, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_3
    :goto_0
    iget-object v2, v0, Landroidx/picker/widget/e1;->w:[I

    array-length v8, v2

    if-ge v9, v8, :cond_8

    aget v2, v2, v9

    iget-object v8, v0, Landroidx/picker/widget/e1;->v:Landroid/util/SparseArray;

    invoke-virtual {v8, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_4

    iget-object v8, v0, Landroidx/picker/widget/e1;->c:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_4

    invoke-static {v2}, Lcom/honeyspace/ui/common/parser/a;->o(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v8, v0, Landroidx/picker/widget/e1;->c:Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_4
    iget v8, v0, Landroidx/picker/widget/e1;->M0:F

    iget v10, v0, Landroidx/picker/widget/e1;->K0:F

    cmpg-float v11, v8, v10

    if-gez v11, :cond_5

    move v8, v10

    :cond_5
    iget-object v10, v0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->descent()F

    move-result v11

    invoke-virtual {v10}, Landroid/graphics/Paint;->ascent()F

    move-result v12

    sub-float/2addr v11, v12

    div-float/2addr v11, v6

    add-float/2addr v11, v7

    invoke-virtual {v10}, Landroid/graphics/Paint;->descent()F

    move-result v12

    sub-float/2addr v11, v12

    float-to-int v11, v11

    iget v12, v0, Landroidx/picker/widget/e1;->W:I

    iget v13, v0, Landroidx/picker/widget/e1;->A:I

    sub-int v14, v12, v13

    int-to-float v14, v14

    cmpl-float v14, v7, v14

    iget v15, v0, Landroidx/picker/widget/e1;->L0:F

    const/high16 v16, 0x437f0000    # 255.0f

    if-ltz v14, :cond_7

    iget v14, v0, Landroidx/picker/widget/e1;->X:I

    add-int/2addr v13, v14

    int-to-float v13, v13

    cmpg-float v13, v7, v13

    if-gtz v13, :cond_7

    add-int/2addr v12, v14

    int-to-float v12, v12

    div-float/2addr v12, v6

    cmpg-float v12, v7, v12

    if-gtz v12, :cond_6

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v12, v0, Landroidx/picker/widget/e1;->W:I

    iget v13, v0, Landroidx/picker/widget/e1;->X:I

    const/4 v14, 0x0

    invoke-virtual {v1, v14, v12, v3, v13}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    iget v12, v0, Landroidx/picker/widget/e1;->q0:I

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v12, v0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    int-to-float v11, v11

    invoke-virtual {v1, v2, v4, v11, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v12, v0, Landroidx/picker/widget/e1;->W:I

    invoke-virtual {v1, v14, v14, v3, v12}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    iget-object v12, v0, Landroidx/picker/widget/e1;->A0:Landroid/graphics/Typeface;

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    mul-float v8, v8, v16

    mul-float/2addr v8, v15

    float-to-int v8, v8

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {v1, v2, v4, v11, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_1

    :cond_6
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v12, v0, Landroidx/picker/widget/e1;->W:I

    iget v13, v0, Landroidx/picker/widget/e1;->X:I

    const/4 v14, 0x0

    invoke-virtual {v1, v14, v12, v3, v13}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    iget-object v12, v0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v12, v0, Landroidx/picker/widget/e1;->q0:I

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v11, v11

    invoke-virtual {v1, v2, v4, v11, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v12, v0, Landroidx/picker/widget/e1;->X:I

    invoke-virtual {v1, v14, v12, v3, v5}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    mul-float v8, v8, v16

    mul-float/2addr v8, v15

    float-to-int v8, v8

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v8, v0, Landroidx/picker/widget/e1;->A0:Landroid/graphics/Typeface;

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v1, v2, v4, v11, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_1

    :cond_7
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    mul-float v8, v8, v16

    mul-float/2addr v8, v15

    float-to-int v8, v8

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v8, v0, Landroidx/picker/widget/e1;->A0:Landroid/graphics/Typeface;

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    int-to-float v8, v11

    invoke-virtual {v1, v2, v4, v8, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :goto_1
    iget v2, v0, Landroidx/picker/widget/e1;->z:I

    int-to-float v2, v2

    add-float/2addr v7, v2

    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    :cond_8
    return-void
.end method

.method public final B(Z)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, -0x1

    iget-object v2, p0, Landroidx/picker/widget/e1;->X0:Landroid/view/accessibility/AccessibilityManager;

    const/4 v3, 0x2

    if-nez p1, :cond_2

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->n()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p1

    check-cast p1, Landroidx/picker/widget/b1;

    if-eqz p1, :cond_1

    iget-boolean v2, p0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz v2, :cond_0

    iput v3, p0, Landroidx/picker/widget/e1;->b0:I

    :cond_0
    iget v2, p0, Landroidx/picker/widget/e1;->b0:I

    const/16 v3, 0x80

    invoke-virtual {p1, v2, v3, v0}, Landroidx/picker/widget/b1;->performAction(IILandroid/os/Bundle;)Z

    :cond_1
    iput v1, p0, Landroidx/picker/widget/e1;->b0:I

    const/high16 p1, -0x80000000

    iput p1, p0, Landroidx/picker/widget/e1;->Y:I

    goto :goto_1

    :cond_2
    iget-boolean p1, p0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz p1, :cond_3

    iput v1, p0, Landroidx/picker/widget/e1;->b0:I

    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    iput p1, p0, Landroidx/picker/widget/e1;->b0:I

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->P:Z

    if-nez p1, :cond_4

    iget p1, p0, Landroidx/picker/widget/e1;->o:I

    iget v1, p0, Landroidx/picker/widget/e1;->m:I

    if-ne p1, v1, :cond_4

    iput v3, p0, Landroidx/picker/widget/e1;->b0:I

    :cond_4
    :goto_0
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->n()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p1

    check-cast p1, Landroidx/picker/widget/b1;

    if-eqz p1, :cond_6

    iget-boolean v1, p0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz v1, :cond_5

    iput v3, p0, Landroidx/picker/widget/e1;->b0:I

    :cond_5
    iget v1, p0, Landroidx/picker/widget/e1;->b0:I

    const/16 v2, 0x40

    invoke-virtual {p1, v1, v2, v0}, Landroidx/picker/widget/b1;->performAction(IILandroid/os/Bundle;)Z

    :cond_6
    :goto_1
    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final C(Landroid/view/MotionEvent;)Z
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->g0:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->m0:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v2, 0x8

    if-eq v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p1

    const/4 v0, 0x0

    cmpl-float v2, p1, v0

    if-eqz v2, :cond_3

    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->o0(Z)V

    cmpg-float p1, p1, v0

    const/4 v0, 0x1

    if-gez p1, :cond_2

    move v1, v0

    :cond_2
    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->c(Z)V

    invoke-virtual {p0, v0}, Landroidx/picker/widget/e1;->o0(Z)V

    return v0

    :cond_3
    :goto_0
    return v1
.end method

.method public final D(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 2

    const-class v0, Landroid/widget/NumberPicker;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setScrollable(Z)V

    iget v0, p0, Landroidx/picker/widget/e1;->m:I

    iget v1, p0, Landroidx/picker/widget/e1;->o:I

    add-int/2addr v0, v1

    iget v1, p0, Landroidx/picker/widget/e1;->z:I

    mul-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setScrollY(I)V

    iget v0, p0, Landroidx/picker/widget/e1;->n:I

    iget v1, p0, Landroidx/picker/widget/e1;->m:I

    sub-int/2addr v0, v1

    iget p0, p0, Landroidx/picker/widget/e1;->z:I

    mul-int/2addr v0, p0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setMaxScrollY(I)V

    return-void
.end method

.method public final E(Landroid/view/MotionEvent;)Z
    .locals 6

    iget-object v0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    iget-boolean v1, p0, Landroidx/picker/widget/e1;->g0:Z

    if-nez v1, :cond_e

    iget-boolean v1, p0, Landroidx/picker/widget/e1;->m0:Z

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->P()V

    iget-object v1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    const/4 v3, 0x4

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Landroidx/picker/widget/e1;->J:F

    iput v1, p0, Landroidx/picker/widget/e1;->K:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    iput-boolean v2, p0, Landroidx/picker/widget/e1;->T:Z

    iput-boolean v2, p0, Landroidx/picker/widget/e1;->U:Z

    iput-boolean v2, p0, Landroidx/picker/widget/e1;->V:Z

    iput-boolean v2, p0, Landroidx/picker/widget/e1;->G0:Z

    iget p1, p0, Landroidx/picker/widget/e1;->J:F

    iget v1, p0, Landroidx/picker/widget/e1;->W:I

    int-to-float v1, v1

    cmpg-float v1, p1, v1

    iget-object v3, p0, Landroidx/picker/widget/e1;->d0:Landroidx/picker/widget/s1;

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-gez v1, :cond_2

    invoke-virtual {p0, v2}, Landroidx/picker/widget/e1;->o0(Z)V

    iget p1, p0, Landroidx/picker/widget/e1;->S:I

    if-nez p1, :cond_3

    invoke-virtual {v3, v4}, Landroidx/picker/widget/s1;->a(I)V

    goto :goto_0

    :cond_2
    iget v1, p0, Landroidx/picker/widget/e1;->X:I

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_3

    invoke-virtual {p0, v2}, Landroidx/picker/widget/e1;->o0(Z)V

    iget p1, p0, Landroidx/picker/widget/e1;->S:I

    if-nez p1, :cond_3

    invoke-virtual {v3, v5}, Landroidx/picker/widget/s1;->a(I)V

    :cond_3
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v5}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    iget-object v1, p0, Landroidx/picker/widget/e1;->E:Landroid/widget/Scroller;

    if-nez p1, :cond_5

    iget-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p1, v5}, Landroid/widget/Scroller;->forceFinished(Z)V

    invoke-virtual {v1, v5}, Landroid/widget/Scroller;->forceFinished(Z)V

    iget p1, p0, Landroidx/picker/widget/e1;->S:I

    if-ne p1, v4, :cond_4

    iget-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-virtual {v1}, Landroid/widget/Scroller;->abortAnimation()V

    :cond_4
    invoke-virtual {p0, v2}, Landroidx/picker/widget/e1;->I(I)V

    goto/16 :goto_2

    :cond_5
    iget-object p1, p0, Landroidx/picker/widget/e1;->R0:Landroidx/dynamicanimation/animation/q;

    iget-boolean v3, p1, Landroidx/dynamicanimation/animation/k;->f:Z

    if-eqz v3, :cond_7

    iget-object v0, p0, Landroidx/picker/widget/e1;->D:Landroid/widget/OverScroller;

    invoke-virtual {v0, v5}, Landroid/widget/OverScroller;->forceFinished(Z)V

    invoke-virtual {v1, v5}, Landroid/widget/Scroller;->forceFinished(Z)V

    invoke-virtual {p1}, Landroidx/dynamicanimation/animation/k;->c()V

    iput-boolean v2, p0, Landroidx/picker/widget/e1;->S0:Z

    iget p1, p0, Landroidx/picker/widget/e1;->S:I

    if-ne p1, v4, :cond_6

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    invoke-virtual {v1}, Landroid/widget/Scroller;->abortAnimation()V

    :cond_6
    invoke-virtual {p0, v2}, Landroidx/picker/widget/e1;->I(I)V

    goto :goto_2

    :cond_7
    invoke-virtual {v1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p0, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p0, v5}, Landroid/widget/Scroller;->forceFinished(Z)V

    invoke-virtual {v1, v5}, Landroid/widget/Scroller;->forceFinished(Z)V

    goto :goto_2

    :cond_8
    iget p1, p0, Landroidx/picker/widget/e1;->J:F

    iget v1, p0, Landroidx/picker/widget/e1;->W:I

    int-to-float v1, v1

    cmpg-float v1, p1, v1

    if-gez v1, :cond_9

    iget p1, p0, Landroidx/picker/widget/e1;->p:I

    if-eq p1, v5, :cond_d

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->O()V

    goto :goto_2

    :cond_9
    iget v1, p0, Landroidx/picker/widget/e1;->X:I

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_a

    iget p1, p0, Landroidx/picker/widget/e1;->p:I

    if-eq p1, v5, :cond_d

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->O()V

    goto :goto_2

    :cond_a
    iput-boolean v5, p0, Landroidx/picker/widget/e1;->V:Z

    iget p1, p0, Landroidx/picker/widget/e1;->p:I

    if-eq p1, v5, :cond_b

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->O()V

    goto :goto_2

    :cond_b
    iget-object p1, p0, Landroidx/picker/widget/e1;->I:Landroidx/picker/widget/y0;

    if-nez p1, :cond_c

    new-instance p1, Landroidx/picker/widget/y0;

    invoke-direct {p1, p0, v5}, Landroidx/picker/widget/y0;-><init>(Landroidx/picker/widget/e1;I)V

    iput-object p1, p0, Landroidx/picker/widget/e1;->I:Landroidx/picker/widget/y0;

    goto :goto_1

    :cond_c
    invoke-virtual {v0, p1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :goto_1
    iget-object p0, p0, Landroidx/picker/widget/e1;->I:Landroidx/picker/widget/y0;

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result p1

    int-to-long v1, p1

    invoke-virtual {v0, p0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_d
    :goto_2
    return v5

    :cond_e
    :goto_3
    return v2
.end method

.method public final F(Z)V
    .locals 8

    iget-object v0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    iget-object v3, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    int-to-float v6, v2

    iget v7, p0, Landroidx/picker/widget/e1;->D0:F

    mul-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, p0, Landroidx/picker/widget/e1;->E0:I

    sub-int/2addr v1, v4

    const/4 v6, 0x2

    div-int/2addr v1, v6

    sub-int/2addr v2, v5

    div-int/2addr v2, v6

    add-int/2addr v4, v1

    add-int/2addr v5, v2

    invoke-virtual {v3, v1, v2, v4, v5}, Landroid/view/View;->layout(IIII)V

    if-eqz p1, :cond_c

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->m0:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->w(Landroid/widget/Scroller;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Landroidx/picker/widget/e1;->E:Landroid/widget/Scroller;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->w(Landroid/widget/Scroller;)Z

    :cond_0
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->p0()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s()V

    :goto_0
    iget p1, p0, Landroidx/picker/widget/e1;->k:I

    const/4 v1, 0x3

    mul-int/2addr p1, v1

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v7

    sub-int/2addr v4, v7

    sub-int/2addr v4, p1

    int-to-float p1, v4

    int-to-float v4, v1

    div-float/2addr p1, v4

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr p1, v4

    float-to-int p1, p1

    iget v4, p0, Landroidx/picker/widget/e1;->k:I

    add-int/2addr v4, p1

    iput v4, p0, Landroidx/picker/widget/e1;->z:I

    iget p1, p0, Landroidx/picker/widget/e1;->E0:I

    if-gt p1, v4, :cond_2

    iget-boolean v4, p0, Landroidx/picker/widget/e1;->e0:Z

    if-eqz v4, :cond_3

    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result p1

    div-int/2addr p1, v1

    :cond_3
    iput p1, p0, Landroidx/picker/widget/e1;->F0:I

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result p1

    iget v1, p0, Landroidx/picker/widget/e1;->E0:I

    div-int/2addr v1, v6

    add-int/2addr v1, p1

    iget p1, p0, Landroidx/picker/widget/e1;->z:I

    sub-int/2addr v1, p1

    iput v1, p0, Landroidx/picker/widget/e1;->A:I

    iput v1, p0, Landroidx/picker/widget/e1;->B:I

    iget-object p1, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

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

    iget v4, p0, Landroidx/picker/widget/e1;->E0:I

    div-int/2addr v4, v6

    sub-int/2addr v1, v4

    sub-int/2addr p1, v1

    check-cast v3, Landroidx/picker/widget/SeslNumberPicker$CustomEditText;

    iput p1, v3, Landroidx/picker/widget/SeslNumberPicker$CustomEditText;->h:I

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->n0:Z

    if-eqz p1, :cond_a

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->g0:Z

    const/4 v1, 0x0

    if-eqz p1, :cond_4

    goto :goto_1

    :cond_4
    iget-boolean p1, p0, Landroidx/picker/widget/e1;->e0:Z

    if-nez p1, :cond_5

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->P:Z

    if-nez p1, :cond_5

    iget p1, p0, Landroidx/picker/widget/e1;->o:I

    iget v3, p0, Landroidx/picker/widget/e1;->m:I

    sub-int/2addr p1, v3

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    iget-object p1, p0, Landroidx/picker/widget/e1;->O0:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_6
    iget-object p1, p0, Landroidx/picker/widget/e1;->N0:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_7
    iget-object p1, p0, Landroidx/picker/widget/e1;->P0:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_8
    iget-object p1, p0, Landroidx/picker/widget/e1;->Q0:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_9
    new-instance p1, Landroidx/picker/widget/n1;

    invoke-direct {p1, v1, v6, p0}, Landroidx/picker/widget/n1;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :goto_1
    iput-boolean v1, p0, Landroidx/picker/widget/e1;->n0:Z

    :cond_a
    iget p1, p0, Landroidx/picker/widget/e1;->E0:I

    iget v0, p0, Landroidx/picker/widget/e1;->z:I

    if-le p1, v0, :cond_b

    iget p1, p0, Landroidx/picker/widget/e1;->F0:I

    iput p1, p0, Landroidx/picker/widget/e1;->W:I

    mul-int/2addr p1, v6

    iput p1, p0, Landroidx/picker/widget/e1;->X:I

    goto :goto_2

    :cond_b
    iput v2, p0, Landroidx/picker/widget/e1;->W:I

    iput v5, p0, Landroidx/picker/widget/e1;->X:I

    :cond_c
    :goto_2
    return-void
.end method

.method public final G(II)V
    .locals 5

    iget v0, p0, Landroidx/picker/widget/e1;->i:I

    invoke-virtual {p0, p1, v0}, Landroidx/picker/widget/e1;->v(II)I

    move-result v0

    iget v1, p0, Landroidx/picker/widget/e1;->g:I

    invoke-virtual {p0, p2, v1}, Landroidx/picker/widget/e1;->v(II)I

    move-result v1

    iget-object v2, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v2, v0, v1}, Landroidx/picker/widget/SeslNumberPicker;->b(II)V

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    const/4 v1, 0x0

    const/4 v3, -0x1

    iget v4, p0, Landroidx/picker/widget/e1;->h:I

    if-eq v4, v3, :cond_0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0, p1, v1}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result v0

    :cond_0
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    iget p0, p0, Landroidx/picker/widget/e1;->f:I

    if-eq p0, v3, :cond_1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p0, p2, v1}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result p1

    :cond_1
    invoke-virtual {v2, v0, p1}, Landroidx/picker/widget/SeslNumberPicker;->a(II)V

    return-void
.end method

.method public final H(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->n()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p0

    check-cast p0, Landroidx/picker/widget/b1;

    sget v0, Landroidx/picker/widget/b1;->e:I

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/picker/widget/b1;->c(Z)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final I(I)V
    .locals 1

    iget v0, p0, Landroidx/picker/widget/e1;->S:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Landroidx/picker/widget/e1;->S:I

    return-void
.end method

.method public final J(Landroid/view/MotionEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v1, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v1}, Landroid/view/View;->isEnabled()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_18

    iget-boolean v2, v0, Landroidx/picker/widget/e1;->g0:Z

    if-nez v2, :cond_18

    iget-boolean v2, v0, Landroidx/picker/widget/e1;->m0:Z

    if-eqz v2, :cond_0

    goto/16 :goto_8

    :cond_0
    iget-object v2, v0, Landroidx/picker/widget/e1;->L:Landroid/view/VelocityTracker;

    if-nez v2, :cond_1

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    iput-object v2, v0, Landroidx/picker/widget/e1;->L:Landroid/view/VelocityTracker;

    :cond_1
    iget-object v2, v0, Landroidx/picker/widget/e1;->L:Landroid/view/VelocityTracker;

    move-object/from16 v4, p1

    invoke-virtual {v2, v4}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    iget v5, v0, Landroidx/picker/widget/e1;->M:I

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v2, v7, :cond_7

    if-eq v2, v6, :cond_3

    const/4 v1, 0x3

    if-eq v2, v1, :cond_2

    goto/16 :goto_7

    :cond_2
    invoke-virtual {v0, v3}, Landroidx/picker/widget/e1;->l(I)Z

    invoke-virtual {v0, v7}, Landroidx/picker/widget/e1;->o0(Z)V

    invoke-virtual {v0, v3}, Landroidx/picker/widget/e1;->I(I)V

    goto/16 :goto_7

    :cond_3
    iget-boolean v2, v0, Landroidx/picker/widget/e1;->T:Z

    if-eqz v2, :cond_4

    goto/16 :goto_7

    :cond_4
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v4, v0, Landroidx/picker/widget/e1;->S:I

    if-eq v4, v7, :cond_5

    iget v1, v0, Landroidx/picker/widget/e1;->J:F

    sub-float v1, v2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-int v1, v1

    if-le v1, v5, :cond_6

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/e1;->P()V

    invoke-virtual {v0, v3}, Landroidx/picker/widget/e1;->o0(Z)V

    invoke-virtual {v0, v7}, Landroidx/picker/widget/e1;->I(I)V

    goto :goto_0

    :cond_5
    iget v3, v0, Landroidx/picker/widget/e1;->K:F

    sub-float v3, v2, v3

    float-to-int v3, v3

    invoke-virtual {v0, v3}, Landroidx/picker/widget/e1;->Q(I)V

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    :cond_6
    :goto_0
    iput v2, v0, Landroidx/picker/widget/e1;->K:F

    goto/16 :goto_7

    :cond_7
    iget-object v2, v0, Landroidx/picker/widget/e1;->I:Landroidx/picker/widget/y0;

    if-eqz v2, :cond_8

    invoke-virtual {v1, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_8
    iget-object v2, v0, Landroidx/picker/widget/e1;->H:Landroidx/picker/widget/y0;

    if-eqz v2, :cond_9

    invoke-virtual {v1, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_9
    iget-boolean v2, v0, Landroidx/picker/widget/e1;->U:Z

    if-eqz v2, :cond_a

    goto/16 :goto_7

    :cond_a
    iget-object v2, v0, Landroidx/picker/widget/e1;->d0:Landroidx/picker/widget/s1;

    invoke-virtual {v2}, Landroidx/picker/widget/s1;->c()V

    iget-object v8, v0, Landroidx/picker/widget/e1;->L:Landroid/view/VelocityTracker;

    iget v9, v0, Landroidx/picker/widget/e1;->O:I

    int-to-float v9, v9

    const/16 v10, 0x3e8

    invoke-virtual {v8, v10, v9}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    invoke-virtual {v8}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v8

    float-to-int v8, v8

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    int-to-float v9, v4

    iget v10, v0, Landroidx/picker/widget/e1;->J:F

    sub-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    float-to-int v9, v9

    iget-boolean v10, v0, Landroidx/picker/widget/e1;->f0:Z

    if-nez v10, :cond_b

    iget-boolean v10, v0, Landroidx/picker/widget/e1;->T:Z

    if-eqz v10, :cond_b

    invoke-virtual {v0, v3}, Landroidx/picker/widget/e1;->l(I)Z

    invoke-virtual {v0, v7}, Landroidx/picker/widget/e1;->o0(Z)V

    invoke-virtual {v0, v3}, Landroidx/picker/widget/e1;->I(I)V

    goto/16 :goto_6

    :cond_b
    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v10

    iget v11, v0, Landroidx/picker/widget/e1;->N:I

    if-le v10, v11, :cond_11

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v10

    iget v11, v0, Landroidx/picker/widget/e1;->U0:I

    if-le v10, v11, :cond_11

    if-gt v9, v5, :cond_d

    iget-boolean v2, v0, Landroidx/picker/widget/e1;->V:Z

    if-eqz v2, :cond_d

    iput-boolean v3, v0, Landroidx/picker/widget/e1;->V:Z

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->f0:Z

    if-nez v1, :cond_c

    goto :goto_1

    :cond_c
    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/e1;->n0()V

    :goto_1
    invoke-virtual {v0, v3}, Landroidx/picker/widget/e1;->I(I)V

    goto/16 :goto_6

    :cond_d
    iget-boolean v2, v0, Landroidx/picker/widget/e1;->P:Z

    if-nez v2, :cond_e

    if-lez v8, :cond_e

    iget v4, v0, Landroidx/picker/widget/e1;->o:I

    iget v5, v0, Landroidx/picker/widget/e1;->m:I

    if-ne v4, v5, :cond_e

    invoke-virtual {v0, v7}, Landroidx/picker/widget/e1;->o0(Z)V

    goto :goto_3

    :cond_e
    if-nez v2, :cond_f

    if-gez v8, :cond_f

    iget v2, v0, Landroidx/picker/widget/e1;->o:I

    iget v4, v0, Landroidx/picker/widget/e1;->n:I

    if-ne v2, v4, :cond_f

    invoke-virtual {v0, v7}, Landroidx/picker/widget/e1;->o0(Z)V

    goto :goto_3

    :cond_f
    iput v3, v0, Landroidx/picker/widget/e1;->F:I

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    iget v2, v0, Landroidx/picker/widget/e1;->B:I

    int-to-float v2, v2

    iput v2, v0, Landroidx/picker/widget/e1;->G:F

    int-to-float v2, v8

    iget-object v3, v0, Landroidx/picker/widget/e1;->R0:Landroidx/dynamicanimation/animation/q;

    iput v2, v3, Landroidx/dynamicanimation/animation/k;->a:F

    iget-object v2, v0, Landroidx/picker/widget/e1;->D:Landroid/widget/OverScroller;

    invoke-virtual {v2, v7}, Landroid/widget/OverScroller;->forceFinished(Z)V

    const/4 v10, 0x0

    iget v11, v0, Landroidx/picker/widget/e1;->B:I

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

    iget v4, v0, Landroidx/picker/widget/e1;->B:I

    add-int/2addr v2, v4

    int-to-float v2, v2

    iget v4, v0, Landroidx/picker/widget/e1;->z:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v4, v0, Landroidx/picker/widget/e1;->z:I

    mul-int/2addr v2, v4

    iget v5, v0, Landroidx/picker/widget/e1;->A:I

    add-int/2addr v2, v5

    if-lez v8, :cond_10

    add-int/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_2

    :cond_10
    neg-int v4, v4

    add-int/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_2
    int-to-float v2, v2

    iget v4, v0, Landroidx/picker/widget/e1;->B:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroidx/dynamicanimation/animation/k;->g(F)V

    iput-boolean v7, v0, Landroidx/picker/widget/e1;->S0:Z

    invoke-virtual {v3, v2}, Landroidx/dynamicanimation/animation/q;->k(F)V

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    :goto_3
    invoke-virtual {v0, v6}, Landroidx/picker/widget/e1;->I(I)V

    goto :goto_6

    :cond_11
    if-gt v9, v5, :cond_16

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->V:Z

    if-eqz v1, :cond_13

    iput-boolean v3, v0, Landroidx/picker/widget/e1;->V:Z

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->f0:Z

    if-nez v1, :cond_12

    goto :goto_5

    :cond_12
    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/e1;->n0()V

    goto :goto_5

    :cond_13
    iget v1, v0, Landroidx/picker/widget/e1;->X:I

    if-le v4, v1, :cond_14

    invoke-virtual {v0, v7}, Landroidx/picker/widget/e1;->c(Z)V

    invoke-virtual {v2, v7}, Landroidx/picker/widget/s1;->b(I)V

    goto :goto_4

    :cond_14
    iget v1, v0, Landroidx/picker/widget/e1;->W:I

    if-ge v4, v1, :cond_15

    invoke-virtual {v0, v3}, Landroidx/picker/widget/e1;->c(Z)V

    invoke-virtual {v2, v6}, Landroidx/picker/widget/s1;->b(I)V

    goto :goto_4

    :cond_15
    invoke-virtual {v0, v9}, Landroidx/picker/widget/e1;->l(I)Z

    :goto_4
    invoke-virtual {v0, v7}, Landroidx/picker/widget/e1;->o0(Z)V

    goto :goto_5

    :cond_16
    iget-boolean v1, v0, Landroidx/picker/widget/e1;->l0:Z

    if-eqz v1, :cond_17

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/e1;->n0()V

    iput-boolean v3, v0, Landroidx/picker/widget/e1;->l0:Z

    :cond_17
    invoke-virtual {v0, v9}, Landroidx/picker/widget/e1;->l(I)Z

    invoke-virtual {v0, v7}, Landroidx/picker/widget/e1;->o0(Z)V

    :goto_5
    iput-boolean v3, v0, Landroidx/picker/widget/e1;->G0:Z

    invoke-virtual {v0, v3}, Landroidx/picker/widget/e1;->I(I)V

    :goto_6
    iget-object v1, v0, Landroidx/picker/widget/e1;->L:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v1, 0x0

    iput-object v1, v0, Landroidx/picker/widget/e1;->L:Landroid/view/VelocityTracker;

    :goto_7
    return v7

    :cond_18
    :goto_8
    return v3
.end method

.method public final K(Z)V
    .locals 5

    iget-object v0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    if-eqz p1, :cond_0

    iget-boolean v3, p0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Landroid/view/View;->isFocused()Z

    move-result v3

    if-eqz v3, :cond_0

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    new-instance p1, Landroidx/picker/widget/y0;

    invoke-direct {p1, p0, v1}, Landroidx/picker/widget/y0;-><init>(Landroidx/picker/widget/e1;I)V

    const-wide/16 v3, 0x14

    invoke-virtual {v0, p1, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz p1, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->isFocused()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    const-string v3, "input_method"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_1

    invoke-virtual {p1, v2}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_1

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_1
    :goto_0
    iget-boolean p1, p0, Landroidx/picker/widget/e1;->m0:Z

    if-nez p1, :cond_6

    iget-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_2

    iget-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    :cond_2
    iget-object p1, p0, Landroidx/picker/widget/e1;->E:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    :cond_3
    iget-object p1, p0, Landroidx/picker/widget/e1;->D:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {p1, v0}, Landroid/widget/OverScroller;->forceFinished(Z)V

    :cond_4
    iget-object p1, p0, Landroidx/picker/widget/e1;->R0:Landroidx/dynamicanimation/animation/q;

    iget-boolean v0, p1, Landroidx/dynamicanimation/animation/k;->f:Z

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroidx/dynamicanimation/animation/k;->c()V

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->S0:Z

    :cond_5
    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->l(I)Z

    :cond_6
    invoke-static {v2}, Lzn/a;->J(Landroid/view/View;)Z

    move-result p1

    iput-boolean p1, p0, Landroidx/picker/widget/e1;->x0:Z

    iget-object p1, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    iget v0, p0, Landroidx/picker/widget/e1;->k:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->Z()V

    return-void
.end method

.method public final L()V
    .locals 3

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->e0:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v0, p0, Landroidx/picker/widget/e1;->o:I

    iget v2, p0, Landroidx/picker/widget/e1;->n:I

    if-eq v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->c(Z)V

    return-void
.end method

.method public final M()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/picker/widget/e1;->T:Z

    iget-boolean v1, p0, Landroidx/picker/widget/e1;->f0:Z

    if-nez v1, :cond_0

    return-void

    :cond_0
    iput-boolean v0, p0, Landroidx/picker/widget/e1;->l0:Z

    return-void
.end method

.method public final N()V
    .locals 2

    iget v0, p0, Landroidx/picker/widget/e1;->T0:F

    const/high16 v1, 0x447a0000    # 1000.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget v0, p0, Landroidx/picker/widget/e1;->j0:I

    goto :goto_0

    :cond_0
    iget v0, p0, Landroidx/picker/widget/e1;->k0:I

    :goto_0
    iget-object v1, p0, Landroidx/picker/widget/e1;->h0:Landroid/media/AudioManager;

    invoke-virtual {v1, v0}, Landroid/media/AudioManager;->playSoundEffect(I)V

    iget-object v0, p0, Landroidx/picker/widget/e1;->i0:Landroidx/picker/widget/c1;

    iget-boolean v1, v0, Landroidx/picker/widget/c1;->h:Z

    if-nez v1, :cond_1

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    const v1, 0xc388

    invoke-virtual {p0, v1}, Landroid/view/View;->performHapticFeedback(I)Z

    const/4 p0, 0x1

    iput-boolean p0, v0, Landroidx/picker/widget/c1;->h:Z

    :cond_1
    return-void
.end method

.method public final O()V
    .locals 4

    iget-object v0, p0, Landroidx/picker/widget/e1;->H:Landroidx/picker/widget/y0;

    iget-object v1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/picker/widget/y0;

    const/4 v2, 0x2

    invoke-direct {v0, p0, v2}, Landroidx/picker/widget/y0;-><init>(Landroidx/picker/widget/e1;I)V

    iput-object v0, p0, Landroidx/picker/widget/e1;->H:Landroidx/picker/widget/y0;

    goto :goto_0

    :cond_0
    move-object v2, v1

    check-cast v2, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v2, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :goto_0
    check-cast v1, Landroidx/picker/widget/SeslNumberPicker;

    iget-object p0, p0, Landroidx/picker/widget/e1;->H:Landroidx/picker/widget/y0;

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v1, p0, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final P()V
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/e1;->H:Landroidx/picker/widget/y0;

    iget-object v1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    move-object v2, v1

    check-cast v2, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v2, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    iget-object v0, p0, Landroidx/picker/widget/e1;->I:Landroidx/picker/widget/y0;

    if-eqz v0, :cond_1

    check-cast v1, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v1, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_1
    iget-object p0, p0, Landroidx/picker/widget/e1;->d0:Landroidx/picker/widget/s1;

    invoke-virtual {p0}, Landroidx/picker/widget/s1;->c()V

    return-void
.end method

.method public final Q(I)V
    .locals 12

    if-eqz p1, :cond_b

    iget v0, p0, Landroidx/picker/widget/e1;->z:I

    if-gtz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-boolean v0, p0, Landroidx/picker/widget/e1;->P:Z

    iget-object v1, p0, Landroidx/picker/widget/e1;->R0:Landroidx/dynamicanimation/animation/q;

    iget-object v2, p0, Landroidx/picker/widget/e1;->D:Landroid/widget/OverScroller;

    iget-object v3, p0, Landroidx/picker/widget/e1;->E:Landroid/widget/Scroller;

    const/4 v4, 0x0

    iget-object v5, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    const/4 v6, 0x2

    const/4 v7, 0x1

    iget-object v8, p0, Landroidx/picker/widget/e1;->w:[I

    if-nez v0, :cond_1

    iget v0, p0, Landroidx/picker/widget/e1;->B:I

    add-int v9, v0, p1

    iget v10, p0, Landroidx/picker/widget/e1;->A:I

    if-le v9, v10, :cond_1

    aget v9, v8, v6

    iget v11, p0, Landroidx/picker/widget/e1;->m:I

    if-gt v9, v11, :cond_1

    sub-int p1, v10, v0

    iget-object v0, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-virtual {v3}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-virtual {v2}, Landroid/widget/OverScroller;->abortAnimation()V

    invoke-virtual {v1}, Landroidx/dynamicanimation/animation/k;->c()V

    iput-boolean v4, p0, Landroidx/picker/widget/e1;->S0:Z

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->e0:Z

    if-eqz v0, :cond_1

    iget v0, p0, Landroidx/picker/widget/e1;->K:F

    move-object v9, v5

    check-cast v9, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v9}, Landroid/view/View;->getBottom()I

    move-result v9

    int-to-float v9, v9

    cmpl-float v0, v0, v9

    if-lez v0, :cond_1

    iput-boolean v7, p0, Landroidx/picker/widget/e1;->T:Z

    return-void

    :cond_1
    iget-boolean v0, p0, Landroidx/picker/widget/e1;->P:Z

    if-nez v0, :cond_2

    iget v0, p0, Landroidx/picker/widget/e1;->B:I

    add-int v9, v0, p1

    iget v10, p0, Landroidx/picker/widget/e1;->A:I

    if-ge v9, v10, :cond_2

    aget v9, v8, v6

    iget v11, p0, Landroidx/picker/widget/e1;->n:I

    if-lt v9, v11, :cond_2

    sub-int p1, v10, v0

    iget-object v0, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-virtual {v3}, Landroid/widget/Scroller;->abortAnimation()V

    invoke-virtual {v2}, Landroid/widget/OverScroller;->abortAnimation()V

    invoke-virtual {v1}, Landroidx/dynamicanimation/animation/k;->c()V

    iput-boolean v4, p0, Landroidx/picker/widget/e1;->S0:Z

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->e0:Z

    if-eqz v0, :cond_2

    iget v0, p0, Landroidx/picker/widget/e1;->K:F

    check-cast v5, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    iput-boolean v7, p0, Landroidx/picker/widget/e1;->T:Z

    return-void

    :cond_2
    iget v0, p0, Landroidx/picker/widget/e1;->B:I

    add-int/2addr v0, p1

    iput v0, p0, Landroidx/picker/widget/e1;->B:I

    :cond_3
    :goto_0
    iget p1, p0, Landroidx/picker/widget/e1;->B:I

    iget v0, p0, Landroidx/picker/widget/e1;->A:I

    sub-int v0, p1, v0

    iget v1, p0, Landroidx/picker/widget/e1;->F0:I

    if-lt v0, v1, :cond_7

    iget v0, p0, Landroidx/picker/widget/e1;->z:I

    sub-int/2addr p1, v0

    iput p1, p0, Landroidx/picker/widget/e1;->B:I

    array-length p1, v8

    sub-int/2addr p1, v7

    invoke-static {v8, v4, v8, v7, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget p1, v8, v7

    sub-int/2addr p1, v7

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->P:Z

    if-eqz v0, :cond_4

    iget v0, p0, Landroidx/picker/widget/e1;->m:I

    if-ge p1, v0, :cond_4

    iget p1, p0, Landroidx/picker/widget/e1;->n:I

    :cond_4
    aput p1, v8, v4

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->k(I)V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->N()V

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->m0:Z

    if-nez p1, :cond_5

    aget p1, v8, v6

    invoke-virtual {p0, p1, v7}, Landroidx/picker/widget/e1;->k0(IZ)V

    iput-boolean v7, p0, Landroidx/picker/widget/e1;->G0:Z

    goto :goto_1

    :cond_5
    iget p1, p0, Landroidx/picker/widget/e1;->p:I

    if-eq p1, v7, :cond_6

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->q:Z

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s()V

    :cond_6
    :goto_1
    iget-boolean p1, p0, Landroidx/picker/widget/e1;->P:Z

    if-nez p1, :cond_3

    aget p1, v8, v6

    iget v0, p0, Landroidx/picker/widget/e1;->m:I

    if-gt p1, v0, :cond_3

    iget p1, p0, Landroidx/picker/widget/e1;->A:I

    iput p1, p0, Landroidx/picker/widget/e1;->B:I

    goto :goto_0

    :cond_7
    :goto_2
    iget p1, p0, Landroidx/picker/widget/e1;->B:I

    iget v0, p0, Landroidx/picker/widget/e1;->A:I

    sub-int v0, p1, v0

    iget v1, p0, Landroidx/picker/widget/e1;->F0:I

    neg-int v1, v1

    if-gt v0, v1, :cond_b

    iget v0, p0, Landroidx/picker/widget/e1;->z:I

    add-int/2addr p1, v0

    iput p1, p0, Landroidx/picker/widget/e1;->B:I

    array-length p1, v8

    sub-int/2addr p1, v7

    invoke-static {v8, v7, v8, v4, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p1, v8

    add-int/lit8 p1, p1, -0x2

    aget p1, v8, p1

    add-int/2addr p1, v7

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->P:Z

    if-eqz v0, :cond_8

    iget v0, p0, Landroidx/picker/widget/e1;->n:I

    if-le p1, v0, :cond_8

    iget p1, p0, Landroidx/picker/widget/e1;->m:I

    :cond_8
    array-length v0, v8

    sub-int/2addr v0, v7

    aput p1, v8, v0

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->k(I)V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->N()V

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->m0:Z

    if-nez p1, :cond_9

    aget p1, v8, v6

    invoke-virtual {p0, p1, v7}, Landroidx/picker/widget/e1;->k0(IZ)V

    iput-boolean v7, p0, Landroidx/picker/widget/e1;->G0:Z

    goto :goto_3

    :cond_9
    iget p1, p0, Landroidx/picker/widget/e1;->p:I

    if-eq p1, v7, :cond_a

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->q:Z

    if-eqz p1, :cond_a

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s()V

    :cond_a
    :goto_3
    iget-boolean p1, p0, Landroidx/picker/widget/e1;->P:Z

    if-nez p1, :cond_7

    aget p1, v8, v6

    iget v0, p0, Landroidx/picker/widget/e1;->n:I

    if-lt p1, v0, :cond_7

    iget p1, p0, Landroidx/picker/widget/e1;->A:I

    iput p1, p0, Landroidx/picker/widget/e1;->B:I

    goto :goto_2

    :cond_b
    :goto_4
    return-void
.end method

.method public final R()V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/picker/widget/e1;->e0:Z

    iget-object v0, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070954

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/e1;->k:I

    iget-object v1, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v0, p0, Landroidx/picker/widget/e1;->k:I

    int-to-float v0, v0

    iget-object v1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->f0:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0, v2}, Landroidx/picker/widget/e1;->W(Z)V

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    iput-boolean v2, p0, Landroidx/picker/widget/e1;->f0:Z

    :goto_0
    return-void
.end method

.method public final S(I)V
    .locals 4

    iget-object v0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->r(Landroid/content/Context;)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    iget v0, p0, Landroidx/picker/widget/e1;->q0:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, 0x2

    new-array v0, p1, [I

    iget v1, p0, Landroidx/picker/widget/e1;->r0:I

    const/4 v2, 0x0

    aput v1, v0, v2

    iget v1, p0, Landroidx/picker/widget/e1;->s0:I

    const/4 v3, 0x1

    aput v1, v0, v3

    iget-object v1, p0, Landroidx/picker/widget/e1;->P0:Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    new-array p1, p1, [I

    iget v0, p0, Landroidx/picker/widget/e1;->s0:I

    aput v0, p1, v2

    iget v0, p0, Landroidx/picker/widget/e1;->r0:I

    aput v0, p1, v3

    iget-object v0, p0, Landroidx/picker/widget/e1;->Q0:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final T(I)V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/picker/widget/e1;->w0:Z

    iput p1, p0, Landroidx/picker/widget/e1;->t0:I

    iget-object p1, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->r(Landroid/content/Context;)V

    const/4 p1, 0x2

    new-array v1, p1, [I

    iget v2, p0, Landroidx/picker/widget/e1;->r0:I

    const/4 v3, 0x0

    aput v2, v1, v3

    iget v2, p0, Landroidx/picker/widget/e1;->s0:I

    aput v2, v1, v0

    iget-object v2, p0, Landroidx/picker/widget/e1;->P0:Landroid/animation/ValueAnimator;

    invoke-virtual {v2, v1}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    new-array p1, p1, [I

    iget v1, p0, Landroidx/picker/widget/e1;->s0:I

    aput v1, p1, v3

    iget v1, p0, Landroidx/picker/widget/e1;->r0:I

    aput v1, p1, v0

    iget-object v0, p0, Landroidx/picker/widget/e1;->Q0:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final U(I)V
    .locals 1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    iget-object v0, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f130315

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->c:Ljava/lang/String;

    goto :goto_0

    :pswitch_1
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f130310

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->c:Ljava/lang/String;

    goto :goto_0

    :pswitch_2
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f13030d

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->c:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p1, ""

    iput-object p1, p0, Landroidx/picker/widget/e1;->c:Ljava/lang/String;

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x3e5
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final V([Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    iget-object v0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    if-eqz p1, :cond_1

    const p1, 0x80001

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setRawInputType(I)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setRawInputType(I)V

    :goto_0
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->q0()V

    return-void
.end method

.method public final W(Z)V
    .locals 4

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->f0:Z

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->g0:Z

    if-ne v0, p1, :cond_0

    goto/16 :goto_1

    :cond_0
    iput-boolean p1, p0, Landroidx/picker/widget/e1;->g0:Z

    iget-object v0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->q0()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->P()V

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->m0:Z

    if-nez p1, :cond_1

    iget p1, p0, Landroidx/picker/widget/e1;->A:I

    iput p1, p0, Landroidx/picker/widget/e1;->B:I

    iget-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->abortAnimation()V

    iget-object p1, p0, Landroidx/picker/widget/e1;->D:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->abortAnimation()V

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->S0:Z

    iget-object p1, p0, Landroidx/picker/widget/e1;->R0:Landroidx/dynamicanimation/animation/q;

    invoke-virtual {p1}, Landroidx/dynamicanimation/animation/k;->c()V

    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->I(I)V

    :cond_1
    move-object p1, v2

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    const/high16 v3, 0x40000

    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->X0:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->n()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p1

    check-cast p1, Landroidx/picker/widget/b1;

    if-eqz p1, :cond_8

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/16 v3, 0x80

    invoke-virtual {p1, v1, v3, v0}, Landroidx/picker/widget/b1;->performAction(IILandroid/os/Bundle;)Z

    goto :goto_0

    :cond_2
    iget p1, p0, Landroidx/picker/widget/e1;->p:I

    const/4 v3, 0x1

    if-eq p1, v3, :cond_3

    iget-boolean v3, p0, Landroidx/picker/widget/e1;->q:Z

    if-eqz v3, :cond_3

    iget v3, p0, Landroidx/picker/widget/e1;->o:I

    rem-int/2addr v3, p1

    if-eqz v3, :cond_3

    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->b(Z)V

    :cond_3
    iget-object p1, p0, Landroidx/picker/widget/e1;->O0:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_4
    iget-object p1, p0, Landroidx/picker/widget/e1;->N0:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_5
    iget-object p1, p0, Landroidx/picker/widget/e1;->P0:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_6
    iget-object p1, p0, Landroidx/picker/widget/e1;->Q0:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_7
    iget p1, p0, Landroidx/picker/widget/e1;->r0:I

    iput p1, p0, Landroidx/picker/widget/e1;->q0:I

    iget p1, p0, Landroidx/picker/widget/e1;->K0:F

    iput p1, p0, Landroidx/picker/widget/e1;->M0:F

    const/4 p1, 0x4

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    move-object p1, v2

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    const/high16 v0, 0x20000

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    :cond_8
    :goto_0
    const/4 p1, -0x1

    iput p1, p0, Landroidx/picker/widget/e1;->b0:I

    check-cast v2, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    iget-object p1, p0, Landroidx/picker/widget/e1;->t:Landroidx/picker/widget/t0;

    if-eqz p1, :cond_9

    iget-boolean p0, p0, Landroidx/picker/widget/e1;->g0:Z

    invoke-interface {p1, p0}, Landroidx/picker/widget/t0;->a(Z)V

    :cond_9
    :goto_1
    return-void
.end method

.method public final X(Z)V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    if-nez p1, :cond_0

    iget p1, p0, Landroidx/picker/widget/e1;->S:I

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->p0()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->I(I)V

    :cond_0
    return-void
.end method

.method public final Y(Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Landroidx/picker/widget/e1;->V0:Ljava/lang/String;

    return-void
.end method

.method public final Z()V
    .locals 2

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->x0:Z

    iget-object v1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/picker/widget/e1;->B0:Landroid/graphics/Typeface;

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :goto_0
    return-void
.end method

.method public final a0(I)V
    .locals 3

    iget-object p0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/TextView;->getFilters()[Landroid/text/InputFilter;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v2, p1}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 p1, 0x2

    new-array p1, p1, [Landroid/text/InputFilter;

    aput-object v0, p1, v1

    const/4 v0, 0x1

    aput-object v2, p1, v0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    return-void
.end method

.method public final b(Z)V
    .locals 4

    iget v0, p0, Landroidx/picker/widget/e1;->p:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Landroidx/picker/widget/e1;->q:Z

    if-eqz p1, :cond_3

    iget p1, p0, Landroidx/picker/widget/e1;->o:I

    rem-int v2, p1, v0

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    div-int/lit8 v3, v0, 0x2

    sub-int/2addr p1, v2

    if-gt v2, v3, :cond_2

    goto :goto_0

    :cond_2
    add-int/2addr p1, v0

    :goto_0
    invoke-virtual {p0, p1, v1}, Landroidx/picker/widget/e1;->k0(IZ)V

    :cond_3
    :goto_1
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s()V

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b0(I)V
    .locals 3

    iget v0, p0, Landroidx/picker/widget/e1;->n:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-ltz p1, :cond_3

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->P:Z

    iget v1, p0, Landroidx/picker/widget/e1;->p:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    add-int/2addr v0, p1

    rem-int/2addr v0, v1

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iput p1, p0, Landroidx/picker/widget/e1;->n:I

    iget v0, p0, Landroidx/picker/widget/e1;->o:I

    if-ge p1, v0, :cond_2

    iput p1, p0, Landroidx/picker/widget/e1;->o:I

    :cond_2
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s0()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->q0()V

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "maxValue must be >= 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final c(Z)V
    .locals 13

    iget-object v0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p0, v0}, Landroidx/picker/widget/e1;->w(Landroid/widget/Scroller;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Landroidx/picker/widget/e1;->E:Landroid/widget/Scroller;

    invoke-virtual {p0, v0}, Landroidx/picker/widget/e1;->w(Landroid/widget/Scroller;)Z

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Landroidx/picker/widget/e1;->F:I

    if-eqz p1, :cond_1

    iget-object v1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget p1, p0, Landroidx/picker/widget/e1;->z:I

    neg-int v5, p1

    const/16 v6, 0x1f4

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    :cond_1
    iget-object v7, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    iget v11, p0, Landroidx/picker/widget/e1;->z:I

    const/16 v12, 0x1f4

    invoke-virtual/range {v7 .. v12}, Landroid/widget/Scroller;->startScroll(IIIII)V

    :goto_0
    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final c0(I)V
    .locals 2

    iget v0, p0, Landroidx/picker/widget/e1;->m:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-ltz p1, :cond_3

    iget v0, p0, Landroidx/picker/widget/e1;->p:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    rem-int v0, p1, v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iput p1, p0, Landroidx/picker/widget/e1;->m:I

    iget v0, p0, Landroidx/picker/widget/e1;->o:I

    if-le p1, v0, :cond_2

    iput p1, p0, Landroidx/picker/widget/e1;->o:I

    :cond_2
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s0()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->q0()V

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "minValue must be >= 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final d()V
    .locals 3

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->S0:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, p0, Landroidx/picker/widget/e1;->E:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    iget v2, p0, Landroidx/picker/widget/e1;->F:I

    if-nez v2, :cond_2

    invoke-virtual {v0}, Landroid/widget/Scroller;->getStartY()I

    move-result v2

    iput v2, p0, Landroidx/picker/widget/e1;->F:I

    :cond_2
    iget v2, p0, Landroidx/picker/widget/e1;->F:I

    sub-int v2, v1, v2

    invoke-virtual {p0, v2}, Landroidx/picker/widget/e1;->Q(I)V

    iput v1, p0, Landroidx/picker/widget/e1;->F:I

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    if-ne v0, v1, :cond_4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/picker/widget/e1;->l(I)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    :cond_3
    invoke-virtual {p0, v0}, Landroidx/picker/widget/e1;->I(I)V

    goto :goto_0

    :cond_4
    iget v0, p0, Landroidx/picker/widget/e1;->S:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    goto :goto_0

    :cond_5
    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_6
    :goto_0
    return-void
.end method

.method public final d0()V
    .locals 1

    const/high16 v0, 0x2000000

    iget-object p0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setImeOptions(I)V

    const-string v0, "inputType=month_edittext"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    const-string v0, ""

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final e()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    return p0
.end method

.method public final e0(I)V
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFlags()I

    move-result v1

    if-eq v1, p1, :cond_0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setFlags(I)V

    iget-object v0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setPaintFlags(I)V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->q0()V

    :cond_0
    return-void
.end method

.method public final f()I
    .locals 2

    iget v0, p0, Landroidx/picker/widget/e1;->n:I

    iget v1, p0, Landroidx/picker/widget/e1;->m:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    iget p0, p0, Landroidx/picker/widget/e1;->z:I

    mul-int/2addr v0, p0

    return v0
.end method

.method public final f0(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Landroidx/picker/widget/e1;->d:Ljava/lang/String;

    iget-object p0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker$CustomEditText;

    iput-object p1, p0, Landroidx/picker/widget/SeslNumberPicker$CustomEditText;->e:Ljava/lang/String;

    return-void
.end method

.method public final g(Landroid/view/MotionEvent;)Z
    .locals 7

    iget-object v0, p0, Landroidx/picker/widget/e1;->X0:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iget-boolean v2, p0, Landroidx/picker/widget/e1;->g0:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    iget v2, p0, Landroidx/picker/widget/e1;->W:I

    if-gt v0, v2, :cond_1

    move v0, v3

    goto :goto_1

    :cond_1
    iget v2, p0, Landroidx/picker/widget/e1;->X:I

    if-gt v2, v0, :cond_2

    const/4 v0, 0x3

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x2

    :goto_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/16 v2, 0x100

    const/16 v4, 0x80

    const/4 v5, 0x7

    const/high16 v6, -0x80000000

    if-eq p1, v5, :cond_6

    const/16 v5, 0x9

    if-eq p1, v5, :cond_6

    const/16 v0, 0xa

    if-eq p1, v0, :cond_3

    return v1

    :cond_3
    iget p1, p0, Landroidx/picker/widget/e1;->Y:I

    if-eq p1, v6, :cond_5

    if-ne p1, v6, :cond_4

    goto :goto_2

    :cond_4
    iput v6, p0, Landroidx/picker/widget/e1;->Y:I

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->n()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p0

    check-cast p0, Landroidx/picker/widget/b1;

    invoke-virtual {p0, v6, v4}, Landroidx/picker/widget/b1;->h(II)V

    invoke-virtual {p0, p1, v2}, Landroidx/picker/widget/b1;->h(II)V

    :goto_2
    return v3

    :cond_5
    return v1

    :cond_6
    iget p1, p0, Landroidx/picker/widget/e1;->Y:I

    if-ne p1, v0, :cond_7

    goto :goto_3

    :cond_7
    iput v0, p0, Landroidx/picker/widget/e1;->Y:I

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->n()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p0

    check-cast p0, Landroidx/picker/widget/b1;

    invoke-virtual {p0, v0, v4}, Landroidx/picker/widget/b1;->h(II)V

    invoke-virtual {p0, p1, v2}, Landroidx/picker/widget/b1;->h(II)V

    :goto_3
    if-eq v0, v6, :cond_8

    move v1, v3

    :cond_8
    return v1
.end method

.method public final g0(Landroid/graphics/Typeface;)V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/picker/widget/e1;->v0:Z

    iput-object p1, p0, Landroidx/picker/widget/e1;->A0:Landroid/graphics/Typeface;

    iget-object p1, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    iget-object v1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->B0:Landroid/graphics/Typeface;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->Z()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->q0()V

    return-void
.end method

.method public final h(Landroid/view/KeyEvent;)Z
    .locals 7

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/4 v1, 0x3

    const/16 v2, 0x42

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq p1, v2, :cond_e

    const/16 v6, 0xa0

    if-eq p1, v6, :cond_e

    iget-object v6, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    if-nez v0, :cond_16

    const/16 p0, 0x15

    if-eq p1, p0, :cond_2

    const/16 p0, 0x16

    if-eq p1, p0, :cond_0

    goto/16 :goto_0

    :cond_0
    check-cast v6, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v6, v2}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, v2}, Landroid/view/View;->requestFocus(I)Z

    :cond_1
    return v5

    :cond_2
    check-cast v6, Landroidx/picker/widget/SeslNumberPicker;

    const/16 p0, 0x11

    invoke-virtual {v6, p0}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1, p0}, Landroid/view/View;->requestFocus(I)Z

    :cond_3
    return v5

    :pswitch_1
    iget-boolean v2, p0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz v2, :cond_4

    return v4

    :cond_4
    if-nez v0, :cond_c

    const/16 v0, 0x14

    if-ne p1, v0, :cond_8

    iget p1, p0, Landroidx/picker/widget/e1;->b0:I

    if-eq p1, v5, :cond_7

    if-eq p1, v3, :cond_5

    goto/16 :goto_0

    :cond_5
    iget-boolean p1, p0, Landroidx/picker/widget/e1;->P:Z

    if-nez p1, :cond_6

    iget p1, p0, Landroidx/picker/widget/e1;->o:I

    iget v0, p0, Landroidx/picker/widget/e1;->n:I

    if-ne p1, v0, :cond_6

    return v4

    :cond_6
    iput v1, p0, Landroidx/picker/widget/e1;->b0:I

    check-cast v6, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v6}, Landroid/view/View;->invalidate()V

    return v5

    :cond_7
    iput v3, p0, Landroidx/picker/widget/e1;->b0:I

    check-cast v6, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v6}, Landroid/view/View;->invalidate()V

    return v5

    :cond_8
    const/16 v0, 0x13

    if-ne p1, v0, :cond_16

    iget p1, p0, Landroidx/picker/widget/e1;->b0:I

    if-eq p1, v3, :cond_a

    if-eq p1, v1, :cond_9

    goto/16 :goto_0

    :cond_9
    iput v3, p0, Landroidx/picker/widget/e1;->b0:I

    check-cast v6, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v6}, Landroid/view/View;->invalidate()V

    return v5

    :cond_a
    iget-boolean p1, p0, Landroidx/picker/widget/e1;->P:Z

    if-nez p1, :cond_b

    iget p1, p0, Landroidx/picker/widget/e1;->o:I

    iget v0, p0, Landroidx/picker/widget/e1;->m:I

    if-ne p1, v0, :cond_b

    return v4

    :cond_b
    iput v5, p0, Landroidx/picker/widget/e1;->b0:I

    check-cast v6, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v6}, Landroid/view/View;->invalidate()V

    return v5

    :cond_c
    if-ne v0, v5, :cond_16

    iget-object p1, p0, Landroidx/picker/widget/e1;->X0:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_16

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->n()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p1

    check-cast p1, Landroidx/picker/widget/b1;

    if-eqz p1, :cond_d

    iget p0, p0, Landroidx/picker/widget/e1;->b0:I

    const/16 v0, 0x40

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v0, v1}, Landroidx/picker/widget/b1;->performAction(IILandroid/os/Bundle;)Z

    :cond_d
    return v5

    :cond_e
    :pswitch_2
    iget-boolean p1, p0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz p1, :cond_f

    return v4

    :cond_f
    if-ne v0, v5, :cond_16

    iget p1, p0, Landroidx/picker/widget/e1;->b0:I

    if-ne p1, v3, :cond_11

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->f0:Z

    if-nez p1, :cond_10

    return v4

    :cond_10
    iget-object p1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->n0()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->P()V

    return v5

    :cond_11
    iget-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-eqz p1, :cond_16

    iget p1, p0, Landroidx/picker/widget/e1;->b0:I

    if-eq p1, v5, :cond_14

    if-eq p1, v1, :cond_12

    goto :goto_0

    :cond_12
    invoke-virtual {p0, v4}, Landroidx/picker/widget/e1;->o0(Z)V

    invoke-virtual {p0, v5}, Landroidx/picker/widget/e1;->c(Z)V

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->P:Z

    if-nez p1, :cond_13

    iget p1, p0, Landroidx/picker/widget/e1;->o:I

    iget v0, p0, Landroidx/picker/widget/e1;->n:I

    sub-int/2addr v0, v5

    if-ne p1, v0, :cond_13

    iput v3, p0, Landroidx/picker/widget/e1;->b0:I

    :cond_13
    invoke-virtual {p0, v5}, Landroidx/picker/widget/e1;->o0(Z)V

    goto :goto_0

    :cond_14
    invoke-virtual {p0, v4}, Landroidx/picker/widget/e1;->o0(Z)V

    invoke-virtual {p0, v4}, Landroidx/picker/widget/e1;->c(Z)V

    iget-boolean p1, p0, Landroidx/picker/widget/e1;->P:Z

    if-nez p1, :cond_15

    iget p1, p0, Landroidx/picker/widget/e1;->o:I

    iget v0, p0, Landroidx/picker/widget/e1;->m:I

    add-int/2addr v0, v5

    if-ne p1, v0, :cond_15

    iput v3, p0, Landroidx/picker/widget/e1;->b0:I

    :cond_15
    invoke-virtual {p0, v5}, Landroidx/picker/widget/e1;->o0(Z)V

    :cond_16
    :goto_0
    return v4

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public final h0(F)V
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Landroidx/picker/widget/e1;->k:I

    iget-object v0, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget p1, p0, Landroidx/picker/widget/e1;->k:I

    int-to-float p1, p1

    iget-object v0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->q0()V

    return-void
.end method

.method public final i(Landroid/view/MotionEvent;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->P()V

    :goto_0
    return-void
.end method

.method public final i0(Landroid/graphics/Typeface;)V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/picker/widget/e1;->v0:Z

    iput-object p1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->A0:Landroid/graphics/Typeface;

    iget-object p1, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    iget-object v1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p1, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/e1;->B0:Landroid/graphics/Typeface;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->Z()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->q0()V

    return-void
.end method

.method public final j(Landroid/view/MotionEvent;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->P()V

    :goto_0
    return-void
.end method

.method public final j0(I)V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/picker/widget/e1;->R0:Landroidx/dynamicanimation/animation/q;

    iget-boolean v0, v0, Landroidx/dynamicanimation/animation/k;->f:Z

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->p0()V

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/picker/widget/e1;->k0(IZ)V

    return-void
.end method

.method public final k(I)V
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/e1;->v:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget v1, p0, Landroidx/picker/widget/e1;->m:I

    if-lt p1, v1, :cond_3

    iget v2, p0, Landroidx/picker/widget/e1;->n:I

    if-le p1, v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    if-eqz v2, :cond_2

    sub-int p0, p1, v1

    aget-object p0, v2, p0

    goto :goto_1

    :cond_2
    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->m(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_3
    :goto_0
    const-string p0, ""

    :goto_1
    invoke-virtual {v0, p1, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public final k0(IZ)V
    .locals 5

    iget v0, p0, Landroidx/picker/widget/e1;->o:I

    iget-object v1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    if-ne v0, p1, :cond_1

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->u()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    check-cast v1, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    :cond_0
    return-void

    :cond_1
    iget-boolean v0, p0, Landroidx/picker/widget/e1;->P:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->q(I)I

    move-result p1

    goto :goto_0

    :cond_2
    iget v0, p0, Landroidx/picker/widget/e1;->m:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v0, p0, Landroidx/picker/widget/e1;->n:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_0
    iget v0, p0, Landroidx/picker/widget/e1;->o:I

    iput p1, p0, Landroidx/picker/widget/e1;->o:I

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    iget-object p1, p0, Landroidx/picker/widget/e1;->X0:Landroid/view/accessibility/AccessibilityManager;

    if-eqz p2, :cond_8

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_7

    iget-boolean p2, p0, Landroidx/picker/widget/e1;->m0:Z

    if-nez p2, :cond_7

    iget p2, p0, Landroidx/picker/widget/e1;->o:I

    invoke-virtual {p0, p2}, Landroidx/picker/widget/e1;->q(I)I

    move-result p2

    iget v2, p0, Landroidx/picker/widget/e1;->n:I

    if-gt p2, v2, :cond_4

    iget-object v2, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    if-nez v2, :cond_3

    invoke-virtual {p0, p2}, Landroidx/picker/widget/e1;->m(I)Ljava/lang/String;

    goto :goto_1

    :cond_3
    iget v3, p0, Landroidx/picker/widget/e1;->m:I

    sub-int/2addr p2, v3

    aget-object p2, v2, p2

    :cond_4
    :goto_1
    move-object p2, v1

    check-cast p2, Landroidx/picker/widget/SeslNumberPicker;

    const/4 v2, 0x4

    invoke-virtual {p2, v2}, Landroid/view/View;->sendAccessibilityEvent(I)V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->n()Landroid/view/accessibility/AccessibilityNodeProvider;

    move-result-object p2

    check-cast p2, Landroidx/picker/widget/b1;

    iget-boolean v2, p0, Landroidx/picker/widget/e1;->f0:Z

    const/4 v3, 0x2

    if-nez v2, :cond_5

    if-eqz p2, :cond_5

    const/16 v2, 0x40

    const/4 v4, 0x0

    invoke-virtual {p2, v3, v2, v4}, Landroidx/picker/widget/b1;->performAction(IILandroid/os/Bundle;)Z

    :cond_5
    if-eqz p2, :cond_7

    iget-boolean v2, p0, Landroidx/picker/widget/e1;->P:Z

    if-nez v2, :cond_7

    iget v2, p0, Landroidx/picker/widget/e1;->o:I

    iget v4, p0, Landroidx/picker/widget/e1;->n:I

    if-eq v2, v4, :cond_6

    iget v4, p0, Landroidx/picker/widget/e1;->m:I

    if-ne v2, v4, :cond_7

    :cond_6
    const/16 v2, 0x8

    invoke-virtual {p2, v3, v2}, Landroidx/picker/widget/b1;->h(II)V

    :cond_7
    iget-object p2, p0, Landroidx/picker/widget/e1;->s:Landroidx/picker/widget/v0;

    if-eqz p2, :cond_8

    move-object v2, v1

    check-cast v2, Landroidx/picker/widget/SeslNumberPicker;

    iget v3, p0, Landroidx/picker/widget/e1;->o:I

    invoke-interface {p2, v2, v0, v3}, Landroidx/picker/widget/v0;->b(Landroidx/picker/widget/SeslNumberPicker;II)V

    :cond_8
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s()V

    move-object p0, v1

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_9

    move-object p0, v1

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eqz p0, :cond_9

    move-object p0, v1

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    move-object p1, v1

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    check-cast v1, Landroidx/picker/widget/SeslNumberPicker;

    const/4 p2, 0x1

    invoke-interface {p0, p1, v1, p2}, Landroid/view/ViewParent;->notifySubtreeAccessibilityStateChanged(Landroid/view/View;Landroid/view/View;I)V

    :cond_9
    return-void
.end method

.method public final l(I)Z
    .locals 9

    iget v0, p0, Landroidx/picker/widget/e1;->A:I

    const/high16 v1, -0x80000000

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    return v2

    :cond_0
    iget v1, p0, Landroidx/picker/widget/e1;->B:I

    sub-int/2addr v0, v1

    if-eqz v0, :cond_4

    iput v2, p0, Landroidx/picker/widget/e1;->F:I

    iget-boolean v1, p0, Landroidx/picker/widget/e1;->G0:Z

    if-nez v1, :cond_1

    if-eqz p1, :cond_1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v1, p0, Landroidx/picker/widget/e1;->z:I

    if-ge p1, v1, :cond_1

    if-lez v0, :cond_2

    goto :goto_0

    :cond_1
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v1, p0, Landroidx/picker/widget/e1;->z:I

    div-int/lit8 v3, v1, 0x2

    if-le p1, v3, :cond_3

    if-lez v0, :cond_2

    :goto_0
    neg-int v1, v1

    :cond_2
    add-int/2addr v0, v1

    :cond_3
    move v7, v0

    iget-object v3, p0, Landroidx/picker/widget/e1;->E:Landroid/widget/Scroller;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v8, 0x12c

    invoke-virtual/range {v3 .. v8}, Landroid/widget/Scroller;->startScroll(IIIII)V

    iget-object p1, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    iput-boolean v2, p0, Landroidx/picker/widget/e1;->G0:Z

    const/4 p0, 0x1

    return p0

    :cond_4
    iput-boolean v2, p0, Landroidx/picker/widget/e1;->G0:Z

    return v2
.end method

.method public final l0(Z)V
    .locals 0

    iput-boolean p1, p0, Landroidx/picker/widget/e1;->Q:Z

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s0()V

    return-void
.end method

.method public final m(I)Ljava/lang/String;
    .locals 4

    iget-object p0, p0, Landroidx/picker/widget/e1;->u:Landroidx/picker/widget/s0;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    check-cast p0, Landroidx/picker/widget/w0;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    iget-char v2, p0, Landroidx/picker/widget/w0;->b:C

    invoke-static {v1}, Landroid/icu/text/DecimalFormatSymbols;->getInstance(Ljava/util/Locale;)Landroid/icu/text/DecimalFormatSymbols;

    move-result-object v3

    invoke-virtual {v3}, Landroid/icu/text/DecimalFormatSymbols;->getZeroDigit()C

    move-result v3

    if-eq v2, v3, :cond_0

    new-instance v2, Ljava/util/Formatter;

    iget-object v3, p0, Landroidx/picker/widget/w0;->a:Ljava/lang/StringBuilder;

    invoke-direct {v2, v3, v1}, Ljava/util/Formatter;-><init>(Ljava/lang/Appendable;Ljava/util/Locale;)V

    iput-object v2, p0, Landroidx/picker/widget/w0;->c:Ljava/util/Formatter;

    invoke-static {v1}, Landroid/icu/text/DecimalFormatSymbols;->getInstance(Ljava/util/Locale;)Landroid/icu/text/DecimalFormatSymbols;

    move-result-object v1

    invoke-virtual {v1}, Landroid/icu/text/DecimalFormatSymbols;->getZeroDigit()C

    move-result v1

    iput-char v1, p0, Landroidx/picker/widget/w0;->b:C

    :cond_0
    iget-object v1, p0, Landroidx/picker/widget/w0;->d:[Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v0

    iget-object v1, p0, Landroidx/picker/widget/w0;->a:Ljava/lang/StringBuilder;

    monitor-enter v1

    :try_start_0
    iget-object p1, p0, Landroidx/picker/widget/w0;->a:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {p1, v0, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    iget-object p1, p0, Landroidx/picker/widget/w0;->c:Ljava/util/Formatter;

    const-string v0, "%02d"

    iget-object v2, p0, Landroidx/picker/widget/w0;->d:[Ljava/lang/Object;

    invoke-virtual {p1, v0, v2}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Landroidx/picker/widget/w0;->c:Ljava/util/Formatter;

    invoke-virtual {p0}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v0

    const-string p1, "%d"

    invoke-static {p0, p1, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public final m0()V
    .locals 1

    const/high16 v0, 0x2000000

    iget-object p0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setImeOptions(I)V

    const-string v0, "inputType=YearDateTime_edittext"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    const-string v0, ""

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final n()Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/e1;->c0:Landroidx/picker/widget/b1;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/picker/widget/b1;

    invoke-direct {v0, p0}, Landroidx/picker/widget/b1;-><init>(Landroidx/picker/widget/e1;)V

    iput-object v0, p0, Landroidx/picker/widget/e1;->c0:Landroidx/picker/widget/b1;

    :cond_0
    iget-object p0, p0, Landroidx/picker/widget/e1;->c0:Landroidx/picker/widget/b1;

    return-object p0
.end method

.method public final n0()V
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    invoke-virtual {v0, p0}, Landroid/view/inputmethod/InputMethodManager;->viewClicked(Landroid/view/View;)V

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_0
    return-void
.end method

.method public final o()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/graphics/Paint;->getFlags()I

    move-result p0

    return p0
.end method

.method public final o0(Z)V
    .locals 6

    iget-object v0, p0, Landroidx/picker/widget/e1;->O0:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Landroidx/picker/widget/e1;->Q0:Landroid/animation/ValueAnimator;

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    iget-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->getDuration()I

    move-result p1

    :goto_0
    add-int/lit8 p1, p1, 0x64

    int-to-long v3, p1

    invoke-virtual {v0, v3, v4}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    iget-object p1, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p0}, Landroid/widget/Scroller;->getDuration()I

    move-result v2

    :goto_1
    add-int/lit8 v2, v2, 0x64

    int-to-long p0, v2

    invoke-virtual {v1, p0, p1}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_2

    :cond_2
    const/4 p1, 0x2

    new-array v3, p1, [F

    iget v4, p0, Landroidx/picker/widget/e1;->M0:F

    aput v4, v3, v2

    iget v4, p0, Landroidx/picker/widget/e1;->J0:F

    const/4 v5, 0x1

    aput v4, v3, v5

    iget-object v4, p0, Landroidx/picker/widget/e1;->N0:Landroid/animation/ValueAnimator;

    invoke-virtual {v4, v3}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    new-array p1, p1, [I

    iget v3, p0, Landroidx/picker/widget/e1;->q0:I

    aput v3, p1, v2

    iget v2, p0, Landroidx/picker/widget/e1;->s0:I

    aput v2, p1, v5

    iget-object p0, p0, Landroidx/picker/widget/e1;->P0:Landroid/animation/ValueAnimator;

    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->start()V

    :goto_2
    return-void
.end method

.method public final p(Ljava/lang/String;)I
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    if-nez v0, :cond_0

    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget p0, p0, Landroidx/picker/widget/e1;->m:I

    add-int/2addr p0, v0

    return p0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :try_start_1
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    return p0

    :catch_0
    iget p0, p0, Landroidx/picker/widget/e1;->m:I

    return p0
.end method

.method public final p0()V
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    iget-object v0, p0, Landroidx/picker/widget/e1;->E:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    iget-object v1, p0, Landroidx/picker/widget/e1;->D:Landroid/widget/OverScroller;

    invoke-virtual {v1}, Landroid/widget/OverScroller;->abortAnimation()V

    iget-object v1, p0, Landroidx/picker/widget/e1;->R0:Landroidx/dynamicanimation/animation/q;

    invoke-virtual {v1}, Landroidx/dynamicanimation/animation/k;->c()V

    const/4 v1, 0x0

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->S0:Z

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->m0:Z

    iget-object v2, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {p0, v2}, Landroidx/picker/widget/e1;->w(Landroid/widget/Scroller;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0, v0}, Landroidx/picker/widget/e1;->w(Landroid/widget/Scroller;)Z

    :cond_0
    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->l(I)Z

    return-void
.end method

.method public final q(I)I
    .locals 1

    iget v0, p0, Landroidx/picker/widget/e1;->n:I

    if-le p1, v0, :cond_0

    iget p0, p0, Landroidx/picker/widget/e1;->m:I

    sub-int/2addr p1, p0

    sub-int/2addr v0, p0

    add-int/lit8 v0, v0, 0x1

    rem-int/2addr p1, v0

    add-int/2addr p1, p0

    return p1

    :cond_0
    iget p0, p0, Landroidx/picker/widget/e1;->m:I

    if-ge p1, p0, :cond_1

    sub-int p1, v0, p1

    sub-int p0, v0, p0

    add-int/lit8 p0, p0, 0x1

    rem-int/2addr p1, p0

    sub-int/2addr v0, p1

    return v0

    :cond_1
    return p1
.end method

.method public final q0()V
    .locals 7

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->j:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    iget-object v1, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    const/4 v2, 0x0

    if-nez v0, :cond_4

    const/4 v0, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x9

    if-gt v3, v4, :cond_2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v2

    const-string v6, "%d"

    invoke-static {v4, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    cmpl-float v5, v4, v0

    if-lez v5, :cond_1

    move v0, v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    iget v3, p0, Landroidx/picker/widget/e1;->n:I

    :goto_1
    if-lez v3, :cond_3

    add-int/lit8 v2, v2, 0x1

    div-int/lit8 v3, v3, 0xa

    goto :goto_1

    :cond_3
    int-to-float v3, v2

    mul-float/2addr v3, v0

    float-to-int v0, v3

    goto :goto_3

    :cond_4
    array-length v0, v0

    move v3, v2

    move v4, v3

    :goto_2
    if-ge v2, v0, :cond_6

    iget-object v5, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    int-to-float v6, v3

    cmpl-float v6, v5, v6

    if-lez v6, :cond_5

    float-to-int v3, v5

    iget-object v4, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_6
    move v0, v3

    move v2, v4

    :goto_3
    iget-object v3, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    add-int/2addr v5, v4

    add-int/2addr v5, v0

    invoke-static {v3}, Lzn/a;->J(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {v1}, Lt5/f;->n(Landroid/graphics/Paint;)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    add-int/lit8 v2, v2, 0x2

    mul-int/2addr v2, v0

    add-int/2addr v5, v2

    :cond_7
    iget v0, p0, Landroidx/picker/widget/e1;->i:I

    if-eq v0, v5, :cond_9

    iget v0, p0, Landroidx/picker/widget/e1;->h:I

    if-le v5, v0, :cond_8

    iput v5, p0, Landroidx/picker/widget/e1;->i:I

    goto :goto_4

    :cond_8
    iput v0, p0, Landroidx/picker/widget/e1;->i:I

    :goto_4
    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_9
    return-void
.end method

.method public final r(Landroid/content/Context;)V
    .locals 4

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->w0:Z

    iget-object v1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    iget v0, p0, Landroidx/picker/widget/e1;->t0:I

    iput v0, p0, Landroidx/picker/widget/e1;->s0:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    sget-object v3, Lq0/p;->a:Ljava/lang/ThreadLocal;

    const v3, 0x7f0604ec

    invoke-static {v0, v3, v2}, Lq0/j;->a(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/e1;->r0:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const v2, 0x7f0604ef

    invoke-static {v0, v2, p1}, Lq0/j;->a(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)I

    move-result p1

    iput p1, p0, Landroidx/picker/widget/e1;->u0:I

    iget p1, p0, Landroidx/picker/widget/e1;->r0:I

    iput p1, p0, Landroidx/picker/widget/e1;->q0:I

    iget-object v0, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget p1, p0, Landroidx/picker/widget/e1;->u0:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setHighlightColor(I)V

    iget-object p0, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    sget-object v3, Lq0/p;->a:Ljava/lang/ThreadLocal;

    const v3, 0x7f0604ed

    invoke-static {v0, v3, v2}, Lq0/j;->a(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/e1;->s0:I

    invoke-virtual {v1}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v0

    iget-object v2, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v2}, Landroidx/picker/widget/SeslNumberPicker;->getEnableStateSet()[I

    move-result-object v2

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    iput v0, p0, Landroidx/picker/widget/e1;->r0:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const v2, 0x7f0604ee

    invoke-static {v0, v2, p1}, Lq0/j;->a(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)I

    move-result p1

    iput p1, p0, Landroidx/picker/widget/e1;->u0:I

    iget v0, p0, Landroidx/picker/widget/e1;->r0:I

    iput v0, p0, Landroidx/picker/widget/e1;->q0:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setHighlightColor(I)V

    :goto_0
    return-void
.end method

.method public final r0()Z
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/e1;->l:[Ljava/lang/String;

    if-nez v0, :cond_0

    iget v0, p0, Landroidx/picker/widget/e1;->o:I

    invoke-virtual {p0, v0}, Landroidx/picker/widget/e1;->m(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget v1, p0, Landroidx/picker/widget/e1;->o:I

    iget v2, p0, Landroidx/picker/widget/e1;->m:I

    sub-int/2addr v1, v2

    aget-object v0, v0, v1

    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object p0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    invoke-static {v0, p0}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public final s()V
    .locals 5

    iget-object v0, p0, Landroidx/picker/widget/e1;->v:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->m0:Z

    iget-object v1, p0, Landroidx/picker/widget/e1;->w:[I

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    aget v0, v1, v0

    goto :goto_0

    :cond_0
    iget v0, p0, Landroidx/picker/widget/e1;->o:I

    :goto_0
    const/4 v2, 0x0

    :goto_1
    array-length v3, v1

    if-ge v2, v3, :cond_3

    add-int/lit8 v3, v2, -0x2

    iget-boolean v4, p0, Landroidx/picker/widget/e1;->q:Z

    if-eqz v4, :cond_1

    iget v4, p0, Landroidx/picker/widget/e1;->p:I

    goto :goto_2

    :cond_1
    const/4 v4, 0x1

    :goto_2
    mul-int/2addr v3, v4

    add-int/2addr v3, v0

    iget-boolean v4, p0, Landroidx/picker/widget/e1;->P:Z

    if-eqz v4, :cond_2

    invoke-virtual {p0, v3}, Landroidx/picker/widget/e1;->q(I)I

    move-result v3

    :cond_2
    aput v3, v1, v2

    invoke-virtual {p0, v3}, Landroidx/picker/widget/e1;->k(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public final s0()V
    .locals 4

    iget v0, p0, Landroidx/picker/widget/e1;->n:I

    iget v1, p0, Landroidx/picker/widget/e1;->m:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Landroidx/picker/widget/e1;->w:[I

    array-length v1, v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-eqz v0, :cond_1

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->Q:Z

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    iget-boolean v0, p0, Landroidx/picker/widget/e1;->P:Z

    if-eq v0, v2, :cond_2

    iput-boolean v2, p0, Landroidx/picker/widget/e1;->P:Z

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->s()V

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_2
    return-void
.end method

.method public final t()Z
    .locals 2

    iget v0, p0, Landroidx/picker/widget/e1;->p:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    iget-boolean p0, p0, Landroidx/picker/widget/e1;->q:Z

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final u()Z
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

.method public final v(II)I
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

.method public final w(Landroid/widget/Scroller;)Z
    .locals 5

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    invoke-virtual {p1}, Landroid/widget/Scroller;->getFinalY()I

    move-result v1

    invoke-virtual {p1}, Landroid/widget/Scroller;->getCurrY()I

    move-result p1

    sub-int/2addr v1, p1

    iget p1, p0, Landroidx/picker/widget/e1;->z:I

    const/4 v2, 0x0

    if-nez p1, :cond_0

    return v2

    :cond_0
    iget v3, p0, Landroidx/picker/widget/e1;->B:I

    add-int/2addr v3, v1

    iget v4, p0, Landroidx/picker/widget/e1;->A:I

    sub-int/2addr v4, v3

    if-eqz v4, :cond_3

    rem-int/2addr v4, p1

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v2, p0, Landroidx/picker/widget/e1;->z:I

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

    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->Q(I)V

    return v0

    :cond_3
    return v2
.end method

.method public final x()V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object p0, p0, Landroidx/picker/widget/e1;->i0:Landroidx/picker/widget/c1;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void
.end method

.method public final y()V
    .locals 4

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->y0:Z

    iget-object v1, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "bold_text"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iput-boolean v1, p0, Landroidx/picker/widget/e1;->y0:Z

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Landroidx/picker/widget/e1;->x:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    :cond_1
    iget-boolean v0, p0, Landroidx/picker/widget/e1;->v0:Z

    if-eqz v0, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->u()Z

    move-result v0

    iget-object v1, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    if-eqz v0, :cond_3

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget-object v0, p0, Landroidx/picker/widget/e1;->C0:Landroid/graphics/Typeface;

    iput-object v0, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-static {v0, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Landroidx/picker/widget/e1;->A0:Landroid/graphics/Typeface;

    iget-object v0, p0, Landroidx/picker/widget/e1;->z0:Landroid/graphics/Typeface;

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Landroidx/picker/widget/e1;->B0:Landroid/graphics/Typeface;

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->Z()V

    return-void

    :cond_3
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->Z()V

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->q0()V

    return-void
.end method

.method public final z()V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/e1;->D:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    iget-object v0, p0, Landroidx/picker/widget/e1;->R0:Landroidx/dynamicanimation/animation/q;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/k;->c()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/picker/widget/e1;->S0:Z

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->P()V

    iget-object v0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object p0, p0, Landroidx/picker/widget/e1;->i0:Landroidx/picker/widget/c1;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void
.end method
