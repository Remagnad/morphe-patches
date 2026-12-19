.class public final Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderLabelContainer;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;Z)Landroid/text/SpannableString;
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0603f1

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    new-instance v3, Landroid/text/SpannableString;

    invoke-direct {v3, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    const-string v5, "this as java.lang.String).toCharArray()"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1, v4}, Landroid/text/TextUtils;->semGetPrefixCharForSpan(Landroid/text/TextPaint;Ljava/lang/CharSequence;[C)[C

    move-result-object v4

    if-eqz v4, :cond_0

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v4}, Ljava/lang/String;-><init>([C)V

    goto :goto_0

    :cond_0
    move-object/from16 v6, p3

    :goto_0
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v7, 0x0

    move v8, v7

    :cond_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    const-string v10, "getDefault()"

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string v11, "this as java.lang.String).toLowerCase(locale)"

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    invoke-static {v12, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v13, 0x6

    invoke-static {v9, v12, v7, v7, v13}, Ldn/n;->q0(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v9

    const/4 v12, 0x1

    const/4 v14, -0x1

    if-le v9, v14, :cond_2

    :try_start_0
    new-instance v15, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v15, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    add-int v14, v9, v8

    add-int v16, v9, v4

    add-int v13, v16, v8

    invoke-virtual {v3, v15, v14, v13, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v15, Landroid/text/style/StyleSpan;

    invoke-direct {v15, v12}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v3, v15, v14, v13, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    add-int/2addr v9, v8

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v13

    if-ge v9, v13, :cond_2

    new-instance v13, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v13, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v14

    invoke-virtual {v3, v13, v9, v14, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v13, Landroid/text/style/StyleSpan;

    invoke-direct {v13, v12}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v14

    invoke-virtual {v3, v13, v9, v14, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_2
    :goto_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, ","

    const/4 v11, 0x6

    invoke-static {v9, v10, v7, v7, v11}, Ldn/n;->q0(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_4

    add-int/lit8 v4, v9, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "this as java.lang.String).substring(startIndex)"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    add-int/2addr v8, v9

    add-int/2addr v8, v12

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1, v4}, Landroid/text/TextUtils;->semGetPrefixCharForSpan(Landroid/text/TextPaint;Ljava/lang/CharSequence;[C)[C

    move-result-object v4

    if-eqz v4, :cond_3

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v4}, Ljava/lang/String;-><init>([C)V

    goto :goto_2

    :cond_3
    move-object/from16 v6, p3

    :goto_2
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v4

    :cond_4
    if-eqz p4, :cond_5

    const/4 v10, -0x1

    if-ne v9, v10, :cond_1

    :cond_5
    return-object v3
.end method
