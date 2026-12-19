.class public final Lw6/k;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final m:Lw6/i;


# instance fields
.field public final a:Lg/b;

.field public final b:Lg/b;

.field public final c:Lg/b;

.field public final d:Lg/b;

.field public final e:Lw6/c;

.field public final f:Lw6/c;

.field public final g:Lw6/c;

.field public final h:Lw6/c;

.field public final i:Lw6/e;

.field public final j:Lw6/e;

.field public final k:Lw6/e;

.field public final l:Lw6/e;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lw6/i;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-direct {v0, v1}, Lw6/i;-><init>(F)V

    sput-object v0, Lw6/k;->m:Lw6/i;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 28
    iput-object v0, p0, Lw6/k;->a:Lg/b;

    .line 29
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 30
    iput-object v0, p0, Lw6/k;->b:Lg/b;

    .line 31
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 32
    iput-object v0, p0, Lw6/k;->c:Lg/b;

    .line 33
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 34
    iput-object v0, p0, Lw6/k;->d:Lg/b;

    .line 35
    new-instance v0, Lw6/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw6/k;->e:Lw6/c;

    .line 36
    new-instance v0, Lw6/a;

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw6/k;->f:Lw6/c;

    .line 37
    new-instance v0, Lw6/a;

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw6/k;->g:Lw6/c;

    .line 38
    new-instance v0, Lw6/a;

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw6/k;->h:Lw6/c;

    .line 39
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw6/k;->i:Lw6/e;

    .line 40
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw6/k;->j:Lw6/e;

    .line 41
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw6/k;->k:Lw6/e;

    .line 42
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw6/k;->l:Lw6/e;

    return-void
.end method

