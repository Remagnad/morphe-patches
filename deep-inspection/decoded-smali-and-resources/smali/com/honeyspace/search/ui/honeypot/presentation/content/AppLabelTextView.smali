.class public final Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;
.super Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;
.source "SourceFile"


# instance fields
.field public final l:Ljava/lang/String;

.field public final m:F

.field public final n:F

.field public final o:F

.field public final p:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "AppLabelTextView"

    iput-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->l:Ljava/lang/String;

    const p1, -0x41333333    # -0.4f

    iput p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->m:F

    const p1, -0x40cccccd    # -0.7f

    iput p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->n:F

    const p1, 0x3f733333    # 0.95f

    iput p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->o:F

    const p1, 0x3f866666    # 1.05f

    iput p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->p:F

    return-void
.end method

.method private final getLabelLength()F
    .locals 2

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getFontFeatureSettings()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFontFeatureSettings(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getLetterSpacing()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p0

    return p0
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->l:Ljava/lang/String;

    return-object p0
.end method

.method public final onLayout(ZIIII)V
    .locals 1

    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    const/4 p2, 0x1

    const/4 p3, 0x0

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    move p1, p3

    :goto_0
    if-ne p1, p2, :cond_1

    move p1, p2

    goto :goto_1

    :cond_1
    move p1, p3

    :goto_1
    if-nez p1, :cond_a

    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result p1

    const/4 p4, 0x0

    cmpg-float p1, p1, p4

    if-nez p1, :cond_2

    move p1, p2

    goto :goto_2

    :cond_2
    move p1, p3

    :goto_2
    if-nez p1, :cond_a

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_6

    :cond_3
    invoke-virtual {p0}, Landroid/widget/TextView;->getLetterSpacing()F

    move-result p1

    cmpg-float p1, p1, p4

    if-nez p1, :cond_4

    move p1, p2

    goto :goto_3

    :cond_4
    move p1, p3

    :goto_3
    if-nez p1, :cond_5

    invoke-virtual {p0, p4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    :cond_5
    invoke-direct {p0}, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->getLabelLength()F

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p5

    int-to-float p5, p5

    iget v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->p:F

    mul-float/2addr p5, v0

    cmpl-float p1, p1, p5

    if-lez p1, :cond_6

    move p1, p2

    goto :goto_4

    :cond_6
    move p1, p3

    :goto_4
    if-eqz p1, :cond_7

    iget p4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->n:F

    goto :goto_5

    :cond_7
    invoke-direct {p0}, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->getLabelLength()F

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p5

    int-to-float p5, p5

    iget v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->o:F

    mul-float/2addr p5, v0

    cmpl-float p1, p1, p5

    if-lez p1, :cond_8

    move p3, p2

    :cond_8
    if-eqz p3, :cond_9

    iget p4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;->m:F

    :cond_9
    :goto_5
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    invoke-static {p2, p4, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result p2

    div-float/2addr p1, p2

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0}, Landroid/widget/TextView;->getLetterSpacing()F

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " : letterSpacing "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " : width "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_a
    :goto_6
    return-void
.end method
