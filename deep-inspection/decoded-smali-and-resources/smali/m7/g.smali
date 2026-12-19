.class public final Lm7/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li7/d;


# instance fields
.field public final a:Lcom/google/android/setupcompat/internal/TemplateLayout;

.field public final b:Z

.field public c:Landroid/content/res/ColorStateList;


# direct methods
.method public constructor <init>(Lcom/google/android/setupcompat/internal/TemplateLayout;Landroid/util/AttributeSet;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm7/g;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v1, Lk7/b;->j:[I

    const v2, 0x7f040562

    invoke-virtual {p1, p2, v1, v2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1, v0, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0, v0}, Lm7/g;->b(Z)V

    move v0, p2

    :cond_1
    iput-boolean v0, p0, Lm7/g;->b:Z

    return-void
.end method


# virtual methods
.method public final a()Landroid/widget/ProgressBar;
    .locals 1

    iget-boolean v0, p0, Lm7/g;->b:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0a057f

    goto :goto_0

    :cond_0
    const v0, 0x7f0a0594

    :goto_0
    iget-object p0, p0, Lm7/g;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ProgressBar;

    return-object p0
.end method

.method public final b(Z)V
    .locals 1

    iget-boolean v0, p0, Lm7/g;->b:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lm7/g;->a()Landroid/widget/ProgressBar;

    move-result-object p1

    if-nez p1, :cond_1

    if-nez v0, :cond_1

    iget-object p1, p0, Lm7/g;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    const v0, 0x7f0a0596

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewStub;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    :cond_0
    iget-object p1, p0, Lm7/g;->c:Landroid/content/res/ColorStateList;

    iput-object p1, p0, Lm7/g;->c:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Lm7/g;->a()Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :cond_1
    invoke-virtual {p0}, Lm7/g;->a()Landroid/widget/ProgressBar;

    move-result-object p0

    if-eqz p0, :cond_4

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lm7/g;->a()Landroid/widget/ProgressBar;

    move-result-object p0

    if-eqz p0, :cond_4

    if-eqz v0, :cond_3

    const/4 p1, 0x4

    goto :goto_0

    :cond_3
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    :goto_1
    return-void
.end method
