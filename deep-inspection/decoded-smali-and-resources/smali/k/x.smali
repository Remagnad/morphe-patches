.class public Lk/x;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lk/l;

.field public c:Z

.field public final d:I

.field public final e:I

.field public f:Landroid/view/View;

.field public g:I

.field public h:Z

.field public i:Lk/y;

.field public j:Lk/e0;

.field public k:Landroid/widget/PopupWindow$OnDismissListener;

.field public final l:Z

.field public final m:Lk/v;


# direct methods
.method public constructor <init>(IILandroid/content/Context;Landroid/view/View;Lk/l;Z)V
    .locals 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x800003

    .line 3
    iput v0, p0, Lk/x;->g:I

    const/4 v0, 0x1

    .line 4
    iput-boolean v0, p0, Lk/x;->l:Z

    .line 5
    new-instance v0, Lk/v;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lk/v;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lk/x;->m:Lk/v;

    .line 6
    iput-object p3, p0, Lk/x;->a:Landroid/content/Context;

    .line 7
    iput-object p5, p0, Lk/x;->b:Lk/l;

    .line 8
    iput-object p4, p0, Lk/x;->f:Landroid/view/View;

    .line 9
    iput-boolean p6, p0, Lk/x;->c:Z

    .line 10
    iput p1, p0, Lk/x;->d:I

    .line 11
    iput p2, p0, Lk/x;->e:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lk/l;Landroid/view/View;Z)V
    .locals 7

    const v1, 0x7f040024

    const/4 v2, 0x0

    move-object v0, p0

    move-object v3, p1

    move-object v4, p3

    move-object v5, p2

    move v6, p4

    .line 1
    invoke-direct/range {v0 .. v6}, Lk/x;-><init>(IILandroid/content/Context;Landroid/view/View;Lk/l;Z)V

    return-void
.end method


# virtual methods
.method public final a()Lk/u;
    .locals 9

    iget-object v0, p0, Lk/x;->j:Lk/e0;

    if-nez v0, :cond_1

    const-string v0, "window"

    iget-object v1, p0, Lk/x;->a:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    invoke-static {v0, v2}, Lk/w;->a(Landroid/view/Display;Landroid/graphics/Point;)V

    iget v0, v2, Landroid/graphics/Point;->x:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x7f070000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    new-instance v0, Lk/e0;

    iget-object v5, p0, Lk/x;->a:Landroid/content/Context;

    iget-object v7, p0, Lk/x;->b:Lk/l;

    iget-object v6, p0, Lk/x;->f:Landroid/view/View;

    iget v3, p0, Lk/x;->d:I

    iget v4, p0, Lk/x;->e:I

    iget-boolean v8, p0, Lk/x;->c:Z

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lk/e0;-><init>(IILandroid/content/Context;Landroid/view/View;Lk/l;Z)V

    iget-boolean v1, p0, Lk/x;->l:Z

    if-nez v1, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lk/e0;->r:Z

    :cond_0
    iget-object v1, p0, Lk/x;->m:Lk/v;

    iput-object v1, v0, Lk/e0;->u:Landroid/widget/PopupWindow$OnDismissListener;

    iget-object v1, p0, Lk/x;->f:Landroid/view/View;

    iput-object v1, v0, Lk/e0;->v:Landroid/view/View;

    iget-object v1, p0, Lk/x;->i:Lk/y;

    iput-object v1, v0, Lk/e0;->x:Lk/y;

    iget-boolean v1, p0, Lk/x;->h:Z

    iget-object v2, v0, Lk/e0;->j:Lk/i;

    iput-boolean v1, v2, Lk/i;->k:Z

    iget v1, p0, Lk/x;->g:I

    iput v1, v0, Lk/e0;->C:I

    iput-object v0, p0, Lk/x;->j:Lk/e0;

    :cond_1
    iget-object p0, p0, Lk/x;->j:Lk/e0;

    return-object p0
.end method

.method public final b()Z
    .locals 0

    iget-object p0, p0, Lk/x;->j:Lk/e0;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk/e0;->a()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public c()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lk/x;->j:Lk/e0;

    iget-object p0, p0, Lk/x;->k:Landroid/widget/PopupWindow$OnDismissListener;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/widget/PopupWindow$OnDismissListener;->onDismiss()V

    :cond_0
    return-void
.end method

