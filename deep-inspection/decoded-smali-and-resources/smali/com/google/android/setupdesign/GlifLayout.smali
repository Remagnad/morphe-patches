.class public Lcom/google/android/setupdesign/GlifLayout;
.super Le7/e;
.source "SourceFile"


# instance fields
.field public q:Landroid/content/res/ColorStateList;

.field public r:Z

.field public s:Z

.field public t:Landroid/content/res/ColorStateList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    invoke-direct {p0, p1, p2}, Le7/e;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/setupdesign/GlifLayout;->r:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/setupdesign/GlifLayout;->s:Z

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lk7/b;->d:[I

    const v3, 0x7f040562

    invoke-virtual {v1, p2, v2, v3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    invoke-virtual {p0}, Le7/e;->i()Z

    move-result v3

    if-eqz v3, :cond_1

    if-eqz v2, :cond_1

    move v2, p1

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    iput-boolean v2, p0, Lcom/google/android/setupdesign/GlifLayout;->s:Z

    new-instance v2, Lm7/c;

    invoke-direct {v2, p0, p2}, Lm7/c;-><init>(Lcom/google/android/setupcompat/internal/TemplateLayout;Landroid/util/AttributeSet;)V

    const-class v3, Lm7/c;

    invoke-virtual {p0, v3, v2}, Lcom/google/android/setupcompat/internal/TemplateLayout;->f(Ljava/lang/Class;Li7/d;)V

    new-instance v2, Lm7/a;

    invoke-direct {v2, p0, p2}, Lm7/a;-><init>(Lcom/google/android/setupcompat/internal/TemplateLayout;Landroid/util/AttributeSet;)V

    const-class v3, Lm7/a;

    invoke-virtual {p0, v3, v2}, Lcom/google/android/setupcompat/internal/TemplateLayout;->f(Ljava/lang/Class;Li7/d;)V

    new-instance v2, Lm7/d;

    invoke-direct {v2, p0, p2}, Lm7/d;-><init>(Lcom/google/android/setupcompat/internal/TemplateLayout;Landroid/util/AttributeSet;)V

    const-class v3, Lm7/d;

    invoke-virtual {p0, v3, v2}, Lcom/google/android/setupcompat/internal/TemplateLayout;->f(Ljava/lang/Class;Li7/d;)V

    new-instance v2, Lm7/g;

    invoke-direct {v2, p0, p2}, Lm7/g;-><init>(Lcom/google/android/setupcompat/internal/TemplateLayout;Landroid/util/AttributeSet;)V

    const-class p2, Lm7/g;

    invoke-virtual {p0, p2, v2}, Lcom/google/android/setupcompat/internal/TemplateLayout;->f(Ljava/lang/Class;Li7/d;)V

    new-instance p2, Lm7/f;

    invoke-direct {p2, p0}, Lm7/f;-><init>(Lcom/google/android/setupdesign/GlifLayout;)V

    const-class v2, Lm7/f;

    invoke-virtual {p0, v2, p2}, Lcom/google/android/setupcompat/internal/TemplateLayout;->f(Ljava/lang/Class;Li7/d;)V

    new-instance p2, Lm7/i;

    invoke-direct {p2}, Lm7/i;-><init>()V

    const-class v2, Lm7/i;

    invoke-virtual {p0, v2, p2}, Lcom/google/android/setupcompat/internal/TemplateLayout;->f(Ljava/lang/Class;Li7/d;)V

    invoke-virtual {p0}, Lcom/google/android/setupdesign/GlifLayout;->getScrollView()Landroid/widget/ScrollView;

    move-result-object p2

    if-eqz p2, :cond_3

    instance-of v2, p2, Lcom/google/android/setupdesign/view/BottomScrollView;

    if-eqz v2, :cond_2

    check-cast p2, Lcom/google/android/setupdesign/view/BottomScrollView;

    goto :goto_1

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot set non-BottomScrollView. Found="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "ScrollViewDelegate"

    invoke-static {v2, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    const/4 p2, 0x2

    invoke-virtual {v1, p2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-virtual {p0, p2}, Lcom/google/android/setupdesign/GlifLayout;->setPrimaryColor(Landroid/content/res/ColorStateList;)V

    :cond_4
    iget-boolean p2, p0, Lcom/google/android/setupdesign/GlifLayout;->s:Z

    if-nez p2, :cond_6

    invoke-virtual {p0}, Le7/e;->i()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lh7/c;->p(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_2

    :cond_5
    move p2, v0

    goto :goto_3

    :cond_6
    :goto_2
    move p2, p1

    :goto_3
    if-eqz p2, :cond_8

    invoke-virtual {p0}, Le7/e;->j()Z

    move-result p2

    if-eqz p2, :cond_7

    goto :goto_4

    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object p2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lh7/a;->S:Lh7/a;

    invoke-virtual {p2, v2, v3}, Lh7/c;->c(Landroid/content/Context;Lh7/a;)I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_8
    :goto_4
    const p2, 0x7f0a058c

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_a

    invoke-virtual {p0}, Le7/e;->i()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-static {p2}, Lk9/a;->d(Landroid/view/View;)V

    :cond_9
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v3

    sget-object v4, Lh7/a;->s0:Lh7/a;

    invoke-virtual {v3, v4}, Lh7/c;->m(Lh7/a;)Z

    move-result v3

    invoke-virtual {p0}, Le7/e;->i()Z

    move-result v5

    if-eqz v5, :cond_a

    if-eqz v3, :cond_a

    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v3, v2, v4, v5}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p2}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    if-eq v2, v3, :cond_a

    invoke-virtual {p2}, Landroid/view/View;->getPaddingStart()I

    move-result v3

    invoke-virtual {p2}, Landroid/view/View;->getPaddingEnd()I

    move-result v4

    invoke-virtual {p2}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    invoke-virtual {p2, v3, v2, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    :cond_a
    invoke-virtual {p0}, Lcom/google/android/setupdesign/GlifLayout;->l()V

    invoke-virtual {v1, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/google/android/setupdesign/GlifLayout;->setBackgroundBaseColor(Landroid/content/res/ColorStateList;)V

    invoke-virtual {v1, p1, p1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/setupdesign/GlifLayout;->setBackgroundPatterned(Z)V

    const/4 p1, 0x3

    invoke-virtual {v1, p1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    if-eqz p1, :cond_b

    const p2, 0x7f0a0597

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewStub;

    invoke-virtual {p0, p1}, Landroid/view/ViewStub;->setLayoutResource(I)V

    invoke-virtual {p0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    :cond_b
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    :goto_5
    return-void
.end method


# virtual methods
.method public final a(I)Landroid/view/ViewGroup;
    .locals 0

    if-nez p1, :cond_0

    const p1, 0x7f0a058c

    :cond_0
    invoke-super {p0, p1}, Le7/e;->a(I)Landroid/view/ViewGroup;

    move-result-object p0

    return-object p0
.end method

.method public final e(Landroid/view/LayoutInflater;I)Landroid/view/View;
    .locals 1

    if-nez p2, :cond_0

    const p2, 0x7f0d01f4

    :cond_0
    const v0, 0x7f1402d3

    invoke-virtual {p0, p1, v0, p2}, Lcom/google/android/setupcompat/internal/TemplateLayout;->c(Landroid/view/LayoutInflater;II)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public getBackgroundBaseColor()Landroid/content/res/ColorStateList;
    .locals 0

    iget-object p0, p0, Lcom/google/android/setupdesign/GlifLayout;->t:Landroid/content/res/ColorStateList;

    return-object p0
.end method

.method public getDescriptionText()Ljava/lang/CharSequence;
    .locals 1

    const-class v0, Lm7/a;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/a;

    invoke-virtual {p0}, Lm7/a;->a()Landroid/widget/TextView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getDescriptionTextView()Landroid/widget/TextView;
    .locals 1

    const-class v0, Lm7/a;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/a;

    invoke-virtual {p0}, Lm7/a;->a()Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method public getHeaderColor()Landroid/content/res/ColorStateList;
    .locals 1

    const-class v0, Lm7/c;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/c;

    invoke-virtual {p0}, Lm7/c;->b()Landroid/widget/TextView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getHeaderText()Ljava/lang/CharSequence;
    .locals 1

    const-class v0, Lm7/c;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/c;

    invoke-virtual {p0}, Lm7/c;->b()Landroid/widget/TextView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getHeaderTextView()Landroid/widget/TextView;
    .locals 1

    const-class v0, Lm7/c;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/c;

    invoke-virtual {p0}, Lm7/c;->b()Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method public getIcon()Landroid/graphics/drawable/Drawable;
    .locals 1

    const-class v0, Lm7/d;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/d;

    invoke-virtual {p0}, Lm7/d;->a()Landroid/widget/ImageView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getPrimaryColor()Landroid/content/res/ColorStateList;
    .locals 0

    iget-object p0, p0, Lcom/google/android/setupdesign/GlifLayout;->q:Landroid/content/res/ColorStateList;

    return-object p0
.end method

.method public getScrollView()Landroid/widget/ScrollView;
    .locals 1

    const v0, 0x7f0a05a0

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/ScrollView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final k()V
    .locals 2

    const v0, 0x7f0a0578

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/google/android/setupdesign/GlifLayout;->t:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/google/android/setupdesign/GlifLayout;->q:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-boolean v1, p0, Lcom/google/android/setupdesign/GlifLayout;->r:Z

    if-eqz v1, :cond_2

    new-instance v1, Lk7/a;

    invoke-direct {v1, v0}, Lk7/a;-><init>(I)V

    goto :goto_1

    :cond_2
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    :goto_1
    const-class v0, Li7/e;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Li7/e;

    invoke-virtual {p0, v1}, Li7/e;->a(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    return-void
.end method

.method public final l()V
    .locals 9

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070a6c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p0}, Le7/e;->i()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    sget-object v3, Lh7/a;->V:Lh7/a;

    invoke-virtual {v1, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, v3, v2}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v0

    float-to-int v0, v0

    :cond_0
    const v1, 0x7f0a058a

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Le7/e;->i()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v5

    sget-object v6, Lh7/a;->U:Lh7/a;

    invoke-virtual {v5, v6}, Lh7/c;->m(Lh7/a;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v5, v7, v6, v2}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v5

    float-to-int v5, v5

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    new-array v6, v3, [I

    const v7, 0x7f040569

    aput v7, v6, v4

    invoke-virtual {v5, v6}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v5

    invoke-virtual {v5, v4, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    move v5, v6

    :goto_0
    div-int/lit8 v6, v0, 0x2

    sub-int/2addr v6, v5

    invoke-virtual {v1}, Landroid/view/View;->getPaddingStart()I

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v8

    invoke-virtual {v1, v5, v7, v6, v8}, Landroid/view/View;->setPadding(IIII)V

    :cond_2
    const v5, 0x7f0a0589

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_5

    invoke-virtual {p0}, Le7/e;->i()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v6

    sget-object v7, Lh7/a;->T:Lh7/a;

    invoke-virtual {v6, v7}, Lh7/c;->m(Lh7/a;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v3, p0, v7, v2}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result p0

    float-to-int p0, p0

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    new-array v2, v3, [I

    const v3, 0x7f04056a

    aput v3, v2, v4

    invoke-virtual {p0, v2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    invoke-virtual {p0, v4, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    move p0, v2

    :goto_1
    if-eqz v1, :cond_4

    div-int/lit8 v0, v0, 0x2

    sub-int v4, v0, p0

    :cond_4
    invoke-virtual {v5}, Landroid/view/View;->getPaddingTop()I

    move-result p0

    invoke-virtual {v5}, Landroid/view/View;->getPaddingEnd()I

    move-result v0

    invoke-virtual {v5}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    invoke-virtual {v5, v4, p0, v0, v1}, Landroid/view/View;->setPadding(IIII)V

    :cond_5
    return-void
.end method

.method public final onFinishInflate()V
    .locals 17

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p0}, Landroid/view/View;->onFinishInflate()V

    const-class v1, Lm7/d;

    invoke-virtual {v0, v1}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object v1

    check-cast v1, Lm7/d;

    invoke-virtual {v1}, Lm7/d;->b()V

    const-class v1, Lm7/c;

    invoke-virtual {v0, v1}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object v1

    check-cast v1, Lm7/c;

    iget-object v2, v1, Lm7/c;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    const v3, 0x7f0a0579

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-static {v2}, Lk9/a;->t0(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_2

    const v4, 0x7f0a058f

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lk9/a;->d(Landroid/view/View;)V

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v13, Landroidx/appcompat/widget/v4;

    sget-object v5, Lh7/a;->W:Lh7/a;

    const/4 v6, 0x0

    sget-object v7, Lh7/a;->X:Lh7/a;

    sget-object v8, Lh7/a;->Y:Lh7/a;

    const/4 v9, 0x0

    sget-object v10, Lh7/a;->Z:Lh7/a;

    sget-object v11, Lh7/a;->a0:Lh7/a;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lk9/a;->L(Landroid/content/Context;)I

    move-result v12

    move-object v4, v13

    invoke-direct/range {v4 .. v12}, Landroidx/appcompat/widget/v4;-><init>(Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;I)V

    invoke-static {v3, v13}, Lt5/f;->g(Landroid/widget/TextView;Landroidx/appcompat/widget/v4;)V

    :goto_0
    check-cast v2, Landroid/view/ViewGroup;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v5

    sget-object v6, Lh7/a;->e0:Lh7/a;

    invoke-virtual {v5, v4, v6}, Lh7/c;->c(Landroid/content/Context;Lh7/a;)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-static {v4}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v5

    sget-object v6, Lh7/a;->f0:Lh7/a;

    invoke-virtual {v5, v6}, Lh7/c;->m(Lh7/a;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v7, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v7, :cond_2

    move-object v7, v5

    check-cast v7, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-static {v4}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v8, v4, v6, v9}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v4

    float-to-int v4, v4

    iget v6, v7, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v8, v7, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v9, v7, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {v7, v6, v8, v9, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    :goto_1
    invoke-virtual {v1}, Lm7/c;->c()V

    iget-boolean v2, v1, Lm7/c;->b:Z

    if-eqz v2, :cond_3

    invoke-virtual {v1, v3}, Lm7/c;->a(Landroid/widget/TextView;)V

    :cond_3
    const-class v1, Lm7/a;

    invoke-virtual {v0, v1}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object v1

    check-cast v1, Lm7/a;

    iget-object v1, v1, Lm7/a;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    const v2, 0x7f0a0598

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    sget-object v12, Lh7/a;->p0:Lh7/a;

    sget-object v13, Lh7/a;->o0:Lh7/a;

    sget-object v14, Lh7/a;->l0:Lh7/a;

    sget-object v15, Lh7/a;->n0:Lh7/a;

    sget-object v16, Lh7/a;->m0:Lh7/a;

    if-eqz v2, :cond_4

    invoke-static {v1}, Lk9/a;->t0(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Landroidx/appcompat/widget/v4;

    sget-object v9, Lh7/a;->q0:Lh7/a;

    sget-object v10, Lh7/a;->r0:Lh7/a;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lk9/a;->L(Landroid/content/Context;)I

    move-result v11

    move-object v3, v1

    move-object/from16 v4, v16

    move-object v5, v15

    move-object v6, v14

    move-object v7, v13

    move-object v8, v12

    invoke-direct/range {v3 .. v11}, Landroidx/appcompat/widget/v4;-><init>(Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;I)V

    invoke-static {v2, v1}, Lt5/f;->g(Landroid/widget/TextView;Landroidx/appcompat/widget/v4;)V

    :cond_4
    const-class v1, Lm7/g;

    invoke-virtual {v0, v1}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object v1

    check-cast v1, Lm7/g;

    invoke-virtual {v1}, Lm7/g;->a()Landroid/widget/ProgressBar;

    move-result-object v2

    iget-boolean v3, v1, Lm7/g;->b:Z

    if-eqz v3, :cond_d

    if-nez v2, :cond_5

    goto/16 :goto_3

    :cond_5
    iget-object v1, v1, Lm7/g;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    instance-of v3, v1, Lcom/google/android/setupdesign/GlifLayout;

    const/4 v4, 0x0

    if-nez v3, :cond_6

    goto :goto_2

    :cond_6
    check-cast v1, Lcom/google/android/setupdesign/GlifLayout;

    iget-boolean v3, v1, Lcom/google/android/setupdesign/GlifLayout;->s:Z

    if-nez v3, :cond_7

    invoke-virtual {v1}, Le7/e;->i()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lh7/c;->p(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_8

    :cond_7
    const/4 v4, 0x1

    :cond_8
    :goto_2
    const v1, 0x7f070aa4

    const v3, 0x7f070aa6

    if-eqz v4, :cond_c

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v5, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_d

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v5, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-static {v4}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v6

    sget-object v7, Lh7/a;->z0:Lh7/a;

    invoke-virtual {v6, v7}, Lh7/c;->m(Lh7/a;)Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-static {v4}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v5

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    invoke-virtual {v5, v4, v7, v3}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v3

    float-to-int v5, v3

    :cond_9
    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-static {v4}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v6

    sget-object v7, Lh7/a;->A0:Lh7/a;

    invoke-virtual {v6, v7}, Lh7/c;->m(Lh7/a;)Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-static {v4}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v3

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-virtual {v3, v4, v7, v1}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v1

    float-to-int v3, v1

    :cond_a
    iget v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ne v5, v1, :cond_b

    iget v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eq v3, v1, :cond_d

    :cond_b
    iget v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v4, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {v2, v1, v5, v4, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_3

    :cond_c
    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v5, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_d

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v4, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v5, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {v2, v4, v3, v5, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :cond_d
    :goto_3
    const v1, 0x7f0a058e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_f

    iget-boolean v2, v0, Lcom/google/android/setupdesign/GlifLayout;->s:Z

    if-eqz v2, :cond_e

    new-instance v0, Landroidx/appcompat/widget/v4;

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lk9/a;->L(Landroid/content/Context;)I

    move-result v11

    move-object v3, v0

    move-object/from16 v4, v16

    move-object v5, v15

    move-object v6, v14

    move-object v7, v13

    move-object v8, v12

    invoke-direct/range {v3 .. v11}, Landroidx/appcompat/widget/v4;-><init>(Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;I)V

    invoke-static {v1, v0}, Lt5/f;->g(Landroid/widget/TextView;Landroidx/appcompat/widget/v4;)V

    goto :goto_4

    :cond_e
    invoke-virtual/range {p0 .. p0}, Le7/e;->i()Z

    move-result v0

    if-eqz v0, :cond_f

    new-instance v0, Landroidx/appcompat/widget/v4;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lk9/a;->L(Landroid/content/Context;)I

    move-result v10

    move-object v2, v0

    invoke-direct/range {v2 .. v10}, Landroidx/appcompat/widget/v4;-><init>(Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;I)V

    invoke-static {v1, v0}, Lt5/f;->h(Landroid/widget/TextView;Landroidx/appcompat/widget/v4;)V

    iget v0, v0, Landroidx/appcompat/widget/v4;->b:I

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    :cond_f
    :goto_4
    return-void
.end method

.method public setBackgroundBaseColor(Landroid/content/res/ColorStateList;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/setupdesign/GlifLayout;->t:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Lcom/google/android/setupdesign/GlifLayout;->k()V

    return-void
.end method

.method public setBackgroundPatterned(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/google/android/setupdesign/GlifLayout;->r:Z

    invoke-virtual {p0}, Lcom/google/android/setupdesign/GlifLayout;->k()V

    return-void
.end method

.method public setDescriptionText(I)V
    .locals 1

    .line 1
    const-class v0, Lm7/a;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/a;

    .line 2
    invoke-virtual {p0}, Lm7/a;->a()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 4
    invoke-virtual {p0}, Lm7/a;->a()Landroid/widget/TextView;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p1, 0x0

    .line 5
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const-string p0, "DescriptionMixin"

    const-string p1, "Fail to set text due to either invalid resource id or text view not found."

    .line 6
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public setDescriptionText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 7
    const-class v0, Lm7/a;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/a;

    .line 8
    invoke-virtual {p0}, Lm7/a;->a()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 9
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    invoke-virtual {p0}, Lm7/a;->a()Landroid/widget/TextView;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    .line 11
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public setHeaderColor(Landroid/content/res/ColorStateList;)V
    .locals 1

    const-class v0, Lm7/c;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/c;

    invoke-virtual {p0}, Lm7/c;->b()Landroid/widget/TextView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method public setHeaderText(I)V
    .locals 2

    .line 1
    const-class v0, Lm7/c;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/c;

    .line 2
    invoke-virtual {p0}, Lm7/c;->b()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 3
    iget-boolean v1, p0, Lm7/c;->b:Z

    if-eqz v1, :cond_0

    .line 4
    invoke-virtual {p0, v0}, Lm7/c;->a(Landroid/widget/TextView;)V

    .line 5
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_1
    return-void
.end method

.method public setHeaderText(Ljava/lang/CharSequence;)V
    .locals 2

    .line 6
    const-class v0, Lm7/c;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/c;

    .line 7
    invoke-virtual {p0}, Lm7/c;->b()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 8
    iget-boolean v1, p0, Lm7/c;->b:Z

    if-eqz v1, :cond_0

    .line 9
    invoke-virtual {p0, v0}, Lm7/c;->a(Landroid/widget/TextView;)V

    .line 10
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 3

    const-class v0, Lm7/d;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/d;

    invoke-virtual {p0}, Lm7/d;->a()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_3

    if-eqz p1, :cond_0

    iget-object v1, p0, Lm7/d;->d:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->applyTheme(Landroid/content/res/Resources$Theme;)V

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result p1

    iget-object v0, p0, Lm7/d;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    const v1, 0x7f0a0591

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    if-eqz v2, :cond_2

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    invoke-virtual {p0}, Lm7/d;->b()V

    :cond_3
    return-void
.end method

.method public setLandscapeHeaderAreaVisible(Z)V
    .locals 1

    const v0, 0x7f0a058a

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    invoke-virtual {p0}, Lcom/google/android/setupdesign/GlifLayout;->l()V

    return-void
.end method

.method public setPrimaryColor(Landroid/content/res/ColorStateList;)V
    .locals 1

    iput-object p1, p0, Lcom/google/android/setupdesign/GlifLayout;->q:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Lcom/google/android/setupdesign/GlifLayout;->k()V

    const-class v0, Lm7/g;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/g;

    iput-object p1, p0, Lm7/g;->c:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Lm7/g;->a()Landroid/widget/ProgressBar;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0, p1}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method public setProgressBarShown(Z)V
    .locals 1

    const-class v0, Lm7/g;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Lm7/g;

    invoke-virtual {p0, p1}, Lm7/g;->b(Z)V

    return-void
.end method
