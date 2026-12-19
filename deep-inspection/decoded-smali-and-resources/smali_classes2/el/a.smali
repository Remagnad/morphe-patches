.class public final Lel/a;
.super Lxn/s;
.source "SourceFile"


# instance fields
.field public final synthetic l:I

.field public final synthetic m:Lel/b;


# direct methods
.method public synthetic constructor <init>(Lel/b;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, Lel/a;->l:I

    invoke-direct {p0, p1, v0}, Lel/a;-><init>(Lel/b;I)V

    return-void
.end method

.method public synthetic constructor <init>(Lel/b;I)V
    .locals 0

    .line 2
    iput p2, p0, Lel/a;->l:I

    iput-object p1, p0, Lel/a;->m:Lel/b;

    invoke-direct {p0}, Lxn/s;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lel/b;Ljava/lang/Object;)V
    .locals 0

    .line 3
    const/4 p2, 0x1

    iput p2, p0, Lel/a;->l:I

    invoke-direct {p0, p1, p2}, Lel/a;-><init>(Lel/b;I)V

    return-void
.end method


# virtual methods
.method public final k0()V
    .locals 6

    iget v0, p0, Lel/a;->l:I

    const/4 v1, 0x0

    iget-object p0, p0, Lel/a;->m:Lel/b;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    iget-object v0, p0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v2, 0x9

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v3, p0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v3, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lel/b;->h:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v3, p0, Lel/b;->h:Landroid/view/View;

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v4

    invoke-virtual {v4}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v5

    add-int/2addr v5, v4

    invoke-virtual {v3, v5, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    iget-object v3, p0, Lel/b;->h:Landroid/view/View;

    invoke-virtual {v3, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lel/b;->k:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->setLayout(I)V

    iget-object v0, p0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget-object v1, p0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lel/b;->o:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v1

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget-object p0, p0, Lel/b;->o:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :goto_0
    iget-object v0, p0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v2, 0xb

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v3, p0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v3, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lel/b;->h:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v3, p0, Lel/b;->h:Landroid/view/View;

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v4

    invoke-virtual {v4}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v5

    add-int/2addr v5, v4

    invoke-virtual {v3, v1, v1, v5, v1}, Landroid/view/View;->setPadding(IIII)V

    iget-object v1, p0, Lel/b;->h:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lel/b;->k:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->setLayout(I)V

    iget-object v0, p0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget-object v1, p0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lel/b;->o:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v1

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iget-object p0, p0, Lel/b;->o:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
