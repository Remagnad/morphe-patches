.class public final Lcom/honeyspace/common/utils/SemBlurInfoWrapper;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final BLUR_MODE_WINDOW:I = 0x0

.field public static final BLUR_MODE_WINDOW_CAPTURED:I = 0x1

.field public static final INSTANCE:Lcom/honeyspace/common/utils/SemBlurInfoWrapper;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;-><init>()V

    sput-object v0, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemBlurInfoWrapper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final setBackgroundColor(Landroid/view/SemBlurInfo$Builder;Ljava/lang/Integer;)Landroid/view/SemBlurInfo$Builder;
    .locals 0

    if-nez p2, :cond_0

    return-object p1

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/SemBlurInfo$Builder;->setBackgroundColor(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object p0

    const-string p1, "setBackgroundColor(backgroundColor)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final setBlurCornerRadius(Landroid/view/SemBlurInfo$Builder;Ljava/lang/Float;)Landroid/view/SemBlurInfo$Builder;
    .locals 0

    if-nez p2, :cond_0

    return-object p1

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/SemBlurInfo$Builder;->setBackgroundCornerRadius(F)Landroid/view/SemBlurInfo$Builder;

    move-result-object p0

    const-string p1, "setBackgroundCornerRadius(cornerRadius)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final setBlurRadius(Landroid/view/SemBlurInfo$Builder;Ljava/lang/Integer;)Landroid/view/SemBlurInfo$Builder;
    .locals 0

    if-nez p2, :cond_0

    return-object p1

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/SemBlurInfo$Builder;->setRadius(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object p0

    const-string p1, "setRadius(radius)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final setCapturedBitmap(Landroid/view/SemBlurInfo$Builder;Landroid/graphics/Bitmap;)Landroid/view/SemBlurInfo$Builder;
    .locals 0

    if-nez p2, :cond_0

    return-object p1

    :cond_0
    invoke-virtual {p1, p2}, Landroid/view/SemBlurInfo$Builder;->setBitmap(Landroid/graphics/Bitmap;)Landroid/view/SemBlurInfo$Builder;

    move-result-object p0

    const-string p1, "setBitmap(wallpaper)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final setEffect(Landroid/view/SemBlurInfo$Builder;Ljava/util/List;)Landroid/view/SemBlurInfo$Builder;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/SemBlurInfo$Builder;",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;)",
            "Landroid/view/SemBlurInfo$Builder;"
        }
    .end annotation

    if-nez p2, :cond_0

    return-object p1

    :cond_0
    const/4 p0, 0x0

    invoke-interface {p2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const/4 p0, 0x1

    invoke-interface {p2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/4 p0, 0x2

    invoke-interface {p2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/4 p0, 0x3

    invoke-interface {p2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v4

    const/4 p0, 0x4

    invoke-interface {p2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v5

    const/4 p0, 0x5

    invoke-interface {p2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v6

    move-object v0, p1

    invoke-virtual/range {v0 .. v6}, Landroid/view/SemBlurInfo$Builder;->setColorCurve(FFFFFF)Landroid/view/SemBlurInfo$Builder;

    move-result-object p0

    const-string p1, "setColorCurve(effect[0],\u20263], effect[4], effect[5])"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static synthetic setSemBlurInfo$default(Lcom/honeyspace/common/utils/SemBlurInfoWrapper;Landroid/view/View;ILjava/lang/Integer;Ljava/lang/Integer;Ljava/util/List;Landroid/graphics/Bitmap;Ljava/lang/Float;ILjava/lang/Object;)V
    .locals 10

    and-int/lit8 v0, p8, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v5, v1

    goto :goto_0

    :cond_0
    move-object v5, p3

    :goto_0
    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_1

    move-object v6, v1

    goto :goto_1

    :cond_1
    move-object v6, p4

    :goto_1
    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_2

    move-object v7, v1

    goto :goto_2

    :cond_2
    move-object v7, p5

    :goto_2
    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_3

    move-object v8, v1

    goto :goto_3

    :cond_3
    move-object/from16 v8, p6

    :goto_3
    and-int/lit8 v0, p8, 0x40

    if-eqz v0, :cond_4

    move-object v9, v1

    goto :goto_4

    :cond_4
    move-object/from16 v9, p7

    :goto_4
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    invoke-virtual/range {v2 .. v9}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->setSemBlurInfo(Landroid/view/View;ILjava/lang/Integer;Ljava/lang/Integer;Ljava/util/List;Landroid/graphics/Bitmap;Ljava/lang/Float;)V

    return-void
.end method


# virtual methods
.method public final clearSemBlurInfo(Landroid/view/View;)V
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/View;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    return-void
.end method

.method public final getBuilder(IILjava/util/List;Landroid/graphics/Bitmap;)Landroid/view/SemBlurInfo$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;",
            "Landroid/graphics/Bitmap;",
            ")",
            "Landroid/view/SemBlurInfo$Builder;"
        }
    .end annotation

    const-string v0, "capturedBitmap"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/view/SemBlurInfo$Builder;

    invoke-direct {v0, p1}, Landroid/view/SemBlurInfo$Builder;-><init>(I)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->setBlurRadius(Landroid/view/SemBlurInfo$Builder;Ljava/lang/Integer;)Landroid/view/SemBlurInfo$Builder;

    move-result-object p1

    invoke-direct {p0, p1, p3}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->setEffect(Landroid/view/SemBlurInfo$Builder;Ljava/util/List;)Landroid/view/SemBlurInfo$Builder;

    move-result-object p1

    invoke-direct {p0, p1, p4}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->setCapturedBitmap(Landroid/view/SemBlurInfo$Builder;Landroid/graphics/Bitmap;)Landroid/view/SemBlurInfo$Builder;

    move-result-object p0

    return-object p0
.end method

.method public final setSemBlurInfo(Landroid/view/View;ILjava/lang/Integer;Ljava/lang/Integer;Ljava/util/List;Landroid/graphics/Bitmap;Ljava/lang/Float;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "I",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;",
            "Landroid/graphics/Bitmap;",
            "Ljava/lang/Float;",
            ")V"
        }
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/view/SemBlurInfo$Builder;

    invoke-direct {v0, p2}, Landroid/view/SemBlurInfo$Builder;-><init>(I)V

    invoke-direct {p0, v0, p3}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->setBlurRadius(Landroid/view/SemBlurInfo$Builder;Ljava/lang/Integer;)Landroid/view/SemBlurInfo$Builder;

    move-result-object p2

    invoke-direct {p0, p2, p4}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->setBackgroundColor(Landroid/view/SemBlurInfo$Builder;Ljava/lang/Integer;)Landroid/view/SemBlurInfo$Builder;

    move-result-object p2

    invoke-direct {p0, p2, p5}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->setEffect(Landroid/view/SemBlurInfo$Builder;Ljava/util/List;)Landroid/view/SemBlurInfo$Builder;

    move-result-object p2

    invoke-direct {p0, p2, p6}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->setCapturedBitmap(Landroid/view/SemBlurInfo$Builder;Landroid/graphics/Bitmap;)Landroid/view/SemBlurInfo$Builder;

    move-result-object p2

    invoke-direct {p0, p2, p7}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->setBlurCornerRadius(Landroid/view/SemBlurInfo$Builder;Ljava/lang/Float;)Landroid/view/SemBlurInfo$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/SemBlurInfo$Builder;->build()Landroid/view/SemBlurInfo;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    return-void
.end method