.method public constructor <init>(Lw8/d;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iget-object v0, p1, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lg/b;

    .line 3
    iput-object v0, p0, Lw6/k;->a:Lg/b;

    .line 4
    iget-object v0, p1, Lw8/d;->b:Ljava/lang/Object;

    check-cast v0, Lg/b;

    .line 5
    iput-object v0, p0, Lw6/k;->b:Lg/b;

    .line 6
    iget-object v0, p1, Lw8/d;->c:Ljava/lang/Object;

    check-cast v0, Lg/b;

    .line 7
    iput-object v0, p0, Lw6/k;->c:Lg/b;

    .line 8
    iget-object v0, p1, Lw8/d;->d:Ljava/lang/Object;

    check-cast v0, Lg/b;

    .line 9
    iput-object v0, p0, Lw6/k;->d:Lg/b;

    .line 10
    iget-object v0, p1, Lw8/d;->e:Ljava/lang/Object;

    check-cast v0, Lw6/c;

    .line 11
    iput-object v0, p0, Lw6/k;->e:Lw6/c;

    .line 12
    iget-object v0, p1, Lw8/d;->f:Ljava/lang/Object;

    check-cast v0, Lw6/c;

    .line 13
    iput-object v0, p0, Lw6/k;->f:Lw6/c;

    .line 14
    iget-object v0, p1, Lw8/d;->g:Ljava/lang/Object;

    check-cast v0, Lw6/c;

    .line 15
    iput-object v0, p0, Lw6/k;->g:Lw6/c;

    .line 16
    iget-object v0, p1, Lw8/d;->h:Ljava/lang/Object;

    check-cast v0, Lw6/c;

    .line 17
    iput-object v0, p0, Lw6/k;->h:Lw6/c;

    .line 18
    iget-object v0, p1, Lw8/d;->i:Ljava/lang/Object;

    check-cast v0, Lw6/e;

    .line 19
    iput-object v0, p0, Lw6/k;->i:Lw6/e;

    .line 20
    iget-object v0, p1, Lw8/d;->j:Ljava/lang/Object;

    check-cast v0, Lw6/e;

    .line 21
    iput-object v0, p0, Lw6/k;->j:Lw6/e;

    .line 22
    iget-object v0, p1, Lw8/d;->k:Ljava/lang/Object;

    check-cast v0, Lw6/e;

    .line 23
    iput-object v0, p0, Lw6/k;->k:Lw6/e;

    .line 24
    iget-object p1, p1, Lw8/d;->l:Ljava/lang/Object;

    check-cast p1, Lw6/e;

    .line 25
    iput-object p1, p0, Lw6/k;->l:Lw6/e;

    return-void
.end method

.method public static a(Landroid/content/Context;IILw6/c;)Lw8/d;
    .locals 6

    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-direct {v0, p0, p1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    if-eqz p2, :cond_0

    new-instance p0, Landroid/view/ContextThemeWrapper;

    invoke-direct {p0, v0, p2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    move-object v0, p0

    :cond_0
    sget-object p0, Ld6/a;->C:[I

    invoke-virtual {v0, p0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    const/4 p1, 0x0

    :try_start_0
    invoke-virtual {p0, p1, p1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    const/4 p2, 0x3

    invoke-virtual {p0, p2, p1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    const/4 v1, 0x2

    invoke-virtual {p0, v1, p1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2, p1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    const/4 v2, 0x5

    invoke-static {p0, v2, p3}, Lw6/k;->c(Landroid/content/res/TypedArray;ILw6/c;)Lw6/c;

    move-result-object p3

    const/16 v2, 0x8

    invoke-static {p0, v2, p3}, Lw6/k;->c(Landroid/content/res/TypedArray;ILw6/c;)Lw6/c;

    move-result-object v2

    const/16 v3, 0x9

    invoke-static {p0, v3, p3}, Lw6/k;->c(Landroid/content/res/TypedArray;ILw6/c;)Lw6/c;

    move-result-object v3

    const/4 v4, 0x7

    invoke-static {p0, v4, p3}, Lw6/k;->c(Landroid/content/res/TypedArray;ILw6/c;)Lw6/c;

    move-result-object v4

    const/4 v5, 0x6

    invoke-static {p0, v5, p3}, Lw6/k;->c(Landroid/content/res/TypedArray;ILw6/c;)Lw6/c;

    move-result-object p3

    new-instance v5, Lw8/d;

    invoke-direct {v5}, Lw8/d;-><init>()V

    invoke-static {p2}, Lk9/a;->s(I)Lg/b;

    move-result-object p2

    iput-object p2, v5, Lw8/d;->a:Ljava/lang/Object;

    invoke-static {p2}, Lw8/d;->b(Lg/b;)V

    iput-object v2, v5, Lw8/d;->e:Ljava/lang/Object;

    invoke-static {v0}, Lk9/a;->s(I)Lg/b;

    move-result-object p2

    iput-object p2, v5, Lw8/d;->b:Ljava/lang/Object;

    invoke-static {p2}, Lw8/d;->b(Lg/b;)V

    iput-object v3, v5, Lw8/d;->f:Ljava/lang/Object;

    invoke-static {v1}, Lk9/a;->s(I)Lg/b;

    move-result-object p2

    iput-object p2, v5, Lw8/d;->c:Ljava/lang/Object;

    invoke-static {p2}, Lw8/d;->b(Lg/b;)V

    iput-object v4, v5, Lw8/d;->g:Ljava/lang/Object;

    invoke-static {p1}, Lk9/a;->s(I)Lg/b;

    move-result-object p1

    iput-object p1, v5, Lw8/d;->d:Ljava/lang/Object;

    invoke-static {p1}, Lw8/d;->b(Lg/b;)V

    iput-object p3, v5, Lw8/d;->h:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return-object v5

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    throw p1
.end method

.method public static b(Landroid/content/Context;Landroid/util/AttributeSet;II)Lw8/d;
    .locals 3

    new-instance v0, Lw6/a;

    const/4 v1, 0x0

    int-to-float v2, v1

    invoke-direct {v0, v2}, Lw6/a;-><init>(F)V

    sget-object v2, Ld6/a;->w:[I

    invoke-virtual {p0, p1, v2, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1, v1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    const/4 p3, 0x1

    invoke-virtual {p1, p3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-static {p0, p2, p3, v0}, Lw6/k;->a(Landroid/content/Context;IILw6/c;)Lw8/d;

    move-result-object p0

    return-object p0
.end method

.method public static c(Landroid/content/res/TypedArray;ILw6/c;)Lw6/c;
    .locals 2

    invoke-virtual {p0, p1}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p2

    :cond_0
    iget v0, p1, Landroid/util/TypedValue;->type:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    new-instance p2, Lw6/a;

    iget p1, p1, Landroid/util/TypedValue;->data:I

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result p0

    int-to-float p0, p0

    invoke-direct {p2, p0}, Lw6/a;-><init>(F)V

    return-object p2

    :cond_1
    const/4 p0, 0x6

    if-ne v0, p0, :cond_2

    new-instance p0, Lw6/i;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, p2}, Landroid/util/TypedValue;->getFraction(FF)F

    move-result p1

    invoke-direct {p0, p1}, Lw6/i;-><init>(F)V

    return-object p0

    :cond_2
    return-object p2
.end method


# virtual methods
.method public final d(Landroid/graphics/RectF;)Z
    .locals 5

    iget-object v0, p0, Lw6/k;->l:Lw6/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lw6/e;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lw6/k;->j:Lw6/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lw6/k;->i:Lw6/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lw6/k;->k:Lw6/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    iget-object v1, p0, Lw6/k;->e:Lw6/c;

    invoke-interface {v1, p1}, Lw6/c;->a(Landroid/graphics/RectF;)F

    move-result v1

    iget-object v4, p0, Lw6/k;->f:Lw6/c;

    invoke-interface {v4, p1}, Lw6/c;->a(Landroid/graphics/RectF;)F

    move-result v4

    cmpl-float v4, v4, v1

    if-nez v4, :cond_1

    iget-object v4, p0, Lw6/k;->h:Lw6/c;

    invoke-interface {v4, p1}, Lw6/c;->a(Landroid/graphics/RectF;)F

    move-result v4

    cmpl-float v4, v4, v1

    if-nez v4, :cond_1

    iget-object v4, p0, Lw6/k;->g:Lw6/c;

    invoke-interface {v4, p1}, Lw6/c;->a(Landroid/graphics/RectF;)F

    move-result p1

    cmpl-float p1, p1, v1

    if-nez p1, :cond_1

    move p1, v2

    goto :goto_1

    :cond_1
    move p1, v3

    :goto_1
    iget-object v1, p0, Lw6/k;->b:Lg/b;

    instance-of v1, v1, Lw6/j;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lw6/k;->a:Lg/b;

    instance-of v1, v1, Lw6/j;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lw6/k;->c:Lg/b;

    instance-of v1, v1, Lw6/j;

    if-eqz v1, :cond_2

    iget-object p0, p0, Lw6/k;->d:Lg/b;

    instance-of p0, p0, Lw6/j;

    if-eqz p0, :cond_2

    move p0, v2

    goto :goto_2

    :cond_2
    move p0, v3

    :goto_2
    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    if-eqz p0, :cond_3

    goto :goto_3

    :cond_3
    move v2, v3

    :goto_3
    return v2
.end method

.method public final e(F)Lw6/k;
    .locals 1

    new-instance v0, Lw8/d;

    invoke-direct {v0, p0}, Lw8/d;-><init>(Lw6/k;)V

    new-instance p0, Lw6/a;

    invoke-direct {p0, p1}, Lw6/a;-><init>(F)V

    iput-object p0, v0, Lw8/d;->e:Ljava/lang/Object;

    new-instance p0, Lw6/a;

    invoke-direct {p0, p1}, Lw6/a;-><init>(F)V

    iput-object p0, v0, Lw8/d;->f:Ljava/lang/Object;

    new-instance p0, Lw6/a;

    invoke-direct {p0, p1}, Lw6/a;-><init>(F)V

    iput-object p0, v0, Lw8/d;->g:Ljava/lang/Object;

    new-instance p0, Lw6/a;

    invoke-direct {p0, p1}, Lw6/a;-><init>(F)V

    iput-object p0, v0, Lw8/d;->h:Ljava/lang/Object;

    new-instance p0, Lw6/k;

    invoke-direct {p0, v0}, Lw6/k;-><init>(Lw8/d;)V

    return-object p0
.end method
