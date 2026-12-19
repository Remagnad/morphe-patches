.class public Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;
.super Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;
.source "SourceFile"


# instance fields
.field public i:Lcom/samsung/android/cocktailbar/Cocktail;

.field public final j:Lel/e;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Lel/e;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lel/e;-><init>(Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;I)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->j:Lel/e;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0d010a

    invoke-virtual {p2, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->i:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->setCocktail(Lcom/samsung/android/cocktailbar/Cocktail;)V

    return-void
.end method

.method public static bridge synthetic a(Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;)Lcom/samsung/android/cocktailbar/Cocktail;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->i:Lcom/samsung/android/cocktailbar/Cocktail;

    return-object p0
.end method


# virtual methods
.method public setCocktail(Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 4

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->i:Lcom/samsung/android/cocktailbar/Cocktail;

    const v0, 0x7f0a03c5

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3d1374bc    # 0.036f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    const v0, 0x7f0a03c6

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Lhi/a;->v(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v3, v2

    const p0, 0x7f1303f8

    invoke-virtual {v1, p0, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
