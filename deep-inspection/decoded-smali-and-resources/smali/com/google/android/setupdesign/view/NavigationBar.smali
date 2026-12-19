.class public Lcom/google/android/setupdesign/view/NavigationBar;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public e:Landroid/widget/Button;

.field public h:Landroid/widget/Button;

.field public i:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    const/4 v0, 0x3

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    invoke-virtual {p1, v1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-nez v3, :cond_2

    new-array v3, v0, [F

    new-array v0, v0, [F

    const/4 v4, 0x1

    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v5

    invoke-static {v5, v3}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v5, 0x2

    invoke-virtual {v1, v5, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v6

    invoke-static {v6, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    aget v3, v3, v5

    aget v0, v0, v5

    cmpl-float v0, v3, v0

    if-lez v0, :cond_0

    move v2, v4

    :cond_0
    if-eqz v2, :cond_1

    const v0, 0x7f1402c8

    goto :goto_0

    :cond_1
    const v0, 0x7f1402c9

    :goto_0
    move v3, v0

    :cond_2
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-direct {v0, p1, v3}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {p0, v0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0d0207

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a059c

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/google/android/setupdesign/view/NavigationBar;->e:Landroid/widget/Button;

    const p1, 0x7f0a059a

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/google/android/setupdesign/view/NavigationBar;->h:Landroid/widget/Button;

    const p1, 0x7f0a059b

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/google/android/setupdesign/view/NavigationBar;->i:Landroid/widget/Button;

    :goto_1
    return-void

    :array_0
    .array-data 4
        0x7f04056e
        0x1010030
        0x1010031
    .end array-data
.end method


# virtual methods
.method public getBackButton()Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/google/android/setupdesign/view/NavigationBar;->h:Landroid/widget/Button;

    return-object p0
.end method

.method public getMoreButton()Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/google/android/setupdesign/view/NavigationBar;->i:Landroid/widget/Button;

    return-object p0
.end method

.method public getNextButton()Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/google/android/setupdesign/view/NavigationBar;->e:Landroid/widget/Button;

    return-object p0
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public setNavigationBarListener(Lo7/d;)V
    .locals 0

    return-void
.end method
