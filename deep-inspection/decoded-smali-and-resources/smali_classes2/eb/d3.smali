.class public final Leb/d3;
.super Leb/n1;
.source "SourceFile"


# instance fields
.field public final o:Lhb/i0;

.field public final p:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final q:Landroid/view/View;

.field public final r:Ljava/lang/String;

.field public final s:Lqh/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lhb/i0;Lcom/honeyspace/ui/common/iconview/IconView;Landroid/view/View;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "root"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p5}, Leb/n1;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lhb/i0;Lcom/honeyspace/ui/common/iconview/IconView;Landroid/view/View;)V

    iput-object p3, p0, Leb/d3;->o:Lhb/i0;

    iput-object p4, p0, Leb/d3;->p:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p5, p0, Leb/d3;->q:Landroid/view/View;

    const-string p1, "OpenPhonePopupFolderAnimator"

    iput-object p1, p0, Leb/d3;->r:Ljava/lang/String;

    new-instance p1, Lqh/a;

    invoke-direct {p1}, Lqh/a;-><init>()V

    iput-object p1, p0, Leb/d3;->s:Lqh/a;

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 3

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Leb/d3;->o:Lhb/i0;

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startProgress state: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Leb/d3;->p:Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final f(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 3

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Leb/d3;->o:Lhb/i0;

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "endStateProgress state: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of p1, p1, Lcom/honeyspace/sdk/OpenFolderMode;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    iget-object p1, p0, Leb/d3;->p:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    invoke-virtual {p0}, Leb/n1;->m()V

    iget-object p1, p0, Leb/n1;->m:Leb/m1;

    if-eqz p1, :cond_1

    iget-boolean v1, p1, Leb/m1;->g:Z

    if-eqz v1, :cond_1

    iget-wide v1, p1, Leb/m1;->e:J

    invoke-virtual {p0, v1, v2, v0}, Leb/d3;->l(JZ)V

    :cond_1
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Leb/d3;->r:Ljava/lang/String;

    return-object p0
.end method

.method public final k(Lcb/h;)Landroid/widget/FrameLayout$LayoutParams;
    .locals 3

    iget-object v0, p1, Lcb/h;->t:Lcb/i;

    invoke-virtual {v0}, Lcb/i;->d()I

    move-result v1

    invoke-virtual {v0}, Lcb/i;->c()I

    move-result v0

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object p0, p0, Leb/d3;->q:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/FrameLayout$LayoutParams;

    iget v0, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-boolean v1, p1, Lcb/h;->o:Z

    if-eqz v1, :cond_0

    iget p0, p0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    goto :goto_0

    :cond_0
    iget p0, p0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    :goto_0
    if-eqz v1, :cond_1

    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->left:I

    :goto_1
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    add-int/2addr p0, p1

    invoke-virtual {v2, p0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    return-object v2
.end method

.method public final l(JZ)V
    .locals 24

    move-object/from16 v0, p0

    iget-object v1, v0, Leb/d3;->o:Lhb/i0;

    iget-object v2, v1, Lhb/i0;->H:Lcb/h;

    if-eqz v2, :cond_6

    iget-object v3, v0, Leb/d3;->p:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v5

    const/4 v4, 0x2

    new-array v4, v4, [I

    invoke-virtual {v3, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {v1}, Lhb/i0;->f0()Z

    move-result v6

    const/4 v15, 0x1

    if-eqz v6, :cond_0

    invoke-virtual {v1}, Lhb/i0;->S0()Z

    move-result v6

    if-eqz v6, :cond_1

    :cond_0
    iget v1, v1, Lhb/i0;->P:I

    const/4 v6, 0x7

    if-ne v1, v6, :cond_2

    :cond_1
    move v1, v15

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    const v6, 0x7f09016c

    iget-object v7, v0, Leb/n1;->e:Landroid/content/Context;

    iget-boolean v14, v2, Lcb/h;->n:Z

    if-eqz v14, :cond_3

    invoke-virtual {v2}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v8

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v6, v8, v15}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v6

    float-to-int v6, v6

    goto :goto_1

    :cond_3
    invoke-virtual {v2}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v8

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f09016f

    invoke-virtual {v9, v10, v8, v15}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v8

    float-to-int v8, v8

    invoke-virtual {v2}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v9

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v6, v9, v15}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v6

    float-to-int v6, v6

    add-int/2addr v6, v8

    :goto_1
    move/from16 v17, v6

    iget-object v13, v0, Leb/d3;->s:Lqh/a;

    new-instance v12, Leb/c4;

    new-instance v8, Landroid/util/Size;

    iget-object v11, v2, Lcb/h;->t:Lcb/i;

    iget v6, v11, Lcb/i;->b:I

    iget v7, v11, Lcb/i;->c:I

    invoke-direct {v8, v6, v7}, Landroid/util/Size;-><init>(II)V

    new-instance v9, Landroid/util/Size;

    invoke-virtual {v11}, Lcb/i;->d()I

    move-result v6

    invoke-virtual {v11}, Lcb/i;->c()I

    move-result v7

    invoke-direct {v9, v6, v7}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v2}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object v10

    iget-object v7, v0, Leb/d3;->p:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v11}, Lcb/i;->v()I

    move-result v16

    invoke-virtual {v11}, Lcb/i;->w()I

    move-result v18

    invoke-virtual {v3}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v6, 0x7f0705c5

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iget-boolean v6, v2, Lcb/h;->o:Z

    invoke-virtual {v2}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v19

    move/from16 v20, v6

    move-object v6, v12

    move-object/from16 v21, v7

    move-object v7, v4

    move-object/from16 v22, v11

    move-object/from16 v11, v21

    move-object/from16 v21, v4

    move-object v4, v12

    move/from16 v12, v16

    move/from16 v23, v5

    move-object v5, v13

    move/from16 v13, v18

    move-object/from16 v18, v2

    move v2, v14

    move v14, v3

    move v3, v15

    move/from16 v15, v20

    move-object/from16 v16, v19

    invoke-direct/range {v6 .. v17}, Leb/c4;-><init>([ILandroid/util/Size;Landroid/util/Size;Landroid/graphics/Rect;Lcom/honeyspace/ui/common/iconview/IconView;IIIZLandroid/graphics/Insets;I)V

    invoke-virtual {v5, v2, v4, v1, v3}, Lqh/a;->t(ZLeb/c4;ZZ)Leb/b4;

    move-result-object v1

    iget-object v2, v0, Leb/d3;->q:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v5, v18

    iget-boolean v6, v5, Lcb/h;->o:Z

    if-eqz v6, :cond_4

    iget v7, v1, Leb/b4;->b:I

    iput v7, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    goto :goto_2

    :cond_4
    iget v7, v1, Leb/b4;->b:I

    iput v7, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    :goto_2
    iget v1, v1, Leb/b4;->a:I

    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    new-instance v3, Landroid/util/Size;

    invoke-virtual/range {v22 .. v22}, Lcb/i;->d()I

    move-result v1

    invoke-virtual/range {v22 .. v22}, Lcb/i;->c()I

    move-result v7

    invoke-direct {v3, v1, v7}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-static {v1, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v4, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-eqz v6, :cond_5

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v2

    iget v6, v5, Lcb/h;->q:I

    sub-int/2addr v6, v2

    iget v1, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    sub-int/2addr v6, v1

    goto :goto_3

    :cond_5
    iget v1, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v5}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Insets;->left:I

    add-int/2addr v1, v2

    move v6, v1

    :goto_3
    move-object/from16 v0, p0

    move-object v1, v5

    move-object v2, v3

    move v3, v6

    move-object/from16 v6, v21

    move/from16 v5, v23

    move-wide/from16 v7, p1

    move/from16 v9, p3

    invoke-virtual/range {v0 .. v9}, Leb/n1;->h(Lcb/h;Landroid/util/Size;III[IJZ)V

    :cond_6
    return-void
.end method
