.class public final Ls6/a;
.super Landroidx/appcompat/widget/AppCompatRadioButton;
.source "SourceFile"


# static fields
.field public static final m:[[I


# instance fields
.field public k:Landroid/content/res/ColorStateList;

.field public l:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x4

    new-array v0, v0, [[I

    const/4 v1, 0x2

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    aput-object v2, v0, v1

    new-array v1, v1, [I

    fill-array-data v1, :array_3

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sput-object v0, Ls6/a;->m:[[I

    return-void

    :array_0
    .array-data 4
        0x101009e
        0x10100a0
    .end array-data

    :array_1
    .array-data 4
        0x101009e
        -0x10100a0
    .end array-data

    :array_2
    .array-data 4
        -0x101009e
        0x10100a0
    .end array-data

    :array_3
    .array-data 4
        -0x101009e
        -0x10100a0
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    const v0, 0x7f1405c3

    const v1, 0x7f04043d

    invoke-static {p1, p2, v1, v0}, Lk9/a;->x0(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/appcompat/widget/AppCompatRadioButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v3, Ld6/a;->v:[I

    const v5, 0x7f1405c3

    new-array v6, v0, [I

    const v4, 0x7f04043d

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v1 .. v6}, Ltm/a;->c0(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p1, p2, v0}, Lk9/a;->E(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-static {p0, p1}, Lc1/b;->c(Landroid/widget/CompoundButton;Landroid/content/res/ColorStateList;)V

    :cond_0
    const/4 p1, 0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Ls6/a;->l:Z

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private getMaterialThemeColorsTintList()Landroid/content/res/ColorStateList;
    .locals 6

    iget-object v0, p0, Ls6/a;->k:Landroid/content/res/ColorStateList;

    if-nez v0, :cond_0

    const v0, 0x7f040118

    invoke-static {v0, p0}, Lk9/a;->C(ILandroid/view/View;)I

    move-result v0

    const v1, 0x7f040127

    invoke-static {v1, p0}, Lk9/a;->C(ILandroid/view/View;)I

    move-result v1

    const v2, 0x7f040136

    invoke-static {v2, p0}, Lk9/a;->C(ILandroid/view/View;)I

    move-result v2

    const/4 v3, 0x4

    new-array v3, v3, [I

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v2, v0}, Lk9/a;->c0(FII)I

    move-result v0

    const/4 v4, 0x0

    aput v0, v3, v4

    const v0, 0x3f0a3d71    # 0.54f

    invoke-static {v0, v2, v1}, Lk9/a;->c0(FII)I

    move-result v0

    const/4 v4, 0x1

    aput v0, v3, v4

    const/4 v0, 0x2

    const v4, 0x3ec28f5c    # 0.38f

    invoke-static {v4, v2, v1}, Lk9/a;->c0(FII)I

    move-result v5

    aput v5, v3, v0

    const/4 v0, 0x3

    invoke-static {v4, v2, v1}, Lk9/a;->c0(FII)I

    move-result v1

    aput v1, v3, v0

    new-instance v0, Landroid/content/res/ColorStateList;

    sget-object v1, Ls6/a;->m:[[I

    invoke-direct {v0, v1, v3}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    iput-object v0, p0, Ls6/a;->k:Landroid/content/res/ColorStateList;

    :cond_0
    iget-object p0, p0, Ls6/a;->k:Landroid/content/res/ColorStateList;

    return-object p0
.end method


# virtual methods
.method public final onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-boolean v0, p0, Ls6/a;->l:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Lc1/b;->a(Landroid/widget/CompoundButton;)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ls6/a;->setUseMaterialThemeColors(Z)V

    :cond_0
    return-void
.end method

.method public setUseMaterialThemeColors(Z)V
    .locals 0

    iput-boolean p1, p0, Ls6/a;->l:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Ls6/a;->getMaterialThemeColorsTintList()Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-static {p0, p1}, Lc1/b;->c(Landroid/widget/CompoundButton;Landroid/content/res/ColorStateList;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lc1/b;->c(Landroid/widget/CompoundButton;Landroid/content/res/ColorStateList;)V

    :goto_0
    return-void
.end method
