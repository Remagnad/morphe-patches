.class public final Lhf/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/widget/BitmapRenderer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

.field public final synthetic d:Landroid/appwidget/AppWidgetProviderInfo;

.field public final synthetic e:I

.field public final synthetic f:I


# direct methods
.method public constructor <init>(IILcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;Landroid/appwidget/AppWidgetProviderInfo;II)V
    .locals 0

    iput p1, p0, Lhf/d;->a:I

    iput p2, p0, Lhf/d;->b:I

    iput-object p3, p0, Lhf/d;->c:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iput-object p4, p0, Lhf/d;->d:Landroid/appwidget/AppWidgetProviderInfo;

    iput p5, p0, Lhf/d;->e:I

    iput p6, p0, Lhf/d;->f:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    iget-object v8, v0, Lhf/d;->d:Landroid/appwidget/AppWidgetProviderInfo;

    new-instance v9, Landroid/graphics/RectF;

    iget v10, v0, Lhf/d;->a:I

    int-to-float v1, v10

    iget v11, v0, Lhf/d;->b:I

    int-to-float v2, v11

    const/4 v3, 0x0

    invoke-direct {v9, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v12, Landroid/graphics/Paint;

    const/4 v13, 0x1

    invoke-direct {v12, v13}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, -0x1

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v14, v0, Lhf/d;->c:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iget-object v1, v14, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070ad6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    if-eqz v7, :cond_0

    invoke-virtual {v7, v9, v1, v1, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_0
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v14, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070b92

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iget v1, v9, Landroid/graphics/RectF;->left:F

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget v15, v0, Lhf/d;->e:I

    int-to-float v3, v15

    div-float v16, v2, v3

    move v6, v13

    :goto_0
    if-ge v6, v15, :cond_2

    add-float v17, v1, v16

    if-eqz v7, :cond_1

    const/4 v3, 0x0

    int-to-float v5, v11

    move-object/from16 v1, p1

    move/from16 v2, v17

    move/from16 v4, v17

    move/from16 v18, v6

    move-object v6, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_1
    move/from16 v18, v6

    :goto_1
    add-int/lit8 v6, v18, 0x1

    move/from16 v1, v17

    goto :goto_0

    :cond_2
    iget v1, v9, Landroid/graphics/RectF;->top:F

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget v6, v0, Lhf/d;->f:I

    int-to-float v0, v6

    div-float v15, v2, v0

    :goto_2
    if-ge v13, v6, :cond_4

    add-float v16, v1, v15

    if-eqz v7, :cond_3

    const/4 v1, 0x0

    int-to-float v3, v10

    move-object/from16 v0, p1

    move/from16 v2, v16

    move/from16 v4, v16

    move-object v5, v12

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_3
    add-int/lit8 v13, v13, 0x1

    move/from16 v1, v16

    goto :goto_2

    :cond_4
    :try_start_0
    iget-object v0, v8, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "provider.packageName"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v14, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    iget v1, v8, Landroid/appwidget/AppWidgetProviderInfo;->icon:I

    const/16 v2, 0x1e0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getDrawableForDensity(IILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v1, v14, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07005a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v3

    cmpl-float v4, v2, v3

    if-lez v4, :cond_5

    move v2, v3

    :cond_5
    cmpl-float v3, v1, v2

    if-lez v3, :cond_6

    move v1, v2

    :cond_6
    float-to-int v1, v1

    sub-int/2addr v10, v1

    div-int/lit8 v10, v10, 0x2

    sub-int/2addr v11, v1

    div-int/lit8 v11, v11, 0x2

    add-int v2, v10, v1

    add-int/2addr v1, v11

    invoke-virtual {v0, v10, v11, v2, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    if-eqz v7, :cond_7

    invoke-virtual {v0, v7}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_7
    :goto_3
    return-void
.end method
