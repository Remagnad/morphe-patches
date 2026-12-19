.class public final Lx6/o;
.super Lx6/m;
.source "SourceFile"


# static fields
.field public static final v:[I

.field public static w:Z


# instance fields
.field public final t:Landroid/view/accessibility/AccessibilityManager;

.field public u:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lx6/o;->v:[I

    const/4 v0, 0x0

    sput-boolean v0, Lx6/o;->w:Z

    return-void

    :array_0
    .array-data 4
        0x7f0404c7
        0x7f0404c9
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/google/android/material/snackbar/SnackbarContentLayout;Lcom/google/android/material/snackbar/SnackbarContentLayout;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lx6/m;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/google/android/material/snackbar/SnackbarContentLayout;Lcom/google/android/material/snackbar/SnackbarContentLayout;)V

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "accessibility"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityManager;

    iput-object p1, p0, Lx6/o;->t:Landroid/view/accessibility/AccessibilityManager;

    return-void
.end method

.method public static g(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Lx6/o;
    .locals 7

    const/4 v0, 0x0

    sput-boolean v0, Lx6/o;->w:Z

    const/4 v1, 0x0

    move-object v2, v1

    :cond_0
    instance-of v3, p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    sput-boolean v4, Lx6/o;->w:Z

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_1
    instance-of v3, p1, Landroid/widget/FrameLayout;

    if-eqz v3, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    const v3, 0x1020002

    if-ne v2, v3, :cond_2

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_2
    move-object v2, p1

    check-cast v2, Landroid/view/ViewGroup;

    :cond_3
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of v3, p1, Landroid/view/View;

    if-eqz v3, :cond_4

    check-cast p1, Landroid/view/View;

    goto :goto_0

    :cond_4
    move-object p1, v1

    :cond_5
    :goto_0
    if-nez p1, :cond_0

    move-object p1, v2

    :goto_1
    if-eqz p1, :cond_b

    if-nez p0, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    :cond_6
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget-object v2, Lx6/o;->v:[I

    invoke-virtual {p0, v2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v2

    const/4 v3, -0x1

    invoke-virtual {v2, v0, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    invoke-virtual {v2, v4, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    if-eq v5, v3, :cond_7

    if-eq v6, v3, :cond_7

    goto :goto_2

    :cond_7
    move v4, v0

    :goto_2
    if-eqz v4, :cond_8

    const v2, 0x7f0d00d5

    goto :goto_3

    :cond_8
    const v2, 0x7f0d0048

    :goto_3
    invoke-virtual {v1, v2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    if-eqz v1, :cond_9

    sget-boolean v2, Lx6/o;->w:Z

    invoke-virtual {v1, v2}, Lcom/google/android/material/snackbar/SnackbarContentLayout;->setIsCoordinatorLayoutParent(Z)V

    :cond_9
    new-instance v2, Lx6/o;

    invoke-direct {v2, p0, p1, v1, v1}, Lx6/o;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/google/android/material/snackbar/SnackbarContentLayout;Lcom/google/android/material/snackbar/SnackbarContentLayout;)V

    iget-object p1, v2, Lx6/m;->c:Lx6/l;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    invoke-virtual {v1}, Lcom/google/android/material/snackbar/SnackbarContentLayout;->getMessageView()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f070171

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    invoke-virtual {p1}, Lcom/google/android/material/snackbar/SnackbarContentLayout;->getMessageView()Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->fontScale:F

    const v1, 0x3f99999a    # 1.2f

    cmpl-float v4, p0, v1

    if-lez v4, :cond_a

    int-to-float p2, p2

    div-float/2addr p2, p0

    mul-float/2addr p2, v1

    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_a
    iput v3, v2, Lx6/m;->e:I

    return-object v2

    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "No suitable parent found from the given view. Please provide a valid view."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final h()V
    .locals 7

    invoke-static {}, Lx6/r;->b()Lx6/r;

    move-result-object v0

    iget v1, p0, Lx6/m;->e:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, -0x2

    if-ne v1, v5, :cond_0

    goto :goto_1

    :cond_0
    iget-boolean v5, p0, Lx6/o;->u:Z

    if-eqz v5, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    move v5, v3

    :goto_0
    or-int/2addr v5, v2

    or-int/lit8 v5, v5, 0x2

    iget-object v6, p0, Lx6/o;->t:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v6, v1, v5}, Landroid/view/accessibility/AccessibilityManager;->getRecommendedTimeoutMillis(II)I

    move-result v5

    :goto_1
    iget-object p0, p0, Lx6/m;->p:Lx6/h;

    iget-object v1, v0, Lx6/r;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    invoke-virtual {v0, p0}, Lx6/r;->c(Lx6/h;)Z

    move-result v6

    if-eqz v6, :cond_2

    iget-object p0, v0, Lx6/r;->c:Lx6/q;

    iput v5, p0, Lx6/q;->b:I

    iget-object v2, v0, Lx6/r;->b:Landroid/os/Handler;

    invoke-virtual {v2, p0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object p0, v0, Lx6/r;->c:Lx6/q;

    invoke-virtual {v0, p0}, Lx6/r;->d(Lx6/q;)V

    monitor-exit v1

    goto :goto_5

    :cond_2
    iget-object v6, v0, Lx6/r;->d:Lx6/q;

    if-eqz v6, :cond_4

    if-eqz p0, :cond_3

    iget-object v6, v6, Lx6/q;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, p0, :cond_3

    move v6, v2

    goto :goto_2

    :cond_3
    move v6, v3

    :goto_2
    if-eqz v6, :cond_4

    goto :goto_3

    :cond_4
    move v2, v3

    :goto_3
    if-eqz v2, :cond_5

    iget-object p0, v0, Lx6/r;->d:Lx6/q;

    iput v5, p0, Lx6/q;->b:I

    goto :goto_4

    :cond_5
    new-instance v2, Lx6/q;

    invoke-direct {v2, v5, p0}, Lx6/q;-><init>(ILx6/h;)V

    iput-object v2, v0, Lx6/r;->d:Lx6/q;

    :goto_4
    iget-object p0, v0, Lx6/r;->c:Lx6/q;

    if-eqz p0, :cond_6

    invoke-virtual {v0, p0, v4}, Lx6/r;->a(Lx6/q;I)Z

    move-result p0

    if-eqz p0, :cond_6

    monitor-exit v1

    goto :goto_5

    :cond_6
    const/4 p0, 0x0

    iput-object p0, v0, Lx6/r;->c:Lx6/q;

    invoke-virtual {v0}, Lx6/r;->e()V

    monitor-exit v1

    :goto_5
    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
