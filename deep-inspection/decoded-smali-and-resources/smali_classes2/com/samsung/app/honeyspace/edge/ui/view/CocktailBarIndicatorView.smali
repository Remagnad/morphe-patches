.class public Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# static fields
.field public static final synthetic j:I


# instance fields
.field public e:Lf/l;

.field public h:Landroid/animation/ValueAnimator;

.field public i:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->e:Lf/l;

    const/4 p1, -0x1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->i:I

    new-instance p1, Lf/l;

    invoke-direct {p1, p0}, Lf/l;-><init>(Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->e:Lf/l;

    return-void
.end method

.method public static a(Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;I)V
    .locals 11

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->getCount()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_8

    :cond_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->getRevolvableAdapter()Ldl/c;

    move-result-object v1

    invoke-virtual {v1}, Ldl/c;->getCount()I

    move-result v1

    add-int/lit8 v2, v1, -0x6

    const/4 v3, 0x6

    rsub-int/lit8 v2, v2, 0x6

    const/4 v4, 0x1

    if-le v1, v3, :cond_1

    if-le p1, v2, :cond_1

    sub-int v1, p1, v2

    add-int/2addr v1, v4

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr p1, v1

    :cond_1
    if-gez p1, :cond_2

    goto/16 :goto_8

    :cond_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->getRevolvableAdapter()Ldl/c;

    move-result-object v1

    const/4 v2, 0x0

    move v5, v2

    :goto_0
    if-ge v5, v0, :cond_f

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->getRevolvableAdapter()Ldl/c;

    move-result-object v6

    invoke-virtual {v6}, Ldl/c;->getCount()I

    move-result v6

    add-int/lit8 v7, v6, -0x6

    rsub-int/lit8 v7, v7, 0x6

    if-le v6, v3, :cond_3

    if-le v5, v7, :cond_3

    sub-int v6, v5, v7

    add-int/2addr v6, v5

    goto :goto_1

    :cond_3
    move v6, v5

    :goto_1
    invoke-virtual {v1, v6}, Ldl/c;->d(I)Lcl/d;

    move-result-object v7

    new-instance v8, Landroid/widget/ImageView;

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v9

    invoke-virtual {v9}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Lcl/d;->getIndexDrawableId()I

    move-result v7

    invoke-virtual {v8, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_4
    if-ne v5, p1, :cond_5

    invoke-virtual {v8, v4}, Landroid/widget/ImageView;->setSelected(Z)V

    :cond_5
    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v7

    invoke-virtual {v7}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v9, 0x7f07051f

    invoke-virtual {v7, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    const v10, 0x7f070520

    invoke-virtual {v7, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v10

    div-int/lit8 v10, v10, 0x2

    add-int/2addr v10, v7

    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v7

    if-ne v7, v4, :cond_a

    invoke-static {}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->b()Z

    move-result v7

    if-eqz v7, :cond_6

    add-int/lit8 v7, v0, -0x1

    goto :goto_2

    :cond_6
    move v7, v2

    :goto_2
    if-ne v5, v7, :cond_7

    move v9, v10

    :cond_7
    invoke-static {}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->b()Z

    move-result v7

    if-eqz v7, :cond_8

    move v7, v2

    goto :goto_3

    :cond_8
    move v7, v9

    :goto_3
    invoke-static {}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->b()Z

    move-result v10

    if-eqz v10, :cond_9

    goto :goto_4

    :cond_9
    move v9, v2

    :goto_4
    invoke-virtual {v8, v7, v2, v9, v2}, Landroid/view/View;->setPaddingRelative(IIII)V

    goto :goto_7

    :cond_a
    invoke-static {}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->b()Z

    move-result v7

    if-eqz v7, :cond_b

    move v7, v2

    goto :goto_5

    :cond_b
    add-int/lit8 v7, v0, -0x1

    :goto_5
    if-ne v5, v7, :cond_c

    move v9, v10

    :cond_c
    invoke-static {}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->b()Z

    move-result v7

    if-eqz v7, :cond_d

    move v7, v9

    goto :goto_6

    :cond_d
    move v7, v2

    :goto_6
    invoke-static {}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->b()Z

    move-result v10

    if-eqz v10, :cond_e

    move v9, v2

    :cond_e
    invoke-virtual {v8, v7, v2, v9, v2}, Landroid/view/View;->setPaddingRelative(IIII)V

    :goto_7
    invoke-virtual {p0, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v8, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_f
    :goto_8
    return-void
.end method

.method public static b()Z
    .locals 1

    invoke-static {}, Lk9/a;->J()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private getCount()I
    .locals 1

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->getRevolvableAdapter()Ldl/c;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Ldl/c;->getCount()I

    move-result p0

    const/4 v0, 0x6

    if-le p0, v0, :cond_1

    move p0, v0

    :cond_1
    return p0
.end method

.method private getRevolvableAdapter()Ldl/c;
    .locals 0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object p0

    iget-object p0, p0, Lwk/i;->d:Ldl/c;

    return-object p0
.end method


# virtual methods
.method public final c(IILjava/lang/String;)V
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    add-int/lit8 v2, p1, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->getRevolvableAdapter()Ldl/c;

    move-result-object v2

    invoke-virtual {v2}, Ldl/c;->getCount()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const v2, 0x7f130028

    invoke-virtual {v0, v2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    if-ne p2, v3, :cond_0

    iget p2, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->i:I

    if-ne p2, p1, :cond_1

    :cond_0
    sget-boolean p2, Lhk/j;->c:Z

    if-eqz p2, :cond_2

    :cond_1
    iput p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->i:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object p1

    iget-object p1, p1, Lhk/a;->a:Landroid/view/accessibility/AccessibilityManager;

    invoke-static {p1}, Lhi/a;->Q0(Landroid/view/accessibility/AccessibilityManager;)Z

    move-result p1

    if-eqz p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method public final d()V
    .locals 3

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->getCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->h:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->h:Landroid/animation/ValueAnimator;

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->e:Lf/l;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object v0

    iget-boolean v0, v0, Lhk/a;->b:Z

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->e:Lf/l;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_1
    return-void
.end method
