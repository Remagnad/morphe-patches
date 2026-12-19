.class public final Li7/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li7/d;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/view/ViewStub;

.field public final c:Z

.field public final d:Z

.field public final e:Z

.field public f:Landroid/widget/LinearLayout;

.field public g:Li7/b;

.field public h:Li7/b;

.field public i:I

.field public j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public final o:I

.field public p:Z

.field public final q:Landroid/support/v4/media/n;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/setupdesign/GlifLayout;Landroid/util/AttributeSet;)V
    .locals 26

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Li7/a;->p:Z

    new-instance v2, Landroid/support/v4/media/n;

    const/16 v3, 0x18

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Landroid/support/v4/media/n;-><init>(ILjava/lang/Object;)V

    iput-object v2, v0, Li7/a;->q:Landroid/support/v4/media/n;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iput-object v3, v0, Li7/a;->a:Landroid/content/Context;

    const v4, 0x7f0a0577

    move-object/from16 v5, p1

    invoke-virtual {v5, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewStub;

    iput-object v4, v0, Li7/a;->b:Landroid/view/ViewStub;

    invoke-virtual/range {p1 .. p1}, Le7/e;->i()Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    move v4, v1

    :goto_0
    iput-boolean v4, v0, Li7/a;->c:Z

    invoke-virtual/range {p1 .. p1}, Le7/e;->h()Z

    move-result v4

    if-eqz v4, :cond_1

    move v4, v6

    goto :goto_1

    :cond_1
    move v4, v1

    :goto_1
    iput-boolean v4, v0, Li7/a;->d:Z

    invoke-virtual/range {p1 .. p1}, Le7/e;->j()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    move v6, v1

    :goto_2
    iput-boolean v6, v0, Li7/a;->e:Z

    sget-object v4, Le7/f;->a:[I

    const v5, 0x7f040520

    move-object/from16 v6, p2

    invoke-virtual {v3, v6, v4, v5, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v4

    const/16 v5, 0xb

    invoke-virtual {v4, v5, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    const/16 v6, 0xa

    invoke-virtual {v4, v6, v5}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, v0, Li7/a;->k:I

    const/4 v6, 0x7

    invoke-virtual {v4, v6, v5}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, v0, Li7/a;->l:I

    const/16 v5, 0x9

    invoke-virtual {v4, v5, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, v0, Li7/a;->m:I

    const/16 v5, 0x8

    invoke-virtual {v4, v5, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, v0, Li7/a;->n:I

    const/16 v5, 0xc

    invoke-virtual {v4, v5, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v5

    iput v5, v0, Li7/a;->o:I

    const/16 v5, 0xe

    invoke-virtual {v4, v5, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v5

    const/16 v6, 0xd

    invoke-virtual {v4, v6, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    const/16 v7, 0xf

    invoke-virtual {v4, v7, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    new-instance v4, Lj/a;

    invoke-direct {v4, v3}, Lj/a;-><init>(Landroid/content/Context;)V

    const-string v8, "VisibleUsingXml"

    const-string v9, "Unknown"

    if-eqz v7, :cond_5

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10, v7}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v7

    :try_start_0
    invoke-virtual {v4, v7}, Lj/a;->a(Landroid/content/res/XmlResourceParser;)Li7/b;

    move-result-object v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v7}, Landroid/content/res/XmlResourceParser;->close()V

    const-string v7, "setSecondaryButton"

    invoke-static {v7}, Lxn/s;->r(Ljava/lang/String;)V

    iput-boolean v1, v0, Li7/a;->p:Z

    invoke-virtual/range {p0 .. p0}, Li7/a;->c()Landroid/widget/LinearLayout;

    sget-object v13, Lh7/a;->P:Lh7/a;

    const v7, 0x7f140264

    invoke-virtual {v0, v10, v7, v13}, Li7/a;->e(Li7/b;ILh7/a;)I

    move-result v12

    sget-object v14, Lh7/a;->I:Lh7/a;

    sget-object v15, Lh7/a;->J:Lh7/a;

    sget-object v16, Lh7/a;->L:Lh7/a;

    iget v7, v10, Li7/b;->e:I

    invoke-static {v7}, Li7/a;->d(I)Lh7/a;

    move-result-object v17

    sget-object v24, Lh7/a;->C:Lh7/a;

    sget-object v25, Lh7/a;->D:Lh7/a;

    sget-object v18, Lh7/a;->Q:Lh7/a;

    sget-object v19, Lh7/a;->R:Lh7/a;

    sget-object v20, Lh7/a;->E:Lh7/a;

    sget-object v21, Lh7/a;->G:Lh7/a;

    sget-object v22, Lh7/a;->r:Lh7/a;

    sget-object v23, Lh7/a;->F:Lh7/a;

    new-instance v7, Lf7/c;

    move-object v11, v7

    invoke-direct/range {v11 .. v25}, Lf7/c;-><init>(ILh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;)V

    invoke-virtual {v0, v10, v7}, Li7/a;->h(Li7/b;Lf7/c;)Lcom/google/android/setupcompat/template/FooterActionButton;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/View;->getId()I

    move-result v12

    iput v12, v0, Li7/a;->j:I

    invoke-virtual {v11, v1}, Lcom/google/android/setupcompat/template/FooterActionButton;->setPrimaryButtonStyle(Z)V

    iput-object v10, v0, Li7/a;->h:Li7/b;

    if-eqz v5, :cond_3

    sget-object v1, Li7/c;->a:Ljava/util/HashMap;

    invoke-virtual {v11}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v5, v10}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_3
    iget-object v1, v0, Li7/a;->f:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Li7/a;->b()V

    invoke-virtual {v0, v11, v7}, Li7/a;->j(Lcom/google/android/setupcompat/template/FooterActionButton;Lf7/c;)V

    invoke-virtual/range {p0 .. p0}, Li7/a;->k()V

    iget-object v1, v2, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move-object v1, v8

    goto :goto_3

    :cond_4
    iget-object v1, v2, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    :goto_3
    iput-object v1, v2, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v1, v0

    invoke-interface {v7}, Landroid/content/res/XmlResourceParser;->close()V

    throw v1

    :cond_5
    :goto_4
    if-eqz v6, :cond_7

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1

    :try_start_1
    invoke-virtual {v4, v1}, Lj/a;->a(Landroid/content/res/XmlResourceParser;)Li7/b;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    invoke-virtual {v0, v3}, Li7/a;->l(Li7/b;)V

    iget-object v0, v2, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_5

    :cond_6
    iget-object v0, v2, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Ljava/lang/String;

    :goto_5
    iput-object v8, v2, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    goto :goto_6

    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    throw v2

    :cond_7
    :goto_6
    sget-object v0, Li7/c;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public static d(I)Lh7/a;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    goto :goto_0

    :pswitch_0
    sget-object p0, Lh7/a;->z:Lh7/a;

    goto :goto_0

    :pswitch_1
    sget-object p0, Lh7/a;->y:Lh7/a;

    goto :goto_0

    :pswitch_2
    sget-object p0, Lh7/a;->x:Lh7/a;

    goto :goto_0

    :pswitch_3
    sget-object p0, Lh7/a;->w:Lh7/a;

    goto :goto_0

    :pswitch_4
    sget-object p0, Lh7/a;->v:Lh7/a;

    goto :goto_0

    :pswitch_5
    sget-object p0, Lh7/a;->u:Lh7/a;

    goto :goto_0

    :pswitch_6
    sget-object p0, Lh7/a;->t:Lh7/a;

    goto :goto_0

    :pswitch_7
    sget-object p0, Lh7/a;->s:Lh7/a;

    :goto_0
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final a()V
    .locals 4

    invoke-virtual {p0}, Li7/a;->c()Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Landroid/view/View;

    iget-object p0, p0, Li7/a;->a:Landroid/content/Context;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p0, 0x4

    invoke-virtual {v1, p0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public final b()V
    .locals 4

    invoke-virtual {p0}, Li7/a;->f()Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p0}, Li7/a;->g()Landroid/widget/Button;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    iget-object p0, p0, Li7/a;->f:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_4

    if-nez v0, :cond_3

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    const/16 v3, 0x8

    :cond_3
    :goto_2
    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    return-void
.end method

.method public final c()Landroid/widget/LinearLayout;
    .locals 7

    iget-object v0, p0, Li7/a;->f:Landroid/widget/LinearLayout;

    if-nez v0, :cond_a

    iget-object v0, p0, Li7/a;->b:Landroid/view/ViewStub;

    if-eqz v0, :cond_9

    new-instance v1, Landroid/view/ContextThemeWrapper;

    iget-object v2, p0, Li7/a;->a:Landroid/content/Context;

    const v3, 0x7f140266

    invoke-direct {v1, v2, v3}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewStub;->setLayoutInflater(Landroid/view/LayoutInflater;)V

    const v1, 0x7f0d01dd

    invoke-virtual {v0, v1}, Landroid/view/ViewStub;->setLayoutResource(I)V

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Li7/a;->f:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setId(I)V

    iget v1, p0, Li7/a;->m:I

    iget v3, p0, Li7/a;->k:I

    iget v4, p0, Li7/a;->n:I

    iget v5, p0, Li7/a;->l:I

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p0}, Li7/a;->i()Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, 0x800015

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    :cond_1
    :goto_0
    iget-object v0, p0, Li7/a;->f:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    goto/16 :goto_1

    :cond_2
    iget-boolean v1, p0, Li7/a;->c:Z

    if-nez v1, :cond_3

    goto/16 :goto_1

    :cond_3
    iget-boolean v1, p0, Li7/a;->e:Z

    if-nez v1, :cond_4

    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    sget-object v3, Lh7/a;->m:Lh7/a;

    invoke-virtual {v1, v2, v3}, Lh7/c;->c(Landroid/content/Context;Lh7/a;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_4
    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    sget-object v3, Lh7/a;->A:Lh7/a;

    invoke-virtual {v1, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_5

    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    invoke-virtual {v1, v2, v3, v4}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Li7/a;->k:I

    :cond_5
    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    sget-object v3, Lh7/a;->B:Lh7/a;

    invoke-virtual {v1, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    invoke-virtual {v1, v2, v3, v4}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Li7/a;->l:I

    :cond_6
    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    sget-object v3, Lh7/a;->o:Lh7/a;

    invoke-virtual {v1, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    invoke-virtual {v1, v2, v3, v4}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Li7/a;->m:I

    :cond_7
    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    sget-object v3, Lh7/a;->p:Lh7/a;

    invoke-virtual {v1, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    invoke-virtual {v1, v2, v3, v4}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Li7/a;->n:I

    :cond_8
    iget v1, p0, Li7/a;->m:I

    iget v3, p0, Li7/a;->k:I

    iget v5, p0, Li7/a;->n:I

    iget v6, p0, Li7/a;->l:I

    invoke-virtual {v0, v1, v3, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    sget-object v3, Lh7/a;->n:Lh7/a;

    invoke-virtual {v1, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    invoke-virtual {v1, v2, v3, v4}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v1

    float-to-int v1, v1

    if-lez v1, :cond_a

    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    goto :goto_1

    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Footer stub is not found in this template"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    :goto_1
    iget-object p0, p0, Li7/a;->f:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public final e(Li7/b;ILh7/a;)I
    .locals 1

    iget p1, p1, Li7/b;->j:I

    iget-boolean v0, p0, Li7/a;->c:Z

    if-eqz p1, :cond_1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move p2, p1

    :cond_1
    :goto_0
    if-eqz v0, :cond_3

    iget-object p0, p0, Li7/a;->a:Landroid/content/Context;

    invoke-static {p0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object p1

    invoke-virtual {p1, p0, p3}, Lh7/c;->c(Landroid/content/Context;Lh7/a;)I

    move-result p0

    if-nez p0, :cond_2

    const p2, 0x7f140264

    goto :goto_1

    :cond_2
    const p2, 0x7f140263

    :cond_3
    :goto_1
    return p2
.end method

.method public final f()Landroid/widget/Button;
    .locals 1

    iget-object v0, p0, Li7/a;->f:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget p0, p0, Li7/a;->i:I

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/Button;

    :goto_0
    return-object p0
.end method

.method public final g()Landroid/widget/Button;
    .locals 1

    iget-object v0, p0, Li7/a;->f:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget p0, p0, Li7/a;->j:I

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/Button;

    :goto_0
    return-object p0
.end method

.method public final h(Li7/b;Lf7/c;)Lcom/google/android/setupcompat/template/FooterActionButton;
    .locals 3

    new-instance v0, Landroid/view/ContextThemeWrapper;

    iget-object v1, p0, Li7/a;->a:Landroid/content/Context;

    iget p2, p2, Lf7/c;->n:I

    invoke-direct {v0, v1, p2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0d01dc

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/setupcompat/template/FooterActionButton;

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setId(I)V

    iget-object v0, p1, Li7/b;->h:Ljava/lang/CharSequence;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget v0, p1, Li7/b;->i:I

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p2, p1}, Lcom/google/android/setupcompat/template/FooterActionButton;->setFooterButton(Li7/b;)V

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v0

    new-instance v1, Lf/o;

    invoke-direct {v1, v0, p0}, Lf/o;-><init>(ILjava/lang/Object;)V

    iput-object v1, p1, Li7/b;->l:Lf/o;

    return-object p2
.end method

.method public final i()Z
    .locals 3

    iget-object p0, p0, Li7/a;->a:Landroid/content/Context;

    invoke-static {p0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    sget-object v1, Lh7/a;->H:Lh7/a;

    invoke-virtual {v0, v1}, Lh7/c;->m(Lh7/a;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v0

    invoke-virtual {v0, p0, v1, v2}, Lh7/c;->b(Landroid/content/Context;Lh7/a;Z)Z

    move-result p0

    return p0

    :cond_0
    return v2
.end method

.method public final j(Lcom/google/android/setupcompat/template/FooterActionButton;Lf7/c;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-boolean v3, v0, Li7/a;->c:Z

    if-nez v3, :cond_0

    return-void

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getId()I

    move-result v3

    iget v4, v0, Li7/a;->i:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v3, v4, :cond_1

    move v3, v5

    goto :goto_0

    :cond_1
    move v3, v6

    :goto_0
    sget-object v4, Li7/c;->a:Ljava/util/HashMap;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v7, v2, Lf7/c;->d:Lh7/a;

    iget-object v8, v2, Lf7/c;->f:Lh7/a;

    iget-boolean v9, v0, Li7/a;->d:Z

    iget-object v0, v0, Li7/a;->a:Landroid/content/Context;

    const/4 v10, 0x2

    const/4 v11, 0x0

    if-nez v9, :cond_6

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isEnabled()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v12

    invoke-virtual {v12, v0, v8}, Lh7/c;->c(Landroid/content/Context;Lh7/a;)I

    move-result v12

    if-eqz v12, :cond_3

    invoke-static {v12}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v12

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    goto :goto_1

    :cond_2
    invoke-static {v0, v1, v7}, Li7/c;->a(Landroid/content/Context;Lcom/google/android/setupcompat/template/FooterActionButton;Lh7/a;)V

    :cond_3
    :goto_1
    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v12

    iget-object v13, v2, Lf7/c;->a:Lh7/a;

    invoke-virtual {v12, v0, v13}, Lh7/c;->c(Landroid/content/Context;Lh7/a;)I

    move-result v12

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v13

    iget-object v14, v2, Lf7/c;->b:Lh7/a;

    invoke-virtual {v13, v0, v14}, Lh7/c;->g(Landroid/content/Context;Lh7/a;)F

    move-result v13

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v14

    iget-object v15, v2, Lf7/c;->c:Lh7/a;

    invoke-virtual {v14, v0, v15}, Lh7/c;->c(Landroid/content/Context;Lh7/a;)I

    move-result v14

    new-array v15, v5, [I

    const v16, -0x101009e

    aput v16, v15, v6

    new-array v4, v6, [I

    if-eqz v12, :cond_6

    cmpg-float v17, v13, v11

    if-gtz v17, :cond_4

    new-array v13, v5, [I

    const v17, 0x1010033

    aput v17, v13, v6

    invoke-virtual {v0, v13}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v13

    const v11, 0x3e851eb8    # 0.26f

    invoke-virtual {v13, v6, v11}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    invoke-virtual {v13}, Landroid/content/res/TypedArray;->recycle()V

    move v13, v11

    :cond_4
    if-nez v14, :cond_5

    move v14, v12

    :cond_5
    new-instance v11, Landroid/content/res/ColorStateList;

    move-object/from16 v17, v7

    new-array v7, v10, [[I

    aput-object v15, v7, v6

    aput-object v4, v7, v5

    new-array v4, v10, [I

    const/high16 v15, 0x437f0000    # 255.0f

    mul-float/2addr v13, v15

    float-to-int v13, v13

    invoke-static {v14}, Landroid/graphics/Color;->red(I)I

    move-result v15

    invoke-static {v14}, Landroid/graphics/Color;->green(I)I

    move-result v10

    invoke-static {v14}, Landroid/graphics/Color;->blue(I)I

    move-result v14

    invoke-static {v13, v15, v10, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    aput v10, v4, v6

    aput v12, v4, v5

    invoke-direct {v11, v7, v4}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    new-array v7, v6, [I

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->refreshDrawableState()V

    invoke-virtual {v1, v11}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_2

    :cond_6
    move-object/from16 v17, v7

    :goto_2
    if-eqz v9, :cond_7

    invoke-virtual/range {p1 .. p1}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v4

    goto :goto_3

    :cond_7
    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v4

    invoke-virtual {v4, v0, v8}, Lh7/c;->c(Landroid/content/Context;Lh7/a;)I

    move-result v4

    :goto_3
    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v7

    iget-object v10, v2, Lf7/c;->m:Lh7/a;

    invoke-virtual {v7, v0, v10}, Lh7/c;->g(Landroid/content/Context;Lh7/a;)F

    move-result v7

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    instance-of v11, v10, Landroid/graphics/drawable/InsetDrawable;

    const/4 v12, 0x0

    if-eqz v11, :cond_8

    check-cast v10, Landroid/graphics/drawable/InsetDrawable;

    invoke-virtual {v10}, Landroid/graphics/drawable/DrawableWrapper;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    check-cast v10, Landroid/graphics/drawable/RippleDrawable;

    goto :goto_4

    :cond_8
    instance-of v11, v10, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v11, :cond_9

    check-cast v10, Landroid/graphics/drawable/RippleDrawable;

    goto :goto_4

    :cond_9
    move-object v10, v12

    :goto_4
    if-nez v10, :cond_a

    goto :goto_5

    :cond_a
    new-array v11, v5, [I

    const v13, 0x10100a7

    aput v13, v11, v6

    new-array v13, v5, [I

    const v14, 0x101009c

    aput v14, v13, v6

    const/high16 v14, 0x437f0000    # 255.0f

    mul-float/2addr v7, v14

    float-to-int v7, v7

    invoke-static {v4}, Landroid/graphics/Color;->red(I)I

    move-result v14

    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v15

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    invoke-static {v7, v14, v15, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    new-instance v7, Landroid/content/res/ColorStateList;

    const/4 v14, 0x3

    new-array v15, v14, [[I

    aput-object v11, v15, v6

    aput-object v13, v15, v5

    sget-object v11, Landroid/util/StateSet;->NOTHING:[I

    const/4 v13, 0x2

    aput-object v11, v15, v13

    new-array v11, v14, [I

    aput v4, v11, v6

    aput v4, v11, v5

    aput v6, v11, v13

    invoke-direct {v7, v15, v11}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v10, v7}, Landroid/graphics/drawable/RippleDrawable;->setColor(Landroid/content/res/ColorStateList;)V

    :goto_5
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v5

    iget-object v7, v2, Lf7/c;->g:Lh7/a;

    invoke-virtual {v5, v7}, Lh7/c;->m(Lh7/a;)Z

    move-result v5

    if-eqz v5, :cond_b

    instance-of v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_b

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v5

    const/4 v10, 0x0

    invoke-virtual {v5, v0, v7, v10}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v5

    float-to-int v5, v5

    iget v7, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v11, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget v13, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v4, v5, v7, v11, v13}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_6

    :cond_b
    const/4 v10, 0x0

    :goto_6
    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v4

    iget-object v5, v2, Lf7/c;->h:Lh7/a;

    invoke-virtual {v4, v0, v5, v10}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v4

    cmpl-float v5, v4, v10

    if-lez v5, :cond_c

    invoke-virtual {v1, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_c
    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v4

    iget-object v5, v2, Lf7/c;->i:Lh7/a;

    invoke-virtual {v4, v5}, Lh7/c;->m(Lh7/a;)Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v4

    invoke-virtual {v4, v0, v5, v10}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v4

    cmpl-float v5, v4, v10

    if-lez v5, :cond_d

    float-to-int v4, v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setMinHeight(I)V

    :cond_d
    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v4

    iget-object v5, v2, Lf7/c;->j:Lh7/a;

    invoke-virtual {v4, v0, v5}, Lh7/c;->j(Landroid/content/Context;Lh7/a;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v5

    iget-object v7, v2, Lf7/c;->k:Lh7/a;

    invoke-virtual {v5, v7}, Lh7/c;->m(Lh7/a;)Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v5

    invoke-virtual {v5, v0, v7}, Lh7/c;->h(Landroid/content/Context;Lh7/a;)I

    move-result v5

    goto :goto_7

    :cond_e
    move v5, v6

    :goto_7
    invoke-static {v4, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    if-eqz v4, :cond_f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_f
    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v4

    iget-object v5, v2, Lf7/c;->l:Lh7/a;

    const/4 v7, 0x0

    invoke-virtual {v4, v0, v5, v7}, Lh7/c;->e(Landroid/content/Context;Lh7/a;F)F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    instance-of v7, v5, Landroid/graphics/drawable/InsetDrawable;

    if-eqz v7, :cond_10

    check-cast v5, Landroid/graphics/drawable/InsetDrawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/DrawableWrapper;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/LayerDrawable;

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_8

    :cond_10
    instance-of v7, v5, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v7, :cond_12

    check-cast v5, Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    instance-of v7, v7, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v7, :cond_11

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_8

    :cond_11
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/InsetDrawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/DrawableWrapper;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_8

    :cond_12
    move-object v5, v12

    :goto_8
    if-eqz v5, :cond_13

    invoke-virtual {v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    :cond_13
    iget-object v2, v2, Lf7/c;->e:Lh7/a;

    if-eqz v2, :cond_14

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v4

    invoke-virtual {v4, v0, v2}, Lh7/c;->f(Landroid/content/Context;Lh7/a;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_9

    :cond_14
    move-object v2, v12

    :goto_9
    if-eqz v2, :cond_15

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    invoke-virtual {v2, v6, v6, v5, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_15
    if-eqz v3, :cond_16

    move-object v3, v2

    move-object v2, v12

    goto :goto_a

    :cond_16
    move-object v3, v12

    :goto_a
    invoke-virtual {v1, v2, v12, v3, v12}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    if-nez v9, :cond_18

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v2

    invoke-virtual {v2, v0, v8}, Lh7/c;->c(Landroid/content/Context;Lh7/a;)I

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    goto :goto_b

    :cond_17
    move-object/from16 v2, v17

    invoke-static {v0, v1, v2}, Li7/c;->a(Landroid/content/Context;Lcom/google/android/setupcompat/template/FooterActionButton;Lh7/a;)V

    :cond_18
    :goto_b
    return-void
.end method

.method public final k()V
    .locals 10

    invoke-virtual {p0}, Li7/a;->c()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {p0}, Li7/a;->f()Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {p0}, Li7/a;->g()Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-boolean v3, p0, Li7/a;->p:Z

    const/4 v4, 0x1

    iget-object v5, p0, Li7/a;->a:Landroid/content/Context;

    const/4 v6, 0x0

    if-nez v3, :cond_1

    :cond_0
    :goto_0
    move v3, v6

    goto :goto_2

    :cond_1
    invoke-static {v5}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    sget-object v3, Lh7/c;->f:Landroid/os/Bundle;

    const-string v7, "isNeutralButtonStyleEnabled"

    if-nez v3, :cond_2

    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    invoke-static {v5}, Lh7/c;->d(Landroid/content/Context;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v8, v9, v7, v3, v3}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v8

    sput-object v8, Lh7/c;->f:Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v7, "c"

    const-string v8, "Neutral button style supporting status unknown; return as false."

    invoke-static {v7, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    sput-object v3, Lh7/c;->f:Landroid/os/Bundle;

    goto :goto_0

    :cond_2
    :goto_1
    sget-object v3, Lh7/c;->f:Landroid/os/Bundle;

    if-eqz v3, :cond_0

    invoke-virtual {v3, v7, v6}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v4

    :goto_2
    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v5, v5, Landroid/content/res/Configuration;->orientation:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_3

    goto :goto_3

    :cond_3
    move v4, v6

    :goto_3
    if-eqz v4, :cond_4

    if-eqz v3, :cond_4

    invoke-virtual {p0}, Li7/a;->i()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {p0}, Li7/a;->a()V

    :cond_4
    if-eqz v2, :cond_6

    iget-boolean v4, p0, Li7/a;->p:Z

    if-eqz v4, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v7

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v8

    invoke-virtual {v0, v4, v5, v7, v8}, Landroid/view/View;->setPadding(IIII)V

    :cond_5
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_6
    invoke-virtual {p0}, Li7/a;->i()Z

    move-result v4

    if-nez v4, :cond_7

    invoke-virtual {p0}, Li7/a;->a()V

    :cond_7
    if-eqz v1, :cond_8

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_8
    if-eqz v1, :cond_9

    if-eqz v2, :cond_9

    if-eqz v3, :cond_9

    invoke-virtual {v1, v6, v6}, Landroid/view/View;->measure(II)V

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p0

    invoke-virtual {v2, v6, v6}, Landroid/view/View;->measure(II)V

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_4

    :cond_9
    const/4 p0, 0x0

    const/4 v0, -0x2

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v3, :cond_a

    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput p0, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    if-eqz v2, :cond_b

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_b

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_b
    :goto_4
    return-void
.end method

.method public final l(Li7/b;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "setPrimaryButton"

    invoke-static {v2}, Lxn/s;->r(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Li7/a;->c()Landroid/widget/LinearLayout;

    sget-object v5, Lh7/a;->M:Lh7/a;

    const v2, 0x7f140263

    invoke-virtual {v0, v1, v2, v5}, Li7/a;->e(Li7/b;ILh7/a;)I

    move-result v4

    sget-object v6, Lh7/a;->I:Lh7/a;

    sget-object v7, Lh7/a;->J:Lh7/a;

    sget-object v8, Lh7/a;->K:Lh7/a;

    iget v2, v1, Li7/b;->e:I

    invoke-static {v2}, Li7/a;->d(I)Lh7/a;

    move-result-object v9

    sget-object v16, Lh7/a;->C:Lh7/a;

    sget-object v17, Lh7/a;->D:Lh7/a;

    sget-object v10, Lh7/a;->N:Lh7/a;

    sget-object v11, Lh7/a;->O:Lh7/a;

    sget-object v12, Lh7/a;->E:Lh7/a;

    sget-object v13, Lh7/a;->G:Lh7/a;

    sget-object v14, Lh7/a;->r:Lh7/a;

    sget-object v15, Lh7/a;->F:Lh7/a;

    new-instance v2, Lf7/c;

    move-object v3, v2

    invoke-direct/range {v3 .. v17}, Lf7/c;-><init>(ILh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;)V

    invoke-virtual {v0, v1, v2}, Li7/a;->h(Li7/b;Lf7/c;)Lcom/google/android/setupcompat/template/FooterActionButton;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    iput v4, v0, Li7/a;->i:I

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/google/android/setupcompat/template/FooterActionButton;->setPrimaryButtonStyle(Z)V

    iput-object v1, v0, Li7/a;->g:Li7/b;

    iget v1, v0, Li7/a;->o:I

    if-eqz v1, :cond_0

    sget-object v4, Li7/c;->a:Ljava/util/HashMap;

    invoke-virtual {v3}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v4, v1, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_0
    iget-object v1, v0, Li7/a;->f:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Li7/a;->b()V

    invoke-virtual {v0, v3, v2}, Li7/a;->j(Lcom/google/android/setupcompat/template/FooterActionButton;Lf7/c;)V

    invoke-virtual/range {p0 .. p0}, Li7/a;->k()V

    return-void
.end method
