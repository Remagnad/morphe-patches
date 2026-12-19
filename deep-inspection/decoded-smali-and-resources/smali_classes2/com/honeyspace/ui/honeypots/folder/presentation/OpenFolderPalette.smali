.class public final Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final synthetic j:I


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Lmm/j;

.field public i:Leb/r1;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "OpenFolderPalette"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->e:Ljava/lang/String;

    const/16 p2, 0xf

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->h:Lmm/j;

    return-void
.end method

.method public static c(ILhb/i0;)Z
    .locals 1

    invoke-virtual {p1}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/FolderStyle;->supportThemeColor()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    if-lt p0, v0, :cond_1

    :cond_0
    invoke-virtual {p1}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/model/FolderStyle;->isNightModeTheme()Z

    move-result p1

    if-eqz p1, :cond_2

    if-nez p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-object p0
.end method

.method private final setSelectBorder(Lhb/i0;)V
    .locals 6

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080209

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v1

    iget p1, p1, Lhb/i0;->q:I

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColorIndex(I)I

    move-result p1

    const/4 v1, 0x0

    const/4 v3, 0x6

    invoke-static {v1, v3}, Lk9/c;->X0(II)Lan/c;

    move-result-object v1

    invoke-virtual {v1}, Lan/a;->u()Lan/b;

    move-result-object v1

    :goto_0
    iget-boolean v3, v1, Lan/b;->i:Z

    if-eqz v3, :cond_2

    invoke-virtual {v1}, Lnm/t;->a()I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type android.widget.ImageView"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/widget/ImageView;

    if-ne p1, v3, :cond_0

    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    const/4 v5, -0x1

    if-ne p1, v5, :cond_1

    const/4 v5, 0x5

    if-ne v3, v5, :cond_1

    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public final a(Lbb/k;Z)Landroid/animation/AnimatorSet;
    .locals 19

    move-object/from16 v0, p0

    move/from16 v1, p2

    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v3, 0x2

    new-array v4, v3, [Landroid/animation/Animator;

    new-instance v5, Landroid/animation/AnimatorSet;

    invoke-direct {v5}, Landroid/animation/AnimatorSet;-><init>()V

    sget-object v6, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    new-array v7, v3, [F

    if-eqz v1, :cond_0

    const/high16 v9, 0x3f000000    # 0.5f

    goto :goto_0

    :cond_0
    const/high16 v9, 0x3f800000    # 1.0f

    :goto_0
    const/4 v10, 0x0

    aput v9, v7, v10

    if-eqz v1, :cond_1

    const/high16 v11, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    const/4 v11, 0x0

    :goto_1
    const/4 v12, 0x1

    aput v11, v7, v12

    move-object/from16 v11, p1

    iget-object v13, v11, Lbb/k;->h:Landroid/widget/ImageView;

    invoke-static {v13, v6, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    const-wide/16 v14, 0xc8

    invoke-virtual {v6, v14, v15}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    sget-object v7, Lgb/a;->a:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {v6, v7}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v5, v6}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    sget-object v6, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v7, v12, [F

    if-eqz v1, :cond_2

    const/high16 v16, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_2
    const/16 v16, 0x0

    :goto_2
    aput v16, v7, v10

    invoke-static {v13, v6, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    const-wide/16 v8, 0x64

    invoke-virtual {v6, v8, v9}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    sget-object v7, Lgb/a;->c:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v6, v7}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v5, v6}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {v5, v8, v9}, Landroid/animation/AnimatorSet;->setStartDelay(J)V

    aput-object v5, v4, v10

    new-instance v5, Landroid/animation/AnimatorSet;

    invoke-direct {v5}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-virtual/range {p1 .. p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v6

    const-string v7, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v6, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    sub-int/2addr v6, v12

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v7

    if-ne v7, v12, :cond_3

    move v7, v12

    goto :goto_3

    :cond_3
    move v7, v10

    :goto_3
    if-eqz v7, :cond_4

    const/high16 v7, -0x3d600000    # -80.0f

    goto :goto_4

    :cond_4
    const/high16 v7, 0x42a00000    # 80.0f

    :goto_4
    invoke-static {v10, v6}, Lk9/c;->X0(II)Lan/c;

    move-result-object v8

    invoke-virtual {v8}, Lan/a;->u()Lan/b;

    move-result-object v8

    :goto_5
    iget-boolean v9, v8, Lan/b;->i:Z

    if-eqz v9, :cond_a

    invoke-virtual {v8}, Lnm/t;->a()I

    move-result v9

    invoke-virtual {v0, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    if-eqz v1, :cond_5

    move-object/from16 v17, v4

    int-to-long v3, v6

    div-long v3, v14, v3

    add-int/lit8 v18, v6, 0x1

    sub-int v9, v18, v9

    int-to-long v13, v9

    goto :goto_6

    :cond_5
    move-object/from16 v17, v4

    add-int/lit8 v9, v9, 0x1

    sub-int v3, v6, v9

    int-to-long v3, v3

    const-wide/16 v13, 0xf

    :goto_6
    mul-long/2addr v3, v13

    sget-object v9, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v13, v12, [F

    if-eqz v1, :cond_6

    const/high16 v14, 0x3f800000    # 1.0f

    goto :goto_7

    :cond_6
    const/4 v14, 0x0

    :goto_7
    aput v14, v13, v10

    invoke-static {v11, v9, v13}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v9

    invoke-virtual {v9, v3, v4}, Landroid/animation/Animator;->setStartDelay(J)V

    new-instance v13, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v13}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v9, v13}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v5, v9}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    sget-object v9, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    const/4 v13, 0x2

    new-array v14, v13, [F

    if-eqz v1, :cond_7

    move v13, v7

    goto :goto_8

    :cond_7
    const/4 v13, 0x0

    :goto_8
    aput v13, v14, v10

    if-eqz v1, :cond_8

    const/4 v13, 0x0

    goto :goto_9

    :cond_8
    move v13, v7

    :goto_9
    aput v13, v14, v12

    invoke-static {v11, v9, v14}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v9

    invoke-virtual {v9, v3, v4}, Landroid/animation/Animator;->setStartDelay(J)V

    if-eqz v1, :cond_9

    sget-object v3, Lgb/a;->d:Landroid/view/animation/PathInterpolator;

    goto :goto_a

    :cond_9
    sget-object v3, Lgb/a;->e:Landroid/view/animation/PathInterpolator;

    :goto_a
    invoke-virtual {v9, v3}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v5, v9}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-object/from16 v4, v17

    const/4 v3, 0x2

    const-wide/16 v14, 0xc8

    goto :goto_5

    :cond_a
    move-object/from16 v17, v4

    const-wide/16 v3, 0x96

    invoke-virtual {v5, v3, v4}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    aput-object v5, v17, v12

    move-object/from16 v3, v17

    invoke-virtual {v2, v3}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    new-instance v3, Landroidx/recyclerview/widget/a0;

    const/4 v4, 0x2

    invoke-direct {v3, v4, v0, v1}, Landroidx/recyclerview/widget/a0;-><init>(ILandroid/view/ViewGroup;Z)V

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v2
.end method

.method public final b(Lhb/i0;)V
    .locals 10

    const-string v0, "viewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x6

    invoke-static {v0, v1}, Lk9/c;->X0(II)Lan/c;

    move-result-object v0

    invoke-virtual {v0}, Lan/a;->u()Lan/b;

    move-result-object v0

    :cond_0
    :goto_0
    iget-boolean v1, v0, Lan/b;->i:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lnm/t;->a()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    if-eqz v8, :cond_0

    new-instance v9, Lcom/honeyspace/search/plugin/honeyboard/a;

    const/4 v7, 0x4

    move-object v2, v9

    move-object v3, p0

    move-object v4, v8

    move v5, v1

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/search/plugin/honeyboard/a;-><init>(Lcom/honeyspace/common/log/LogTag;Landroid/view/View;ILjava/lang/Object;I)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v1, p1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->c(ILhb/i0;)Z

    move-result v2

    if-eqz v2, :cond_0

    check-cast v8, Landroid/widget/ImageView;

    invoke-virtual {p1}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColor(I)I

    move-result v1

    invoke-virtual {p0, v8, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->e(Landroid/widget/ImageView;I)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->setSelectBorder(Lhb/i0;)V

    return-void
.end method

.method public final d(Landroid/view/View;ILhb/i0;Z)V
    .locals 3

    const/16 v0, 0xc

    invoke-static {p3, p2, p4, v0}, Lhb/i0;->t1(Lhb/i0;IZI)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f1302b3

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_0
    invoke-direct {p0, p3}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->setSelectBorder(Lhb/i0;)V

    if-eqz p4, :cond_1

    const/4 p0, 0x6

    goto :goto_0

    :cond_1
    move p0, p2

    :goto_0
    const-wide/16 v0, 0x1

    invoke-virtual {p3, p0, v0, v1}, Lhb/i0;->G0(IJ)V

    if-eqz p4, :cond_3

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result p0

    if-nez p0, :cond_2

    const-wide/16 v0, 0x0

    :cond_2
    invoke-virtual {p3, v0, v1}, Lhb/i0;->H0(J)V

    :cond_3
    return-void
.end method

.method public final e(Landroid/widget/ImageView;I)V
    .locals 5

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/ui/common/util/BitmapUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/BitmapUtils;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "context.resources"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const v4, 0x7f08011e

    invoke-virtual {v2, v3, v4, p2}, Lcom/honeyspace/ui/common/util/BitmapUtils;->createColoredBitmap(Landroid/content/res/Resources;II)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v2, "resources"

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-static {p2, p0, v2}, Lk9/c;->x(Landroid/graphics/Bitmap;Landroid/content/res/Resources;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final f(Landroid/view/View;Lhb/i0;)V
    .locals 10

    const-string v0, "viewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Leb/r1;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v2, p2, Lhb/i0;->q:I

    new-instance v3, Lg1/l;

    const/4 v4, 0x4

    invoke-direct {v3, p0, p1, v4, p2}, Lg1/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-direct {v0, v2, v1, v3}, Leb/r1;-><init>(ILandroid/content/Context;Lg1/l;)V

    const-string p1, "show"

    invoke-static {v0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of p1, v1, Landroid/app/Activity;

    const/4 v9, 0x1

    const v3, 0x7f140175

    if-eqz p1, :cond_0

    new-instance p1, Lr2/b;

    new-instance v4, Lj/f;

    invoke-direct {v4, v1, v3}, Lj/f;-><init>(Landroid/content/Context;I)V

    new-instance v5, Leb/q1;

    const/4 v1, 0x0

    invoke-direct {v5, v0, v1}, Leb/q1;-><init>(Leb/r1;I)V

    invoke-virtual {v0}, Leb/r1;->a()[I

    move-result-object v7

    const/4 v8, 0x1

    move-object v3, p1

    move v6, v2

    invoke-direct/range {v3 .. v8}, Lr2/b;-><init>(Landroid/content/Context;Lr2/a;I[IZ)V

    invoke-virtual {p1}, Landroid/app/Dialog;->create()V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p1, Lr2/b;->m:Landroidx/picker3/widget/SeslColorPicker;

    invoke-virtual {v2}, Landroidx/picker3/widget/SeslColorPicker;->getRecentColorInfo()Landroidx/picker3/widget/n;

    move-result-object v3

    iput-object v1, v3, Landroidx/picker3/widget/n;->c:Ljava/lang/Integer;

    invoke-virtual {v2}, Landroidx/picker3/widget/SeslColorPicker;->h()V

    invoke-virtual {v2, v9}, Landroidx/picker3/widget/SeslColorPicker;->setOpacityBarEnabled(Z)V

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    iput-object p1, v0, Leb/r1;->k:Lr2/b;

    goto :goto_0

    :cond_0
    new-instance p1, Leb/e4;

    new-instance v4, Lj/f;

    invoke-direct {v4, v1, v3}, Lj/f;-><init>(Landroid/content/Context;I)V

    new-instance v1, Leb/q1;

    invoke-direct {v1, v0, v9}, Leb/q1;-><init>(Leb/r1;I)V

    invoke-virtual {v0}, Leb/r1;->a()[I

    move-result-object v3

    invoke-direct {p1, v4, v1, v2, v3}, Leb/e4;-><init>(Lj/f;Leb/q1;I[I)V

    invoke-virtual {p1}, Landroid/app/Dialog;->create()V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p1, Lr2/b;->m:Landroidx/picker3/widget/SeslColorPicker;

    invoke-virtual {v2}, Landroidx/picker3/widget/SeslColorPicker;->getRecentColorInfo()Landroidx/picker3/widget/n;

    move-result-object v3

    iput-object v1, v3, Landroidx/picker3/widget/n;->c:Ljava/lang/Integer;

    invoke-virtual {v2}, Landroidx/picker3/widget/SeslColorPicker;->h()V

    invoke-virtual {v2, v9}, Landroidx/picker3/widget/SeslColorPicker;->setOpacityBarEnabled(Z)V

    invoke-virtual {p1}, Leb/e4;->show()V

    iput-object p1, v0, Leb/r1;->k:Lr2/b;

    :goto_0
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->i:Leb/r1;

    const/4 p0, 0x6

    const-wide/16 v0, 0x0

    invoke-virtual {p2, p0, v0, v1}, Lhb/i0;->G0(IJ)V

    return-void
.end method

.method public final getPicker()Leb/r1;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->i:Leb/r1;

    return-object p0
.end method

.method public final getShowPaletteButtons()Lmm/n;
    .locals 3

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v0, 0x1

    if-ltz v0, :cond_0

    check-cast v1, Landroid/view/View;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    move v0, v2

    goto :goto_0

    :cond_0
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final setPicker(Leb/r1;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->i:Leb/r1;

    return-void
.end method
