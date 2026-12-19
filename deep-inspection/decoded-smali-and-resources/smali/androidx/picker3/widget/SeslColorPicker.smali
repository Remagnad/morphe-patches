.class public Landroidx/picker3/widget/SeslColorPicker;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# static fields
.field public static c0:I = 0x6


# instance fields
.field public A:Landroid/widget/FrameLayout;

.field public B:Landroidx/picker3/widget/SeslGradientColorSeekBar;

.field public C:Landroidx/picker3/widget/SeslColorSwatchView;

.field public D:Landroidx/picker3/widget/SeslColorSpectrumView;

.field public E:Landroid/widget/LinearLayout;

.field public final F:Landroidx/picker3/widget/n;

.field public final G:Ljava/util/ArrayList;

.field public final H:Ljava/util/ArrayList;

.field public I:[Ljava/lang/String;

.field public J:Landroid/widget/EditText;

.field public K:Landroid/widget/EditText;

.field public L:Landroid/widget/EditText;

.field public M:Landroid/widget/EditText;

.field public N:Landroid/widget/EditText;

.field public O:Landroid/widget/EditText;

.field public P:Landroid/widget/EditText;

.field public Q:Z

.field public R:Z

.field public S:Z

.field public T:Z

.field public U:Z

.field public V:Z

.field public W:Z

.field public final a0:Landroidx/picker3/widget/h;

.field public final b0:Landroidx/picker3/widget/f;

.field public final e:[I

.field public final h:Landroid/content/Context;

.field public final i:Landroid/content/res/Resources;

.field public final j:Landroidx/picker/widget/c0;

.field public k:Z

.field public l:Z

.field public final m:Z

.field public n:Z

.field public o:Landroidx/picker3/widget/k;

.field public p:Ljava/lang/String;

.field public q:Landroid/widget/ImageView;

.field public r:Landroid/widget/ImageView;

.field public s:Landroid/widget/FrameLayout;

.field public t:Landroid/widget/FrameLayout;

.field public u:Landroid/widget/LinearLayout;

.field public final v:Lcom/google/android/material/tabs/TabLayout;

.field public w:Landroid/graphics/drawable/GradientDrawable;

.field public x:Landroid/graphics/drawable/GradientDrawable;

.field public final y:Landroid/widget/HorizontalScrollView;

.field public z:Landroidx/picker3/widget/SeslOpacitySeekBar;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 10

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x3

    new-array v0, p2, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->e:[I

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/picker3/widget/SeslColorPicker;->k:Z

    iput-boolean v0, p0, Landroidx/picker3/widget/SeslColorPicker;->l:Z

    iput-boolean v0, p0, Landroidx/picker3/widget/SeslColorPicker;->n:Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->H:Ljava/util/ArrayList;

    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->I:[Ljava/lang/String;

    iput-boolean v0, p0, Landroidx/picker3/widget/SeslColorPicker;->R:Z

    iput-boolean v0, p0, Landroidx/picker3/widget/SeslColorPicker;->S:Z

    iput-boolean v0, p0, Landroidx/picker3/widget/SeslColorPicker;->T:Z

    iput-boolean v0, p0, Landroidx/picker3/widget/SeslColorPicker;->U:Z

    iput-boolean v0, p0, Landroidx/picker3/widget/SeslColorPicker;->V:Z

    iput-boolean v0, p0, Landroidx/picker3/widget/SeslColorPicker;->W:Z

    new-instance v1, Landroidx/picker3/widget/h;

    invoke-direct {v1, p0}, Landroidx/picker3/widget/h;-><init>(Landroidx/picker3/widget/SeslColorPicker;)V

    iput-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->a0:Landroidx/picker3/widget/h;

    new-instance v1, Landroidx/picker3/widget/f;

    invoke-direct {v1, p0}, Landroidx/picker3/widget/f;-><init>(Landroidx/picker3/widget/SeslColorPicker;)V

    iput-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->b0:Landroidx/picker3/widget/f;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->h:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iput-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->i:Landroid/content/res/Resources;

    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const v3, 0x7f04029d

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v1, v1, Landroid/util/TypedValue;->data:I

    if-eqz v1, :cond_0

    move v1, v4

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput-boolean v1, p0, Landroidx/picker3/widget/SeslColorPicker;->m:Z

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v1, 0x7f0d0172

    invoke-virtual {p1, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a028a

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/HorizontalScrollView;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->y:Landroid/widget/HorizontalScrollView;

    new-instance p1, Landroidx/picker3/widget/n;

    invoke-direct {p1}, Landroidx/picker3/widget/n;-><init>()V

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->F:Landroidx/picker3/widget/n;

    iget-object p1, p1, Landroidx/picker3/widget/n;->d:Ljava/util/ArrayList;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->G:Ljava/util/ArrayList;

    const p1, 0x7f0a04bb

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/tabs/TabLayout;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->v:Lcom/google/android/material/tabs/TabLayout;

    iget v1, p1, Lcom/google/android/material/tabs/TabLayout;->V:I

    const/4 v2, 0x2

    if-ne v1, v4, :cond_7

    iput v2, p1, Lcom/google/android/material/tabs/TabLayout;->V:I

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lk9/a;->a0(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    const v3, 0x7f060594

    goto :goto_1

    :cond_1
    const v3, 0x7f06058f

    :goto_1
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    iput-object v1, p1, Lcom/google/android/material/tabs/TabLayout;->p:Landroid/content/res/ColorStateList;

    iget-object v1, p1, Lcom/google/android/material/tabs/TabLayout;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_7

    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I

    move-result v3

    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    move v6, v0

    :goto_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_3

    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout;->m()Lz6/g;

    move-result-object v7

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lz6/g;

    iget-object v8, v8, Lz6/g;->c:Ljava/lang/CharSequence;

    iput-object v8, v7, Lz6/g;->c:Ljava/lang/CharSequence;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lz6/g;

    iget-object v8, v8, Lz6/g;->b:Landroid/graphics/drawable/Drawable;

    iput-object v8, v7, Lz6/g;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lz6/g;

    iget-object v8, v8, Lz6/g;->f:Landroid/view/View;

    iput-object v8, v7, Lz6/g;->f:Landroid/view/View;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lz6/g;

    iget-object v8, v8, Lz6/g;->j:Ljava/lang/CharSequence;

    iput-object v8, v7, Lz6/g;->j:Ljava/lang/CharSequence;

    if-ne v6, v3, :cond_2

    invoke-virtual {v7}, Lz6/g;->a()V

    :cond_2
    iget-object v8, v7, Lz6/g;->h:Lz6/i;

    invoke-virtual {v8}, Lz6/i;->f()V

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout;->o()V

    move v6, v0

    :goto_3
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz6/g;

    if-ne v6, v3, :cond_4

    move v8, v4

    goto :goto_4

    :cond_4
    move v8, v0

    :goto_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v9

    invoke-virtual {p1, v7, v9, v8}, Lcom/google/android/material/tabs/TabLayout;->d(Lz6/g;IZ)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_5

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz6/g;

    iget-object v7, v7, Lz6/g;->h:Lz6/i;

    invoke-virtual {v7}, Lz6/i;->f()V

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_6
    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    :cond_7
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->v:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->l(I)Lz6/g;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lz6/g;->a()V

    :cond_8
    new-instance p1, Landroidx/picker/widget/c0;

    invoke-direct {p1, v4}, Landroidx/picker/widget/c0;-><init>(I)V

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->i:Landroid/content/res/Resources;

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    if-ne v1, v4, :cond_b

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v3, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x3f800000    # 1.0f

    rem-float v5, v3, v5

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-eqz v5, :cond_b

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    div-float v3, v1, v3

    float-to-int v3, v3

    iget-object v5, p0, Landroidx/picker3/widget/SeslColorPicker;->e:[I

    array-length v6, v5

    move v7, v0

    :goto_5
    if-ge v7, v6, :cond_a

    aget v8, v5, v7

    if-ne v8, v3, :cond_9

    move v3, v4

    goto :goto_6

    :cond_9
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_a
    move v3, v0

    :goto_6
    if-eqz v3, :cond_b

    const v3, 0x7f0707af

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const v5, 0x7f070787

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    mul-int/2addr v5, v2

    add-int/2addr v5, v3

    int-to-float v5, v5

    cmpg-float v5, v1, v5

    if-gez v5, :cond_b

    int-to-float v3, v3

    sub-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    float-to-int v1, v1

    const v3, 0x7f070789

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const v5, 0x7f070786

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    const v5, 0x7f0a04ad

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1, v3, v1, p1}, Landroid/view/View;->setPadding(IIII)V

    :cond_b
    const p1, 0x7f0a04ac

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->q:Landroid/widget/ImageView;

    const p1, 0x7f0a04b4

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->r:Landroid/widget/ImageView;

    const p1, 0x7f0a04c0

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    const p1, 0x7f0a04c1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->J:Landroid/widget/EditText;

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    const-string v1, "disableDirectWriting=true;"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->J:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iput-boolean v4, p0, Landroidx/picker3/widget/SeslColorPicker;->Q:Z

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->r:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/GradientDrawable;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->w:Landroid/graphics/drawable/GradientDrawable;

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    invoke-virtual {p1}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_c

    iget-object v3, p0, Landroidx/picker3/widget/SeslColorPicker;->w:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_c
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->q:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/GradientDrawable;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->x:Landroid/graphics/drawable/GradientDrawable;

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->v:Lcom/google/android/material/tabs/TabLayout;

    iget-object v3, p0, Landroidx/picker3/widget/SeslColorPicker;->a0:Landroidx/picker3/widget/h;

    invoke-virtual {p1, v3}, Lcom/google/android/material/tabs/TabLayout;->c(Lz6/d;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    new-instance v3, Landroidx/picker3/widget/d;

    invoke-direct {v3, p0, v4}, Landroidx/picker3/widget/d;-><init>(Landroidx/picker3/widget/SeslColorPicker;I)V

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    new-instance v3, Landroidx/picker3/widget/g;

    invoke-direct {v3, p0, v0}, Landroidx/picker3/widget/g;-><init>(Landroidx/picker3/widget/SeslColorPicker;I)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    new-instance v3, Landroidx/picker3/widget/c;

    invoke-direct {v3, p0, v4}, Landroidx/picker3/widget/c;-><init>(Landroidx/picker3/widget/SeslColorPicker;I)V

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    const p1, 0x7f0a04a7

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/picker3/widget/SeslColorSwatchView;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->C:Landroidx/picker3/widget/SeslColorSwatchView;

    const p1, 0x7f0a04a8

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->s:Landroid/widget/FrameLayout;

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->C:Landroidx/picker3/widget/SeslColorSwatchView;

    new-instance v3, Landroidx/picker3/widget/i;

    invoke-direct {v3, p0}, Landroidx/picker3/widget/i;-><init>(Landroidx/picker3/widget/SeslColorPicker;)V

    iput-object v3, p1, Landroidx/picker3/widget/SeslColorSwatchView;->h:Landroidx/picker3/widget/i;

    const p1, 0x7f0a04b7

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->u:Landroid/widget/LinearLayout;

    const p1, 0x7f0a04b8

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/picker3/widget/SeslGradientColorSeekBar;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->B:Landroidx/picker3/widget/SeslGradientColorSeekBar;

    const p1, 0x7f0a04b9

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iget-object v3, p0, Landroidx/picker3/widget/SeslColorPicker;->B:Landroidx/picker3/widget/SeslGradientColorSeekBar;

    iget-object v5, p0, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    invoke-virtual {v5}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object v5

    const/16 v6, 0x64

    invoke-virtual {v3, v6}, Landroid/widget/ProgressBar;->setMax(I)V

    if-eqz v5, :cond_d

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v3, v5}, Landroidx/picker3/widget/SeslGradientColorSeekBar;->a(I)V

    :cond_d
    iget-object v5, v3, Landroidx/picker3/widget/SeslGradientColorSeekBar;->e:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v3, v5}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f0802ed

    invoke-virtual {v5, v6}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/AbsSeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3, v0}, Landroid/widget/AbsSeekBar;->setThumbOffset(I)V

    iget-object v3, p0, Landroidx/picker3/widget/SeslColorPicker;->B:Landroidx/picker3/widget/SeslGradientColorSeekBar;

    new-instance v5, Landroidx/picker3/widget/j;

    invoke-direct {v5, p0, v0}, Landroidx/picker3/widget/j;-><init>(Landroidx/picker3/widget/SeslColorPicker;I)V

    invoke-virtual {v3, v5}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    iget-object v3, p0, Landroidx/picker3/widget/SeslColorPicker;->B:Landroidx/picker3/widget/SeslGradientColorSeekBar;

    new-instance v5, Landroidx/picker3/widget/a;

    invoke-direct {v5, p0, v0}, Landroidx/picker3/widget/a;-><init>(Landroidx/picker3/widget/SeslColorPicker;I)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Landroidx/picker3/widget/SeslColorPicker;->i:Landroid/content/res/Resources;

    const v6, 0x7f1302ea

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v7, 0x7f130302

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v6, 0x7f1302e3

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroidx/picker3/widget/SeslColorPicker;->a()V

    invoke-virtual {p0, v0}, Landroidx/picker3/widget/SeslColorPicker;->b(Z)V

    const p1, 0x7f0a04bd

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->E:Landroid/widget/LinearLayout;

    const/4 p1, 0x7

    new-array v3, p1, [Ljava/lang/String;

    iget-object v5, p0, Landroidx/picker3/widget/SeslColorPicker;->i:Landroid/content/res/Resources;

    const v6, 0x7f1302ce

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v0

    const v6, 0x7f1302d2

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v4

    const v6, 0x7f1302d1

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v2

    const v6, 0x7f1302cd

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, p2

    const v6, 0x7f1302cc

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x4

    aput-object v6, v3, v7

    const v6, 0x7f1302d0

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x5

    aput-object v6, v3, v7

    const v6, 0x7f1302cf

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x6

    aput-object v6, v3, v7

    iput-object v3, p0, Landroidx/picker3/widget/SeslColorPicker;->I:[Ljava/lang/String;

    iget-boolean v3, p0, Landroidx/picker3/widget/SeslColorPicker;->m:Z

    if-eqz v3, :cond_e

    const v3, 0x7f060454

    goto :goto_7

    :cond_e
    const v3, 0x7f060453

    :goto_7
    sget-object v6, Ln0/g;->a:Ljava/lang/Object;

    iget-object v6, p0, Landroidx/picker3/widget/SeslColorPicker;->h:Landroid/content/Context;

    invoke-static {v6, v3}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v5, v5, Landroid/content/res/Configuration;->orientation:I

    if-ne v5, v2, :cond_10

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v2, v2, 0xf

    if-lt v2, p2, :cond_f

    goto :goto_8

    :cond_f
    move v4, v0

    :goto_8
    if-nez v4, :cond_10

    sput p1, Landroidx/picker3/widget/SeslColorPicker;->c0:I

    goto :goto_9

    :cond_10
    sput v7, Landroidx/picker3/widget/SeslColorPicker;->c0:I

    :goto_9
    move p1, v0

    :goto_a
    sget p2, Landroidx/picker3/widget/SeslColorPicker;->c0:I

    if-ge p1, p2, :cond_11

    iget-object p2, p0, Landroidx/picker3/widget/SeslColorPicker;->E:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, p2, v2}, Landroidx/picker3/widget/SeslColorPicker;->e(Landroid/view/View;Ljava/lang/Integer;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setClickable(Z)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_a

    :cond_11
    invoke-virtual {p0}, Landroidx/picker3/widget/SeslColorPicker;->f()V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    invoke-virtual {p1}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/picker3/widget/SeslColorPicker;->c(I)V

    :cond_12
    const p1, 0x7f0a04a3

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->L:Landroid/widget/EditText;

    const p1, 0x7f0a04be

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->M:Landroid/widget/EditText;

    const p1, 0x7f0a049f

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->O:Landroid/widget/EditText;

    const p1, 0x7f0a04a1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->N:Landroid/widget/EditText;

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->M:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->O:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->N:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->M:Landroid/widget/EditText;

    iget-object p2, p0, Landroidx/picker3/widget/SeslColorPicker;->H:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->N:Landroid/widget/EditText;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->O:Landroid/widget/EditText;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->L:Landroid/widget/EditText;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->L:Landroid/widget/EditText;

    new-instance v1, Landroidx/picker3/widget/d;

    invoke-direct {v1, p0, v0}, Landroidx/picker3/widget/d;-><init>(Landroidx/picker3/widget/SeslColorPicker;I)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const-string p1, ""

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->p:Ljava/lang/String;

    move p1, v0

    :goto_b
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge p1, v1, :cond_13

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    new-instance v2, Landroidx/picker3/widget/e;

    invoke-direct {v2, p0, v1}, Landroidx/picker3/widget/e;-><init>(Landroidx/picker3/widget/SeslColorPicker;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    :cond_13
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_14

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    new-instance v1, Landroidx/picker3/widget/b;

    invoke-direct {v1, p0, p2}, Landroidx/picker3/widget/b;-><init>(Landroidx/picker3/widget/SeslColorPicker;Landroid/widget/EditText;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    goto :goto_c

    :cond_14
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->O:Landroid/widget/EditText;

    new-instance p2, Landroidx/picker3/widget/c;

    invoke-direct {p2, p0, v0}, Landroidx/picker3/widget/c;-><init>(Landroidx/picker3/widget/SeslColorPicker;I)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-void

    :array_0
    .array-data 4
        0x140
        0x168
        0x19b
    .end array-data
.end method


# virtual methods
.method public final a()V
    .locals 7

    const v0, 0x7f0a04a5

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/picker3/widget/SeslColorSpectrumView;

    iput-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->D:Landroidx/picker3/widget/SeslColorSpectrumView;

    const v0, 0x7f0a04a6

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->t:Landroid/widget/FrameLayout;

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->J:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p0, Landroidx/picker3/widget/SeslColorPicker;->B:Landroidx/picker3/widget/SeslGradientColorSeekBar;

    invoke-virtual {v5}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string v5, "%d"

    invoke-static {v2, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->D:Landroidx/picker3/widget/SeslColorSpectrumView;

    new-instance v1, Landroidx/picker3/widget/i;

    invoke-direct {v1, p0}, Landroidx/picker3/widget/i;-><init>(Landroidx/picker3/widget/SeslColorPicker;)V

    iput-object v1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->t:Landroidx/picker3/widget/i;

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->J:Landroid/widget/EditText;

    new-instance v1, Landroidx/picker3/widget/d;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Landroidx/picker3/widget/d;-><init>(Landroidx/picker3/widget/SeslColorPicker;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->J:Landroid/widget/EditText;

    new-instance v1, Landroidx/picker3/widget/g;

    invoke-direct {v1, p0, v3}, Landroidx/picker3/widget/g;-><init>(Landroidx/picker3/widget/SeslColorPicker;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method public final b(Z)V
    .locals 3

    const v0, 0x7f0a04af

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/picker3/widget/SeslOpacitySeekBar;

    iput-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->z:Landroidx/picker3/widget/SeslOpacitySeekBar;

    const v0, 0x7f0a04b0

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->A:Landroid/widget/FrameLayout;

    const v0, 0x7f0a04ae

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    iget-boolean p1, p0, Landroidx/picker3/widget/SeslColorPicker;->l:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->z:Landroidx/picker3/widget/SeslOpacitySeekBar;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->A:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->z:Landroidx/picker3/widget/SeslOpacitySeekBar;

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    invoke-virtual {v0}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object v0

    const/16 v2, 0xff

    invoke-virtual {p1, v2}, Landroid/widget/ProgressBar;->setMax(I)V

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/picker3/widget/SeslOpacitySeekBar;->b(I)V

    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f0802eb

    invoke-virtual {v0, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    iput-object v0, p1, Landroidx/picker3/widget/SeslOpacitySeekBar;->e:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0802ed

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/AbsSeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v1}, Landroid/widget/AbsSeekBar;->setThumbOffset(I)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->z:Landroidx/picker3/widget/SeslOpacitySeekBar;

    new-instance v0, Landroidx/picker3/widget/j;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Landroidx/picker3/widget/j;-><init>(Landroidx/picker3/widget/SeslColorPicker;I)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->z:Landroidx/picker3/widget/SeslOpacitySeekBar;

    new-instance v0, Landroidx/picker3/widget/a;

    invoke-direct {v0, p0, v1}, Landroidx/picker3/widget/a;-><init>(Landroidx/picker3/widget/SeslColorPicker;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->A:Landroid/widget/FrameLayout;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->i:Landroid/content/res/Resources;

    const v1, 0x7f1302fa

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f130302

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0x7f1302e3

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final c(I)V
    .locals 6

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    invoke-virtual {v0, p1}, Landroidx/picker/widget/c0;->c(I)V

    iget-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->C:Landroidx/picker3/widget/SeslColorSwatchView;

    const/16 v2, 0xff

    if-eqz v1, :cond_2

    invoke-virtual {v1, p1}, Landroidx/picker3/widget/SeslColorSwatchView;->b(I)Landroid/graphics/Point;

    move-result-object v3

    iget-boolean v4, v1, Landroidx/picker3/widget/SeslColorSwatchView;->s:Z

    iget-object v5, v1, Landroidx/picker3/widget/SeslColorSwatchView;->o:Landroid/graphics/Point;

    if-eqz v4, :cond_0

    iget v4, v3, Landroid/graphics/Point;->x:I

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-virtual {v5, v4, v3}, Landroid/graphics/Point;->set(II)V

    :cond_0
    iget-boolean v3, v1, Landroidx/picker3/widget/SeslColorSwatchView;->s:Z

    if-eqz v3, :cond_1

    invoke-static {p1, v2}, Lr0/a;->j(II)I

    move-result v3

    iput v3, v1, Landroidx/picker3/widget/SeslColorSwatchView;->A:I

    iget-object v3, v1, Landroidx/picker3/widget/SeslColorSwatchView;->k:Landroid/graphics/Rect;

    invoke-virtual {v1, v3}, Landroidx/picker3/widget/SeslColorSwatchView;->d(Landroid/graphics/Rect;)V

    iget-object v3, v1, Landroidx/picker3/widget/SeslColorSwatchView;->j:Landroid/graphics/Rect;

    invoke-virtual {v1, v3}, Landroidx/picker3/widget/SeslColorSwatchView;->c(Landroid/graphics/Rect;)V

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    iget v3, v5, Landroid/graphics/Point;->y:I

    mul-int/lit8 v3, v3, 0xb

    iget v4, v5, Landroid/graphics/Point;->x:I

    add-int/2addr v3, v4

    iput v3, v1, Landroidx/picker3/widget/SeslColorSwatchView;->p:I

    goto :goto_0

    :cond_1
    const/4 v3, -0x1

    iput v3, v1, Landroidx/picker3/widget/SeslColorSwatchView;->p:I

    :cond_2
    :goto_0
    iget-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->D:Landroidx/picker3/widget/SeslColorSpectrumView;

    if-eqz v1, :cond_3

    invoke-virtual {v1, p1}, Landroidx/picker3/widget/SeslColorSpectrumView;->a(I)V

    :cond_3
    iget-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->B:Landroidx/picker3/widget/SeslGradientColorSeekBar;

    if-eqz v1, :cond_4

    iget-object v3, v1, Landroidx/picker3/widget/SeslGradientColorSeekBar;->e:Landroid/graphics/drawable/GradientDrawable;

    if-eqz v3, :cond_4

    invoke-virtual {v1, p1}, Landroidx/picker3/widget/SeslGradientColorSeekBar;->a(I)V

    iget-object v4, v1, Landroidx/picker3/widget/SeslGradientColorSeekBar;->h:[I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    iget-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->z:Landroidx/picker3/widget/SeslOpacitySeekBar;

    if-eqz v1, :cond_5

    invoke-virtual {v1, p1}, Landroidx/picker3/widget/SeslOpacitySeekBar;->b(I)V

    iget-object v3, v1, Landroidx/picker3/widget/SeslOpacitySeekBar;->e:Landroid/graphics/drawable/GradientDrawable;

    iget-object v4, v1, Landroidx/picker3/widget/SeslOpacitySeekBar;->h:[I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    iget-object v3, v1, Landroidx/picker3/widget/SeslOpacitySeekBar;->e:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_5
    iget-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->w:Landroid/graphics/drawable/GradientDrawable;

    const/4 v3, 0x1

    if-eqz v1, :cond_6

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, p1, v3}, Landroidx/picker3/widget/SeslColorPicker;->d(II)V

    :cond_6
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->D:Landroidx/picker3/widget/SeslColorSpectrumView;

    if-eqz p1, :cond_7

    iget-object p1, v0, Landroidx/picker/widget/c0;->d:[F

    const/4 v1, 0x2

    aget p1, p1, v1

    iget v1, v0, Landroidx/picker/widget/c0;->c:I

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v4}, Landroidx/picker/widget/c0;->d(F)V

    invoke-virtual {v0, v2}, Landroidx/picker/widget/c0;->b(I)V

    iget-object v2, p0, Landroidx/picker3/widget/SeslColorPicker;->D:Landroidx/picker3/widget/SeslColorSpectrumView;

    invoke-virtual {v0}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v2, v4}, Landroidx/picker3/widget/SeslColorSpectrumView;->b(I)V

    invoke-virtual {v0, p1}, Landroidx/picker/widget/c0;->d(F)V

    invoke-virtual {v0, v1}, Landroidx/picker/widget/c0;->b(I)V

    :cond_7
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->z:Landroidx/picker3/widget/SeslOpacitySeekBar;

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getProgress()I

    move-result p1

    mul-int/lit8 p1, p1, 0x64

    int-to-float p1, p1

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const-string v4, "%d"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_8
    return-void
.end method

.method public final d(II)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Landroidx/picker3/widget/SeslColorPicker;->C:Landroidx/picker3/widget/SeslColorSwatchView;

    if-eqz v2, :cond_0

    invoke-virtual {v2, p1}, Landroidx/picker3/widget/SeslColorSwatchView;->a(I)Ljava/lang/StringBuilder;

    move-result-object v1

    :cond_0
    if-eqz v1, :cond_1

    const-string p1, ", "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_1
    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->i:Landroid/content/res/Resources;

    const/4 p1, 0x0

    if-eqz p2, :cond_3

    const/4 v1, 0x1

    if-eq p2, v1, :cond_2

    goto :goto_0

    :cond_2
    const p2, 0x7f1302f9

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    const p2, 0x7f1302d5

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    return-void
.end method

.method public final e(Landroid/view/View;Ljava/lang/Integer;)V
    .locals 6

    iget-boolean v0, p0, Landroidx/picker3/widget/SeslColorPicker;->m:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0802f3

    goto :goto_0

    :cond_0
    const v0, 0x7f0802f2

    :goto_0
    iget-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->h:Landroid/content/Context;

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

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->b0:Landroidx/picker3/widget/f;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final f()V
    .locals 13

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    invoke-virtual {v0}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v2, p0, Landroidx/picker3/widget/SeslColorPicker;->z:Landroidx/picker3/widget/SeslOpacitySeekBar;

    const-string v3, "%d"

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget v0, v0, Landroidx/picker/widget/c0;->c:I

    invoke-virtual {v2, v7, v0}, Landroidx/picker3/widget/SeslOpacitySeekBar;->a(II)V

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->z:Landroidx/picker3/widget/SeslOpacitySeekBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v0

    iget-object v2, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    new-array v9, v6, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v5

    invoke-static {v8, v3, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_0
    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->w:Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0, v6}, Landroidx/picker3/widget/SeslColorPicker;->d(II)V

    :cond_1
    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->o:Landroidx/picker3/widget/k;

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    check-cast v0, Ln0/f;

    invoke-virtual {v0, v2}, Ln0/f;->e(I)V

    :cond_2
    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->D:Landroidx/picker3/widget/SeslColorSpectrumView;

    if-eqz v0, :cond_3

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Landroidx/picker3/widget/SeslColorSpectrumView;->b(I)V

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->D:Landroidx/picker3/widget/SeslColorSpectrumView;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Landroidx/picker3/widget/SeslColorSpectrumView;->a(I)V

    :cond_3
    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->B:Landroidx/picker3/widget/SeslGradientColorSeekBar;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v0

    iget-object v2, p0, Landroidx/picker3/widget/SeslColorPicker;->B:Landroidx/picker3/widget/SeslGradientColorSeekBar;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v7, v2, Landroidx/picker3/widget/SeslGradientColorSeekBar;->e:Landroid/graphics/drawable/GradientDrawable;

    if-eqz v7, :cond_5

    const/16 v8, 0xff

    invoke-static {v1, v8}, Lr0/a;->j(II)I

    move-result v1

    new-array v8, v6, [Ljava/lang/Object;

    and-int/lit8 v9, v1, -0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v5

    const-string v9, "%08x"

    invoke-static {v9, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x2

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f1302c2

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    iget-object v10, v2, Landroidx/picker3/widget/SeslGradientColorSeekBar;->h:[I

    if-eqz v8, :cond_4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v11, "#"

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v12, 0x7f13030c

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    aput v8, v10, v6

    goto :goto_0

    :cond_4
    aput v1, v10, v6

    :goto_0
    invoke-virtual {v7, v10}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    invoke-virtual {v2, v7}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v7, 0x3

    new-array v7, v7, [F

    invoke-static {v1, v7}, Landroid/graphics/Color;->colorToHSV(I[F)V

    aget v1, v7, v9

    const/high16 v8, 0x3f800000    # 1.0f

    aput v8, v7, v9

    invoke-static {v7}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v7

    aput v7, v10, v6

    invoke-virtual {v2}, Landroid/widget/ProgressBar;->getMax()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v1, v7

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_5
    iput-boolean v6, p0, Landroidx/picker3/widget/SeslColorPicker;->T:Z

    iget-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->J:Landroid/widget/EditText;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v5

    invoke-static {v4, v3, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->J:Landroid/widget/EditText;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setSelection(I)V

    iput-boolean v5, p0, Landroidx/picker3/widget/SeslColorPicker;->T:Z

    :cond_6
    return-void
.end method

.method public final g(I)V
    .locals 4

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    and-int/lit8 p1, p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "%08x"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->L:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->L:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    const-string v0, "#"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->M:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->O:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->N:Landroid/widget/EditText;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public getRecentColorInfo()Landroidx/picker3/widget/n;
    .locals 0

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->F:Landroidx/picker3/widget/n;

    return-object p0
.end method

.method public final h()V
    .locals 10

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->G:Ljava/util/ArrayList;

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

    const v5, 0x7f1302fb

    iget-object v6, p0, Landroidx/picker3/widget/SeslColorPicker;->i:Landroid/content/res/Resources;

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v5, v5, Landroid/content/res/Configuration;->orientation:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_1

    const/4 v5, 0x7

    sput v5, Landroidx/picker3/widget/SeslColorPicker;->c0:I

    goto :goto_1

    :cond_1
    const/4 v5, 0x6

    sput v5, Landroidx/picker3/widget/SeslColorPicker;->c0:I

    :goto_1
    move v5, v1

    :goto_2
    sget v6, Landroidx/picker3/widget/SeslColorPicker;->c0:I

    if-ge v5, v6, :cond_3

    iget-object v6, p0, Landroidx/picker3/widget/SeslColorPicker;->E:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    if-ge v5, v2, :cond_2

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {p0, v6, v8}, Landroidx/picker3/widget/SeslColorPicker;->e(Landroid/view/View;Ljava/lang/Integer;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Landroidx/picker3/widget/SeslColorPicker;->C:Landroidx/picker3/widget/SeslColorSwatchView;

    invoke-virtual {v9, v7}, Landroidx/picker3/widget/SeslColorSwatchView;->a(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Landroidx/picker3/widget/SeslColorPicker;->I:[Ljava/lang/String;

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

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    iget-object v3, p0, Landroidx/picker3/widget/SeslColorPicker;->F:Landroidx/picker3/widget/n;

    iget-object v4, v3, Landroidx/picker3/widget/n;->b:Ljava/lang/Integer;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Landroidx/picker3/widget/SeslColorPicker;->x:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v0, v1}, Landroidx/picker3/widget/SeslColorPicker;->d(II)V

    iget-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->w:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v0}, Landroidx/picker3/widget/SeslColorPicker;->c(I)V

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->x:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/GradientDrawable;->getColor()Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/picker3/widget/SeslColorPicker;->g(I)V

    goto :goto_3

    :cond_4
    if-eqz v2, :cond_5

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Landroidx/picker3/widget/SeslColorPicker;->x:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v0, v1}, Landroidx/picker3/widget/SeslColorPicker;->d(II)V

    iget-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->w:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v0}, Landroidx/picker3/widget/SeslColorPicker;->c(I)V

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->x:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/GradientDrawable;->getColor()Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/picker3/widget/SeslColorPicker;->g(I)V

    :cond_5
    :goto_3
    iget-object v0, v3, Landroidx/picker3/widget/n;->c:Ljava/lang/Integer;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Landroidx/picker3/widget/SeslColorPicker;->w:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v0}, Landroidx/picker3/widget/SeslColorPicker;->c(I)V

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->w:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/GradientDrawable;->getColor()Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/picker3/widget/SeslColorPicker;->g(I)V

    :cond_6
    return-void
.end method

.method public setOnColorChangedListener(Landroidx/picker3/widget/k;)V
    .locals 0

    iput-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->o:Landroidx/picker3/widget/k;

    return-void
.end method

.method public setOpacityBarEnabled(Z)V
    .locals 1

    iput-boolean p1, p0, Landroidx/picker3/widget/SeslColorPicker;->l:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->z:Landroidx/picker3/widget/SeslOpacitySeekBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->A:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method
