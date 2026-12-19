.class public abstract Lfm/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lnn/t;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lnn/s;

    invoke-direct {v0}, Lnn/s;-><init>()V

    new-instance v1, Lnn/t;

    invoke-direct {v1, v0}, Lnn/t;-><init>(Lnn/s;)V

    sput-object v1, Lfm/g;->a:Lnn/t;

    return-void
.end method

.method public static a(Landroid/content/Context;)Landroid/app/Dialog;
    .locals 4

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x1010308

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    new-instance v1, Landroid/view/ContextThemeWrapper;

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-direct {v1, p0, v0}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    new-instance p0, Landroid/view/ContextThemeWrapper;

    const v0, 0x7f140166

    invoke-direct {p0, v1, v0}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    new-instance v0, Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    sget-object v1, Ln0/g;->a:Ljava/lang/Object;

    const v1, 0x7f0800bf

    invoke-static {p0, v1}, Lo0/b;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method public static b(Landroid/view/View;Landroid/os/Bundle;Landroidx/activity/e;)V
    .locals 4

    const-string v0, "link"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lfm/j;

    if-nez p1, :cond_0

    goto/16 :goto_0

    :cond_0
    const v0, 0x7f0a00e5

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v1, p1, Lfm/j;->k:Ljava/lang/String;

    invoke-static {v0, v1}, Lfm/g;->e(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_1
    const v0, 0x7f0a00e4

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    iget-object v1, p1, Lfm/j;->l:Ljava/lang/String;

    const v2, 0x7f07009c

    invoke-static {v0, v1, v2}, Lfm/g;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    :cond_2
    const v0, 0x7f0a00ec

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_3

    iget-object v1, p1, Lfm/j;->h:Ljava/lang/String;

    invoke-static {v0, v1}, Lfm/g;->e(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_3
    const v0, 0x7f0a00e9

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_4

    iget-object v1, p1, Lfm/j;->i:Ljava/lang/String;

    invoke-static {v0, v1}, Lfm/g;->e(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_4
    const v0, 0x7f0a00ea

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_5

    iget-object v1, p1, Lfm/j;->x:Ljava/lang/String;

    invoke-static {v0, v1}, Lfm/g;->e(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_5
    const v0, 0x7f0a00eb

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    iget-object v1, p1, Lfm/j;->j:Ljava/lang/String;

    if-eqz v1, :cond_6

    iget-object v2, p1, Lfm/j;->l:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "=s90"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_6
    const v2, 0x7f0700a8

    invoke-static {v0, v1, v2}, Lfm/g;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    :cond_7
    const v0, 0x7f0a00e6

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    if-eqz v0, :cond_9

    new-instance v1, Lfm/c;

    invoke-direct {v1, p1, p0, p2}, Lfm/c;-><init>(Lfm/j;Landroid/view/View;Landroidx/activity/e;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0a00e8

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_8

    new-instance p1, Lf/f;

    const/16 v0, 0xa

    invoke-direct {p1, v0, p2}, Lf/f;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_8
    :goto_0
    return-void

    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Call to action button is missing!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static c(Landroid/content/res/Resources;IF)I
    .locals 2

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p0, p0

    mul-float/2addr p2, p0

    float-to-int p0, p2

    const/high16 p2, -0x80000000

    const/high16 v1, 0x40000000    # 2.0f

    if-ne p1, p2, :cond_0

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_0

    :cond_0
    if-ne p1, v1, :cond_1

    goto :goto_0

    :cond_1
    move v0, p0

    :goto_0
    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    return p0
.end method

.method public static d(Landroid/widget/ImageView;Ljava/lang/String;I)V
    .locals 11

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-instance v2, Lp3/f;

    invoke-direct {v2, v0}, Lp3/f;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lp3/f;->setArrowEnabled(Z)V

    const v4, 0x7f0700aa

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    iget-object v5, v2, Lp3/f;->e:Lp3/e;

    iput v4, v5, Lp3/e;->h:F

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    const v4, 0x7f0700ab

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8}, Landroid/graphics/Paint;-><init>()V

    sget-object v9, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    new-array v4, v9, [I

    sget-object v6, Ln0/g;->a:Ljava/lang/Object;

    const v6, 0x7f060054

    invoke-static {v0, v6}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result v0

    aput v0, v4, v3

    iput-object v4, v5, Lp3/e;->f:[I

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    invoke-virtual {v2}, Lp3/f;->start()V

    invoke-virtual {p0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    new-instance v2, Landroidx/appcompat/widget/v4;

    invoke-direct {v2}, Landroidx/appcompat/widget/v4;-><init>()V

    invoke-virtual {v2, v0, p1}, Landroidx/appcompat/widget/v4;->e(Lnn/p;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroidx/appcompat/widget/v4;->a()Lnn/p;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    if-nez v0, :cond_1

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    :cond_1
    new-instance p1, Lw8/h;

    invoke-direct {p1}, Lw8/h;-><init>()V

    invoke-virtual {p1, v0}, Lw8/h;->i(Lnn/p;)V

    invoke-virtual {p1}, Lw8/h;->a()Lnn/y;

    move-result-object p1

    sget-object v0, Lfm/g;->a:Lnn/t;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, p1, v3}, Lnn/x;->e(Lnn/t;Lnn/y;Z)Lnn/x;

    move-result-object p1

    new-instance v0, Lfm/e;

    invoke-direct {v0, p0, p2, v1}, Lfm/e;-><init>(Landroid/widget/ImageView;ILandroid/content/res/Resources;)V

    invoke-virtual {p1, v0}, Lnn/x;->b(Lnn/e;)V

    :goto_1
    return-void
.end method

.method public static e(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
