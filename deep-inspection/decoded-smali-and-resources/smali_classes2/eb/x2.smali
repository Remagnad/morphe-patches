.class public Leb/x2;
.super Leb/n1;
.source "SourceFile"


# instance fields
.field public final o:Lhb/i0;

.field public final p:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final q:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lhb/i0;Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "root"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p5}, Leb/n1;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lhb/i0;Lcom/honeyspace/ui/common/iconview/IconView;Landroid/view/View;)V

    iput-object p3, p0, Leb/x2;->o:Lhb/i0;

    iput-object p4, p0, Leb/x2;->p:Lcom/honeyspace/ui/common/iconview/IconView;

    const-string p1, "OpenFullFolderAnimator"

    iput-object p1, p0, Leb/x2;->q:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 4

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Leb/x2;->o:Lhb/i0;

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startProgress state: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lhb/i0;->f0()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Transition;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Transition;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p0, p0, Leb/x2;->p:Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public f(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 4

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Leb/x2;->o:Lhb/i0;

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "endStateProgress state: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lhb/i0;->f0()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Transition;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Transition;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Leb/x2;->p:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    invoke-virtual {p0}, Leb/n1;->m()V

    iget-object p1, p0, Leb/n1;->m:Leb/m1;

    if-eqz p1, :cond_1

    iget-boolean v0, p1, Leb/m1;->g:Z

    if-eqz v0, :cond_1

    iget-wide v2, p1, Leb/m1;->e:J

    invoke-virtual {p0, v2, v3, v1}, Leb/x2;->l(JZ)V

    :cond_1
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Leb/x2;->q:Ljava/lang/String;

    return-object p0
.end method

.method public final k(Lcb/h;)Landroid/widget/FrameLayout$LayoutParams;
    .locals 3

    iget-object p0, p1, Lcb/h;->t:Lcb/i;

    invoke-virtual {p0}, Lcb/i;->k()I

    move-result v0

    invoke-virtual {p0}, Lcb/i;->f()I

    move-result v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0}, Lcb/i;->h()I

    move-result v1

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-boolean v1, p1, Lcb/h;->o:Z

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->right:I

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->left:I

    :goto_0
    iget p0, p0, Lcb/i;->b:I

    sub-int/2addr p0, v0

    div-int/lit8 p0, p0, 0x2

    add-int/2addr p0, p1

    invoke-virtual {v2, p0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    return-object v2
.end method

.method public final l(JZ)V
    .locals 11

    iget-object v0, p0, Leb/x2;->o:Lhb/i0;

    iget-object v2, v0, Lhb/i0;->H:Lcb/h;

    if-eqz v2, :cond_0

    const/4 v0, 0x2

    new-array v7, v0, [I

    iget-object v1, p0, Leb/x2;->p:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v1, v7}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v6

    new-instance v3, Landroid/util/Size;

    iget-object v1, v2, Lcb/h;->t:Lcb/i;

    invoke-virtual {v1}, Lcb/i;->k()I

    move-result v4

    invoke-virtual {v1}, Lcb/i;->f()I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v1}, Lcb/i;->h()I

    move-result v5

    iget v1, v1, Lcb/i;->b:I

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v4

    sub-int/2addr v1, v4

    div-int/2addr v1, v0

    invoke-virtual {v2}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->left:I

    add-int v4, v1, v0

    move-object v1, p0

    move-wide v8, p1

    move v10, p3

    invoke-virtual/range {v1 .. v10}, Leb/n1;->h(Lcb/h;Landroid/util/Size;III[IJZ)V

    :cond_0
    return-void
.end method
