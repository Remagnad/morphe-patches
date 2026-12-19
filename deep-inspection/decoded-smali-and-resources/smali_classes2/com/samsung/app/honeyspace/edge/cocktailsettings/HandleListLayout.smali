.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field public e:Landroid/view/View;

.field public h:I

.field public i:I

.field public j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:Z

.field public p:I

.field public q:I

.field public r:I

.field public s:Lqj/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/MotionEvent;)Z
    .locals 8

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    return v2

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    const/4 v3, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v3, :cond_2

    if-eq v0, v1, :cond_1

    goto/16 :goto_3

    :cond_1
    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->o:Z

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->h:I

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->l:I

    add-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->i:I

    sub-int/2addr p1, v1

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandlePos(I)V

    return v3

    :cond_2
    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->o:Z

    if-eqz p1, :cond_a

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->j:I

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->k:I

    invoke-static {p1, v0, v1}, Lk9/c;->b0(Landroid/content/Context;II)I

    move-result p1

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->j:I

    if-eq p1, v0, :cond_3

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandlePos(I)V

    :cond_3
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->s:Lqj/d;

    if-eqz v0, :cond_4

    check-cast v0, Ln0/f;

    iget-object v0, v0, Ln0/f;->h:Ljava/lang/Object;

    check-cast v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;

    iget v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->l:I

    if-eq p1, v1, :cond_4

    iput p1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    iget v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    invoke-static {p1, v1}, Lhk/y;->o(Landroid/content/Context;I)F

    move-result p1

    iput p1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->z:F

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->z:F

    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    const-string v5, "handler_pos"

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v1, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->h:Landroid/net/Uri;

    invoke-virtual {p1, v1, v4}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    iget p1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    iput p1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->l:I

    :cond_4
    const-string p1, "handle"

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->c()V

    iget p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->p:I

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->j:I

    invoke-static {v0, p0}, Lhk/y;->o(Landroid/content/Context;I)F

    move-result p0

    float-to-long v0, p0

    const-string p0, "EG_114"

    const-string v2, "EG_1172"

    invoke-static {p1, p0, v2, v0, v1}, Lgi/k;->P(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    return v3

    :cond_6
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    if-nez v0, :cond_7

    goto :goto_1

    :cond_7
    new-array v1, v1, [I

    iget v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->n:I

    if-nez v4, :cond_8

    const v4, 0x7f0a033b

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_8
    const v4, 0x7f0a033d

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v4, Landroid/graphics/Rect;

    aget v5, v1, v2

    aget v6, v1, v3

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v7

    add-int/2addr v7, v5

    aget v1, v1, v3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/2addr v0, v1

    invoke-direct {v4, v5, v6, v7, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v4, v0, v1}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_9

    move v0, v3

    goto :goto_2

    :cond_9
    :goto_1
    move v0, v2

    :goto_2
    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->o:Z

    if-eqz v0, :cond_a

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->i:I

    iget p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->k:I

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->l:I

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->h:I

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->l:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->j:I

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->d()V

    return v3

    :cond_a
    :goto_3
    return v2
.end method

.method public final b(Landroid/view/View;IIIII)V
    .locals 0

    iput p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->n:I

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    iput p5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->k:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lhk/y;->c(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->q:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lhk/y;->a(Landroid/content/Context;)I

    move-result p2

    invoke-static {p1}, Lhk/y;->f(Landroid/content/Context;)I

    move-result p1

    add-int/2addr p1, p2

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->r:I

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->k:I

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0, p3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandlePos(I)V

    invoke-virtual {p0, p4}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleTransparency(I)V

    invoke-virtual {p0, p6}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleWidth(I)V

    return-void
.end method

.method public final c()V
    .locals 4

    const-string v0, "handle"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->n:I

    const/4 v2, 0x0

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f080109

    invoke-virtual {v1, v3, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f08010a

    invoke-virtual {v1, v3, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :goto_0
    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->m:I

    rsub-int/lit8 p0, p0, 0x64

    int-to-float p0, p0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p0, v1

    invoke-virtual {v0, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    return-void
.end method

.method public final d()V
    .locals 3

    const-string v0, "handle"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->m:I

    const/16 v2, 0x64

    if-eq v1, v2, :cond_0

    return-void

    :cond_0
    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->n:I

    const/4 v2, 0x0

    if-nez v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f0800fb

    invoke-virtual {p0, v1, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f0800fc

    invoke-virtual {p0, v1, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :goto_0
    if-eqz v0, :cond_2

    if-eqz p0, :cond_2

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {v0, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_2
    return-void
.end method

.method public getHandlePos()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->j:I

    return p0
.end method

.method public setHandleColor(I)V
    .locals 2

    sget-boolean v0, Lxj/a;->e:Z

    if-eqz v0, :cond_0

    const-string v0, "handle"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->p:I

    :cond_0
    return-void
.end method

.method public setHandlePos(I)V
    .locals 6

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->j:I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->k:I

    int-to-float v2, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    sub-int v3, p1, v2

    iget v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->r:I

    add-int/2addr v3, v4

    if-ge v3, v4, :cond_1

    iput v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->j:I

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_0

    :cond_1
    iget v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->q:I

    add-int/2addr v4, v5

    sub-int/2addr v4, v1

    if-le v3, v4, :cond_2

    sub-int p1, v5, v2

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->j:I

    sub-int/2addr v5, v1

    int-to-float p0, v5

    invoke-virtual {v0, p0}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_0

    :cond_2
    sub-int/2addr p1, v2

    int-to-float p0, p1

    invoke-virtual {v0, p0}, Landroid/view/View;->setTranslationY(F)V

    :goto_0
    return-void
.end method

.method public setHandlePosListener(Lqj/d;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->s:Lqj/d;

    return-void
.end method

.method public setHandleSize(I)V
    .locals 3

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->k:I

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->k:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    iget v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->j:I

    sub-int/2addr v2, v0

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    invoke-virtual {v1, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->j:I

    sub-int/2addr p1, v0

    if-gez p1, :cond_0

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandlePos(I)V

    :cond_0
    iget p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->j:I

    add-int/2addr p1, v0

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->q:I

    if-le p1, v1, :cond_1

    sub-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandlePos(I)V

    :cond_1
    return-void
.end method

.method public setHandleTransparency(I)V
    .locals 1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->m:I

    const-string p1, "handle"

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->m:I

    rsub-int/lit8 p0, p0, 0x64

    int-to-float p0, p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void
.end method

.method public setHandleWidth(I)V
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lk9/c;->Q(Landroid/content/Context;I)I

    move-result p1

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->n:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    const v1, 0x7f0a0254

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    const v2, 0x7f0a0256

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    const v1, 0x7f0a0258

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    const v2, 0x7f0a025a

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->e:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