.method public final d(IIZZ)V
    .locals 5

    invoke-virtual {p0}, Lk/x;->a()Lk/u;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lk/e0;

    iput-boolean p4, v1, Lk/e0;->D:Z

    const/4 p4, 0x0

    const/4 v2, 0x1

    if-eqz p3, :cond_2

    iget-object p3, p0, Lk/x;->f:Landroid/view/View;

    sget-object v3, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p3}, Ly0/l0;->d(Landroid/view/View;)I

    move-result p3

    if-ne p3, v2, :cond_0

    move p3, v2

    goto :goto_0

    :cond_0
    move p3, p4

    :goto_0
    iget-object p0, p0, Lk/x;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07087a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    if-eqz p3, :cond_1

    add-int/2addr v3, p1

    iget-object p3, v1, Lk/e0;->o:Landroidx/appcompat/widget/c2;

    iput v3, p3, Landroidx/appcompat/widget/y1;->l:I

    goto :goto_1

    :cond_1
    sub-int p3, p1, v3

    iget-object v3, v1, Lk/e0;->o:Landroidx/appcompat/widget/c2;

    iput p3, v3, Landroidx/appcompat/widget/y1;->l:I

    :goto_1
    iget-object p3, v1, Lk/e0;->o:Landroidx/appcompat/widget/c2;

    invoke-virtual {p3, p2}, Landroidx/appcompat/widget/y1;->g(I)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 p3, 0x42400000    # 48.0f

    mul-float/2addr p0, p3

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p0, p3

    float-to-int p0, p0

    new-instance p3, Landroid/graphics/Rect;

    sub-int v3, p1, p0

    sub-int v4, p2, p0

    add-int/2addr p1, p0

    add-int/2addr p2, p0

    invoke-direct {p3, v3, v4, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p3, v0, Lk/u;->e:Landroid/graphics/Rect;

    :cond_2
    invoke-virtual {v1}, Lk/e0;->a()Z

    move-result p0

    if-eqz p0, :cond_3

    goto/16 :goto_5

    :cond_3
    iget-boolean p0, v1, Lk/e0;->z:Z

    if-nez p0, :cond_d

    iget-object p0, v1, Lk/e0;->v:Landroid/view/View;

    if-nez p0, :cond_4

    goto/16 :goto_6

    :cond_4
    iput-object p0, v1, Lk/e0;->w:Landroid/view/View;

    iget-boolean p0, v1, Lk/e0;->r:Z

    iget-object p1, v1, Lk/e0;->o:Landroidx/appcompat/widget/c2;

    if-nez p0, :cond_5

    iget-object p2, p1, Landroidx/appcompat/widget/y1;->D:Landroidx/appcompat/widget/b0;

    if-eqz p2, :cond_5

    invoke-virtual {p2, p0}, Landroidx/appcompat/widget/b0;->b(Z)V

    :cond_5
    iget-object p0, p1, Landroidx/appcompat/widget/y1;->D:Landroidx/appcompat/widget/b0;

    invoke-virtual {p0, v1}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    iput-object v1, p1, Landroidx/appcompat/widget/y1;->t:Landroid/widget/AdapterView$OnItemClickListener;

    iput-boolean v2, p1, Landroidx/appcompat/widget/y1;->C:Z

    iget-object p0, p1, Landroidx/appcompat/widget/y1;->D:Landroidx/appcompat/widget/b0;

    invoke-virtual {p0, v2}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    iget-object p2, v1, Lk/e0;->w:Landroid/view/View;

    iget-object p3, v1, Lk/e0;->y:Landroid/view/ViewTreeObserver;

    if-nez p3, :cond_6

    move p3, v2

    goto :goto_2

    :cond_6
    move p3, p4

    :goto_2
    invoke-virtual {p2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iput-object v0, v1, Lk/e0;->y:Landroid/view/ViewTreeObserver;

    if-eqz p3, :cond_7

    iget-object p3, v1, Lk/e0;->s:Lk/e;

    invoke-virtual {v0, p3}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_7
    iget-object p3, v1, Lk/e0;->t:Lk/f;

    invoke-virtual {p2, p3}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iput-object p2, p1, Landroidx/appcompat/widget/y1;->s:Landroid/view/View;

    iget p2, v1, Lk/e0;->C:I

    iput p2, p1, Landroidx/appcompat/widget/y1;->p:I

    iget-boolean p2, v1, Lk/e0;->A:Z

    iget-object p3, v1, Lk/e0;->h:Landroid/content/Context;

    iget-object v0, v1, Lk/e0;->j:Lk/i;

    if-nez p2, :cond_8

    iget p2, v1, Lk/e0;->l:I

    invoke-static {v0, p3, p2}, Lk/u;->j(Lk/i;Landroid/content/Context;I)I

    move-result p2

    iput p2, v1, Lk/e0;->B:I

    iput-boolean v2, v1, Lk/e0;->A:Z

    :cond_8
    iget p2, v1, Lk/e0;->B:I

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/y1;->p(I)V

    const/4 p2, 0x2

    invoke-virtual {p0, p2}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    iget-object p0, v1, Lk/u;->e:Landroid/graphics/Rect;

    const/4 p2, 0x0

    if-eqz p0, :cond_9

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, p0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    goto :goto_3

    :cond_9
    move-object v3, p2

    :goto_3
    iput-object v3, p1, Landroidx/appcompat/widget/y1;->B:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroidx/appcompat/widget/y1;->q()V

    iget-object p0, p1, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-boolean v3, v1, Lk/e0;->p:Z

    if-eqz v3, :cond_a

    move-object v4, p2

    goto :goto_4

    :cond_a
    move-object v4, p0

    :goto_4
    iput-object v4, v1, Lk/e0;->q:Landroidx/appcompat/widget/l1;

    iget-boolean v4, v1, Lk/e0;->D:Z

    if-eqz v4, :cond_c

    iget-object v1, v1, Lk/e0;->i:Lk/l;

    iget-object v4, v1, Lk/l;->m:Ljava/lang/CharSequence;

    if-eqz v4, :cond_c

    if-nez v3, :cond_c

    invoke-static {p3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    const v3, 0x7f0d018d

    invoke-virtual {p3, v3, p0, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/FrameLayout;

    const v3, 0x1020016

    invoke-virtual {p3, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_b

    iget-object v1, v1, Lk/l;->m:Ljava/lang/CharSequence;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_b
    invoke-virtual {p3, p4}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p0, p3, p2, p4}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    :cond_c
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/y1;->n(Landroid/widget/ListAdapter;)V

    invoke-virtual {p1}, Landroidx/appcompat/widget/y1;->q()V

    :goto_5
    move p4, v2

    :cond_d
    :goto_6
    if-eqz p4, :cond_e

    return-void

    :cond_e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "StandardMenuPopup cannot be used without an anchor"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final e(II)Z
    .locals 2

    invoke-virtual {p0}, Lk/x;->b()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lk/x;->f:Landroid/view/View;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    invoke-virtual {p0, p1, p2, v1, v1}, Lk/x;->d(IIZZ)V

    return v1
.end method
