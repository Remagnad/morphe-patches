.class public final Lm7/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li7/d;


# instance fields
.field public final a:Lcom/google/android/setupcompat/internal/TemplateLayout;

.field public b:Z

.field public c:F

.field public d:F

.field public e:F

.field public f:I


# direct methods
.method public constructor <init>(Lcom/google/android/setupcompat/internal/TemplateLayout;Landroid/util/AttributeSet;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lm7/c;->b:Z

    iput-object p1, p0, Lm7/c;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v1, Lk7/b;->a:[I

    const v2, 0x7f040562

    invoke-virtual {p1, p2, v1, v2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0}, Lm7/c;->c()V

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lm7/c;->b()Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-boolean v1, p0, Lm7/c;->b:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1}, Lm7/c;->a(Landroid/widget/TextView;)V

    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lm7/c;->b()Landroid/widget/TextView;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public final a(Landroid/widget/TextView;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iget v1, p0, Lm7/c;->c:F

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v0, p0, Lm7/c;->e:F

    iget v1, p0, Lm7/c;->c:F

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLineHeight(I)V

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lm7/b;

    invoke-direct {v1, p0, p1}, Lm7/b;-><init>(Lm7/c;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void
.end method

.method public final b()Landroid/widget/TextView;
    .locals 1

    iget-object p0, p0, Lm7/c;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    const v0, 0x7f0a0579

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    return-object p0
.end method

.method public final c()V
    .locals 5

    iget-object v0, p0, Lm7/c;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0}, Lk9/a;->t0(Landroid/view/View;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    iput-boolean v2, p0, Lm7/c;->b:Z

    return-void

    :cond_0
    invoke-static {v1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    sget-object v3, Lh7/a;->g0:Lh7/a;

    invoke-virtual {v0, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {v1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    iget-boolean v4, p0, Lm7/c;->b:Z

    invoke-virtual {v0, v1, v3, v4}, Lh7/c;->b(Landroid/content/Context;Lh7/a;Z)Z

    move-result v0

    iput-boolean v0, p0, Lm7/c;->b:Z

    :cond_1
    iget-boolean v0, p0, Lm7/c;->b:Z

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-static {v1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    sget-object v3, Lh7/a;->h0:Lh7/a;

    invoke-virtual {v0, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v0

    const/4 v4, 0x0

    if-eqz v0, :cond_3

    invoke-static {v1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    invoke-virtual {v0, v1, v3, v4}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v0

    iput v0, p0, Lm7/c;->c:F

    :cond_3
    invoke-static {v1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    sget-object v3, Lh7/a;->i0:Lh7/a;

    invoke-virtual {v0, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {v1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    invoke-virtual {v0, v1, v3, v4}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v0

    iput v0, p0, Lm7/c;->d:F

    :cond_4
    invoke-static {v1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    sget-object v3, Lh7/a;->k0:Lh7/a;

    invoke-virtual {v0, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {v1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    invoke-virtual {v0, v1, v3, v4}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v0

    iput v0, p0, Lm7/c;->e:F

    :cond_5
    invoke-static {v1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    sget-object v3, Lh7/a;->j0:Lh7/a;

    invoke-virtual {v0, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {v1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    invoke-virtual {v0, v1, v3}, Lh7/c;->h(Landroid/content/Context;Lh7/a;)I

    move-result v0

    iput v0, p0, Lm7/c;->f:I

    :cond_6
    iget v0, p0, Lm7/c;->f:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_7

    iget v0, p0, Lm7/c;->d:F

    cmpg-float v1, v0, v4

    if-lez v1, :cond_7

    iget v1, p0, Lm7/c;->c:F

    cmpg-float v0, v1, v0

    if-gez v0, :cond_8

    :cond_7
    const-string v0, "HeaderMixin"

    const-string v1, "Invalid configs, disable auto text size."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iput-boolean v2, p0, Lm7/c;->b:Z

    :cond_8
    return-void
.end method
