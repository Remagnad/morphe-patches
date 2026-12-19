.class public Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;
.super Landroid/widget/TextView;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:I

.field public i:Ljava/lang/String;

.field public j:Z

.field public k:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string v1, "ContrastTextView"

    iput-object v1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->e:Ljava/lang/String;

    const/16 v1, 0xc8

    iput v1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->h:I

    const-string v1, ""

    iput-object v1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->i:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->j:Z

    sget-object v1, Lb9/c;->a:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const-string p2, "context.obtainStyledAttr\u2026yleable.ContrastTextView)"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->k:I

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public final getContrastWord()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->i:Ljava/lang/String;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->j:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->k:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->i:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_9

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_9

    new-instance v3, Landroid/text/SpannableString;

    invoke-direct {v3, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v4

    const-class v5, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v3, v2, v4, v5}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v4

    const-string v5, "spannable.getSpans(0, sp\u2026undColorSpan::class.java)"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, [Landroid/text/style/ForegroundColorSpan;

    array-length v5, v4

    move v6, v2

    :goto_1
    if-ge v6, v5, :cond_1

    aget-object v7, v4, v6

    invoke-virtual {v3, v7}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "this.context"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    const-string v4, "context.resources.config\u2026n.locales.get(0).language"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "ar"

    invoke-static {v3, v4}, Ldn/n;->F0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "as"

    invoke-static {v3, v4}, Ldn/n;->F0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "bn"

    invoke-static {v3, v4}, Ldn/n;->F0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    move v3, v2

    :goto_2
    if-eqz v3, :cond_9

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->i:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_9

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_9

    iget v4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->k:I

    if-nez v4, :cond_3

    goto/16 :goto_5

    :cond_3
    const-string v4, "\ufeff"

    const-string v5, ""

    invoke-static {v0, v4, v5}, Ldn/n;->y0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Landroid/text/SpannableString;

    invoke-direct {v4, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance v5, Ljava/util/StringTokenizer;

    const-string v6, " "

    invoke-direct {v5, v3, v6}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_3
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v3

    const-string v6, "stringTokenizer.nextToken()"

    invoke-static {v3, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v0

    move v7, v2

    :cond_5
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v8

    const-string v9, "paint"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v9

    const-string v10, "this as java.lang.String).toCharArray()"

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8, v6, v9}, Lhi/a;->K0(Landroid/text/TextPaint;Ljava/lang/String;[C)[C

    move-result-object v8

    if-eqz v8, :cond_6

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v8}, Ljava/lang/String;-><init>([C)V

    :cond_6
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-ne v11, v12, :cond_7

    sget-object v11, Lcom/honeyspace/ui/common/iconview/LanguagePatternUtils;->INSTANCE:Lcom/honeyspace/ui/common/iconview/LanguagePatternUtils;

    invoke-virtual {v3, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v9, v8}, Lcom/honeyspace/ui/common/iconview/LanguagePatternUtils;->getMatchedStringOffset(Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    goto :goto_4

    :cond_7
    const/4 v8, 0x6

    invoke-static {v6, v3, v2, v2, v8}, Ldn/n;->q0(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v8

    :goto_4
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v9, v8

    if-ltz v8, :cond_4

    new-instance v10, Landroid/text/style/ForegroundColorSpan;

    iget v11, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->k:I

    invoke-direct {v10, v11}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    add-int/2addr v8, v7

    add-int/2addr v7, v9

    const/16 v11, 0x21

    invoke-virtual {v4, v10, v8, v7, v11}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v10, Landroid/text/style/StyleSpan;

    invoke-direct {v10, v1}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v4, v10, v8, v7, v11}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    invoke-virtual {v6, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    const-string v8, "this as java.lang.String).substring(startIndex)"

    invoke-static {v6, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v3, v1}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-eqz v8, :cond_4

    iget v8, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->h:I

    if-lt v7, v8, :cond_5

    goto/16 :goto_3

    :cond_8
    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_9
    :goto_5
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    iput-boolean v2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->j:Z

    return-void
.end method

.method public final setContrastColor(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->k:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->j:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setContrastWord(Ljava/lang/String;)V
    .locals 1

    const-string v0, "word"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->i:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->j:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
