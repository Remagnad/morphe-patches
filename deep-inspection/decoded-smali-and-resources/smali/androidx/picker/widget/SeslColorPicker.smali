.class public Landroidx/picker/widget/SeslColorPicker;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field public A:[Ljava/lang/String;

.field public final B:Landroidx/picker/widget/a0;

.field public final e:Landroid/content/Context;

.field public final h:Landroid/content/res/Resources;

.field public final i:Landroidx/picker/widget/c0;

.field public j:Z

.field public final k:Z

.field public final l:F

.field public m:Landroid/view/View;

.field public n:Landroid/view/View;

.field public o:Landroid/widget/ImageView;

.field public p:Landroid/widget/ImageView;

.field public q:Landroid/graphics/drawable/GradientDrawable;

.field public r:Landroid/graphics/drawable/GradientDrawable;

.field public s:Landroidx/picker/widget/SeslOpacitySeekBar;

.field public t:Landroid/widget/FrameLayout;

.field public u:Landroidx/picker/widget/SeslColorSwatchView;

.field public v:Landroid/widget/LinearLayout;

.field public w:Landroid/widget/TextView;

.field public x:Landroid/view/View;

.field public final y:Landroidx/picker/widget/f1;

.field public final z:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 18

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v1, 0x3

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    iput-boolean v3, v0, Landroidx/picker/widget/SeslColorPicker;->j:Z

    const/4 v4, 0x0

    iput-object v4, v0, Landroidx/picker/widget/SeslColorPicker;->A:[Ljava/lang/String;

    new-instance v4, Landroidx/picker/widget/a0;

    invoke-direct {v4, v0, v3}, Landroidx/picker/widget/a0;-><init>(Landroid/widget/LinearLayout;I)V

    iput-object v4, v0, Landroidx/picker/widget/SeslColorPicker;->B:Landroidx/picker/widget/a0;

    move-object/from16 v4, p1

    iput-object v4, v0, Landroidx/picker/widget/SeslColorPicker;->e:Landroid/content/Context;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iput-object v5, v0, Landroidx/picker/widget/SeslColorPicker;->h:Landroid/content/res/Resources;

    new-instance v6, Landroid/util/TypedValue;

    invoke-direct {v6}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v7

    const v8, 0x7f04029d

    const/4 v9, 0x1

    invoke-virtual {v7, v8, v6, v9}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v6, v6, Landroid/util/TypedValue;->data:I

    if-eqz v6, :cond_0

    move v6, v9

    goto :goto_0

    :cond_0
    move v6, v3

    :goto_0
    iput-boolean v6, v0, Landroidx/picker/widget/SeslColorPicker;->k:Z

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->fontScale:F

    iput v6, v0, Landroidx/picker/widget/SeslColorPicker;->l:F

    invoke-static/range {p1 .. p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const v6, 0x7f0d0170

    invoke-virtual {v4, v6, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    new-instance v4, Landroidx/picker/widget/f1;

    invoke-direct {v4}, Landroidx/picker/widget/f1;-><init>()V

    iput-object v4, v0, Landroidx/picker/widget/SeslColorPicker;->y:Landroidx/picker/widget/f1;

    iget-object v4, v4, Landroidx/picker/widget/f1;->d:Ljava/util/ArrayList;

    iput-object v4, v0, Landroidx/picker/widget/SeslColorPicker;->z:Ljava/util/ArrayList;

    new-instance v4, Landroidx/picker/widget/c0;

    invoke-direct {v4, v3}, Landroidx/picker/widget/c0;-><init>(I)V

    iput-object v4, v0, Landroidx/picker/widget/SeslColorPicker;->i:Landroidx/picker/widget/c0;

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    const/4 v6, 0x2

    if-ne v4, v9, :cond_3

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v7, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x3f800000    # 1.0f

    rem-float v8, v7, v8

    const/4 v10, 0x0

    cmpl-float v8, v8, v10

    if-eqz v8, :cond_3

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    div-float v7, v4, v7

    float-to-int v7, v7

    move v8, v3

    :goto_1
    if-ge v8, v1, :cond_2

    aget v10, v2, v8

    if-ne v10, v7, :cond_1

    move v2, v9

    goto :goto_2

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_2
    if-eqz v2, :cond_3

    const v2, 0x7f0707af

    invoke-virtual {v5, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const v7, 0x7f070769

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    mul-int/2addr v7, v6

    add-int/2addr v7, v2

    int-to-float v7, v7

    cmpg-float v7, v4, v7

    if-gez v7, :cond_3

    int-to-float v2, v2

    sub-float/2addr v4, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v4, v2

    float-to-int v2, v4

    const v4, 0x7f07076b

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    const v7, 0x7f070768

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    const v7, 0x7f0a04ad

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout;

    invoke-virtual {v7, v2, v4, v2, v5}, Landroid/view/View;->setPadding(IIII)V

    :cond_3
    const v2, 0x7f0a04ac

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Landroidx/picker/widget/SeslColorPicker;->o:Landroid/widget/ImageView;

    const v2, 0x7f0a04b4

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Landroidx/picker/widget/SeslColorPicker;->p:Landroid/widget/ImageView;

    iget-boolean v2, v0, Landroidx/picker/widget/SeslColorPicker;->k:Z

    if-eqz v2, :cond_4

    const v2, 0x7f060449

    goto :goto_3

    :cond_4
    const v2, 0x7f060448

    :goto_3
    iget-object v4, v0, Landroidx/picker/widget/SeslColorPicker;->h:Landroid/content/res/Resources;

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    const v5, 0x7f0a04ab

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const v7, 0x7f0a04b3

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget v2, v0, Landroidx/picker/widget/SeslColorPicker;->l:F

    const v8, 0x3f99999a    # 1.2f

    cmpl-float v10, v2, v8

    const-wide v11, 0x3ff3333340000000L    # 1.2000000476837158

    const v13, 0x7f0707be

    if-lez v10, :cond_5

    invoke-virtual {v4, v13}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    float-to-double v14, v4

    invoke-static {v14, v15}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v16

    mul-double v16, v16, v11

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v5, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-static {v14, v15}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    mul-double/2addr v1, v11

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v7, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_5
    const v1, 0x7f0a04aa

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->m:Landroid/view/View;

    const v1, 0x7f0a04b2

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->n:Landroid/view/View;

    iget-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->p:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    iput-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->q:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->i:Landroidx/picker/widget/c0;

    invoke-virtual {v1}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v2, v0, Landroidx/picker/widget/SeslColorPicker;->q:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_6
    iget-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->o:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    iput-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->r:Landroid/graphics/drawable/GradientDrawable;

    const v1, 0x7f0a04a7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/picker/widget/SeslColorSwatchView;

    iput-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->u:Landroidx/picker/widget/SeslColorSwatchView;

    new-instance v2, Landroidx/picker/widget/f0;

    invoke-direct {v2, v0}, Landroidx/picker/widget/f0;-><init>(Landroid/view/ViewGroup;)V

    iput-object v2, v1, Landroidx/picker/widget/SeslColorSwatchView;->e:Landroidx/picker/widget/f0;

    const v1, 0x7f0a04af

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/picker/widget/SeslOpacitySeekBar;

    iput-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->s:Landroidx/picker/widget/SeslOpacitySeekBar;

    const v1, 0x7f0a04b0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->t:Landroid/widget/FrameLayout;

    iget-boolean v1, v0, Landroidx/picker/widget/SeslColorPicker;->j:Z

    if-nez v1, :cond_7

    iget-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->s:Landroidx/picker/widget/SeslOpacitySeekBar;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->t:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_7
    iget-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->s:Landroidx/picker/widget/SeslOpacitySeekBar;

    iget-object v2, v0, Landroidx/picker/widget/SeslColorPicker;->i:Landroidx/picker/widget/c0;

    invoke-virtual {v2}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0xff

    invoke-virtual {v1, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Landroidx/picker/widget/SeslOpacitySeekBar;->a(I)V

    :cond_8
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v4, 0x7f0802eb

    invoke-virtual {v2, v4}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/GradientDrawable;

    iput-object v2, v1, Landroidx/picker/widget/SeslOpacitySeekBar;->e:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f0802ed

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/AbsSeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v3}, Landroid/widget/AbsSeekBar;->setThumbOffset(I)V

    iget-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->s:Landroidx/picker/widget/SeslOpacitySeekBar;

    new-instance v2, Landroidx/picker/widget/y;

    invoke-direct {v2, v0}, Landroidx/picker/widget/y;-><init>(Landroidx/picker/widget/SeslColorPicker;)V

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    iget-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->s:Landroidx/picker/widget/SeslOpacitySeekBar;

    new-instance v2, Landroidx/picker/widget/z;

    invoke-direct {v2, v3, v0}, Landroidx/picker/widget/z;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->t:Landroid/widget/FrameLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Landroidx/picker/widget/SeslColorPicker;->h:Landroid/content/res/Resources;

    const v5, 0x7f1302fa

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v7, 0x7f130302

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v5, 0x7f1302e3

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const v1, 0x7f0a04bd

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->v:Landroid/widget/LinearLayout;

    const v1, 0x7f0a04bc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->w:Landroid/widget/TextView;

    const v1, 0x7f0a04b5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->x:Landroid/view/View;

    const/4 v1, 0x6

    new-array v2, v1, [Ljava/lang/String;

    iget-object v4, v0, Landroidx/picker/widget/SeslColorPicker;->h:Landroid/content/res/Resources;

    const v5, 0x7f1302ce

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v3

    const v5, 0x7f1302d2

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v9

    const v5, 0x7f1302d1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v6

    const v5, 0x7f1302cd

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x3

    aput-object v5, v2, v6

    const v5, 0x7f1302cc

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x4

    aput-object v5, v2, v6

    const v5, 0x7f1302d0

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x5

    aput-object v5, v2, v6

    iput-object v2, v0, Landroidx/picker/widget/SeslColorPicker;->A:[Ljava/lang/String;

    iget-boolean v2, v0, Landroidx/picker/widget/SeslColorPicker;->k:Z

    if-eqz v2, :cond_9

    const v5, 0x7f060454

    goto :goto_4

    :cond_9
    const v5, 0x7f060453

    :goto_4
    sget-object v6, Ln0/g;->a:Ljava/lang/Object;

    iget-object v6, v0, Landroidx/picker/widget/SeslColorPicker;->e:Landroid/content/Context;

    invoke-static {v6, v5}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result v5

    move v7, v3

    :goto_5
    if-ge v7, v1, :cond_a

    iget-object v9, v0, Landroidx/picker/widget/SeslColorPicker;->v:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v0, v9, v10}, Landroidx/picker/widget/SeslColorPicker;->c(Landroid/view/View;Ljava/lang/Integer;)V

    invoke-virtual {v9, v3}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v9, v3}, Landroid/view/View;->setClickable(Z)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_a
    iget v1, v0, Landroidx/picker/widget/SeslColorPicker;->l:F

    cmpl-float v5, v1, v8

    if-lez v5, :cond_b

    invoke-virtual {v4, v13}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    iget-object v5, v0, Landroidx/picker/widget/SeslColorPicker;->w:Landroid/widget/TextView;

    int-to-float v4, v4

    div-float/2addr v4, v1

    float-to-double v7, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    mul-double/2addr v7, v11

    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v7

    double-to-float v1, v7

    invoke-virtual {v5, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_b
    if-eqz v2, :cond_c

    const v1, 0x7f060456

    goto :goto_6

    :cond_c
    const v1, 0x7f060455

    :goto_6
    invoke-static {v6, v1}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result v1

    iget-object v2, v0, Landroidx/picker/widget/SeslColorPicker;->w:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, v0, Landroidx/picker/widget/SeslColorPicker;->x:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/SeslColorPicker;->d()V

    iget-object v1, v0, Landroidx/picker/widget/SeslColorPicker;->i:Landroidx/picker/widget/c0;

    invoke-virtual {v1}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/picker/widget/SeslColorPicker;->a(I)V

    :cond_d
    return-void

    :array_0
    .array-data 4
        0x140
        0x168
        0x19b
    .end array-data
.end method


# virtual methods
.method public final a(I)V
    .locals 4

    iget-object v0, p0, Landroidx/picker/widget/SeslColorPicker;->i:Landroidx/picker/widget/c0;

    invoke-virtual {v0, p1}, Landroidx/picker/widget/c0;->c(I)V

    iget-object v0, p0, Landroidx/picker/widget/SeslColorPicker;->u:Landroidx/picker/widget/SeslColorSwatchView;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Landroidx/picker/widget/SeslColorSwatchView;->b(I)Landroid/graphics/Point;

    move-result-object v1

    iget-boolean v2, v0, Landroidx/picker/widget/SeslColorSwatchView;->o:Z

    iget-object v3, v0, Landroidx/picker/widget/SeslColorSwatchView;->m:Landroid/graphics/Point;

    if-eqz v2, :cond_0

    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-virtual {v3, v2, v1}, Landroid/graphics/Point;->set(II)V

    :cond_0
    iget-boolean v1, v0, Landroidx/picker/widget/SeslColorSwatchView;->o:Z

    if-eqz v1, :cond_1

    iget-object v1, v0, Landroidx/picker/widget/SeslColorSwatchView;->i:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroidx/picker/widget/SeslColorSwatchView;->c(Landroid/graphics/Rect;)V

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    iget v1, v3, Landroid/graphics/Point;->y:I

    mul-int/lit8 v1, v1, 0xb

    iget v2, v3, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v2

    iput v1, v0, Landroidx/picker/widget/SeslColorSwatchView;->n:I

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    iput v1, v0, Landroidx/picker/widget/SeslColorSwatchView;->n:I

    :cond_2
    :goto_0
    iget-object v0, p0, Landroidx/picker/widget/SeslColorPicker;->s:Landroidx/picker/widget/SeslOpacitySeekBar;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Landroidx/picker/widget/SeslOpacitySeekBar;->a(I)V

    iget-object v1, v0, Landroidx/picker/widget/SeslOpacitySeekBar;->e:Landroid/graphics/drawable/GradientDrawable;

    iget-object v2, v0, Landroidx/picker/widget/SeslOpacitySeekBar;->h:[I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    iget-object v1, v0, Landroidx/picker/widget/SeslOpacitySeekBar;->e:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    iget-object v0, p0, Landroidx/picker/widget/SeslColorPicker;->q:Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_4

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroidx/picker/widget/SeslColorPicker;->b(II)V

    :cond_4
    return-void
.end method

.method public final b(II)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Landroidx/picker/widget/SeslColorPicker;->u:Landroidx/picker/widget/SeslColorSwatchView;

    if-eqz v2, :cond_0

    invoke-virtual {v2, p1}, Landroidx/picker/widget/SeslColorSwatchView;->a(I)Ljava/lang/StringBuilder;

    move-result-object v1

    :cond_0
    if-eqz v1, :cond_1

    const-string p1, ", "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_1
    iget-object p1, p0, Landroidx/picker/widget/SeslColorPicker;->h:Landroid/content/res/Resources;

    const/4 v1, 0x0

    if-eqz p2, :cond_3

    const/4 v2, 0x1

    if-eq p2, v2, :cond_2

    goto :goto_0

    :cond_2
    const p2, 0x7f1302f9

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroidx/picker/widget/SeslColorPicker;->n:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_3
    const p2, 0x7f1302d5

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroidx/picker/widget/SeslColorPicker;->m:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public final c(Landroid/view/View;Ljava/lang/Integer;)V
    .locals 6

    iget-boolean v0, p0, Landroidx/picker/widget/SeslColorPicker;->k:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0802f3

    goto :goto_0

    :cond_0
    const v0, 0x7f0802f2

    :goto_0
    iget-object v1, p0, Landroidx/picker/widget/SeslColorPicker;->e:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_1
    const/16 p2, 0x3d

    const/4 v1, 0x0

    invoke-static {p2, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p2

    new-instance v2, Landroid/content/res/ColorStateList;

    const/4 v3, 0x1

    new-array v4, v3, [[I

    new-array v5, v1, [I

    aput-object v5, v4, v1

    new-array v3, v3, [I

    aput p2, v3, v1

    invoke-direct {v2, v4, v3}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    new-instance p2, Landroid/graphics/drawable/RippleDrawable;

    const/4 v1, 0x0

    invoke-direct {p2, v2, v0, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Landroidx/picker/widget/SeslColorPicker;->B:Landroidx/picker/widget/a0;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final d()V
    .locals 6

    iget-object v0, p0, Landroidx/picker/widget/SeslColorPicker;->i:Landroidx/picker/widget/c0;

    invoke-virtual {v0}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Landroidx/picker/widget/SeslColorPicker;->s:Landroidx/picker/widget/SeslOpacitySeekBar;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, v1, Landroidx/picker/widget/SeslOpacitySeekBar;->e:Landroid/graphics/drawable/GradientDrawable;

    if-eqz v4, :cond_0

    iget-object v5, v1, Landroidx/picker/widget/SeslOpacitySeekBar;->h:[I

    aput v3, v5, v2

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    iget-object v3, v1, Landroidx/picker/widget/SeslOpacitySeekBar;->e:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getMax()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_0
    iget-object v1, p0, Landroidx/picker/widget/SeslColorPicker;->q:Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0, v2}, Landroidx/picker/widget/SeslColorPicker;->b(II)V

    :cond_1
    return-void
.end method

.method public final e()V
    .locals 10

    iget-object v0, p0, Landroidx/picker/widget/SeslColorPicker;->z:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Landroidx/picker/widget/SeslColorPicker;->h:Landroid/content/res/Resources;

    const v6, 0x7f1302fb

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move v5, v1

    :goto_1
    const/4 v6, 0x6

    if-ge v5, v6, :cond_2

    iget-object v6, p0, Landroidx/picker/widget/SeslColorPicker;->v:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    if-ge v5, v2, :cond_1

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {p0, v6, v8}, Landroidx/picker/widget/SeslColorPicker;->c(Landroid/view/View;Ljava/lang/Integer;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Landroidx/picker/widget/SeslColorPicker;->u:Landroidx/picker/widget/SeslColorSwatchView;

    invoke-virtual {v9, v7}, Landroidx/picker/widget/SeslColorSwatchView;->a(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Landroidx/picker/widget/SeslColorPicker;->A:[Ljava/lang/String;

    aget-object v9, v9, v5

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v1, v7}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setClickable(Z)V

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    iget-object v3, p0, Landroidx/picker/widget/SeslColorPicker;->y:Landroidx/picker/widget/f1;

    iget-object v4, v3, Landroidx/picker/widget/f1;->b:Ljava/lang/Integer;

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Landroidx/picker/widget/SeslColorPicker;->r:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v0, v1}, Landroidx/picker/widget/SeslColorPicker;->b(II)V

    iget-object v1, p0, Landroidx/picker/widget/SeslColorPicker;->q:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v0}, Landroidx/picker/widget/SeslColorPicker;->a(I)V

    goto :goto_2

    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Landroidx/picker/widget/SeslColorPicker;->r:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v0, v1}, Landroidx/picker/widget/SeslColorPicker;->b(II)V

    iget-object v1, p0, Landroidx/picker/widget/SeslColorPicker;->q:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v0}, Landroidx/picker/widget/SeslColorPicker;->a(I)V

    :cond_4
    :goto_2
    iget-object v0, v3, Landroidx/picker/widget/f1;->c:Ljava/lang/Integer;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Landroidx/picker/widget/SeslColorPicker;->q:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v0}, Landroidx/picker/widget/SeslColorPicker;->a(I)V

    :cond_5
    return-void
.end method

.method public getRecentColorInfo()Landroidx/picker/widget/f1;
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslColorPicker;->y:Landroidx/picker/widget/f1;

    return-object p0
.end method

.method public setOnColorChangedListener(Landroidx/picker/widget/b0;)V
    .locals 0

    return-void
.end method

.method public setOpacityBarEnabled(Z)V
    .locals 1

    iput-boolean p1, p0, Landroidx/picker/widget/SeslColorPicker;->j:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Landroidx/picker/widget/SeslColorPicker;->s:Landroidx/picker/widget/SeslOpacitySeekBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Landroidx/picker/widget/SeslColorPicker;->t:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method
