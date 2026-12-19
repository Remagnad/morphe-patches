.class public final Lcom/honeyspace/transition/floating/IconShape$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/floating/IconShape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/transition/floating/IconShape$Companion;-><init>()V

    return-void
.end method

.method private final getShapeDefinition(Ljava/lang/String;F)Lcom/honeyspace/transition/floating/IconShape;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    sparse-switch p0, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string p0, "Circle"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Lcom/honeyspace/transition/floating/IconShape$Circle;

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/IconShape$Circle;-><init>()V

    goto :goto_0

    :sswitch_1
    const-string p0, "RoundedSquare"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Lcom/honeyspace/transition/floating/IconShape$RoundedSquare;

    invoke-direct {p0, p2}, Lcom/honeyspace/transition/floating/IconShape$RoundedSquare;-><init>(F)V

    goto :goto_0

    :sswitch_2
    const-string p0, "Squircle"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Lcom/honeyspace/transition/floating/IconShape$Squircle;

    invoke-direct {p0, p2}, Lcom/honeyspace/transition/floating/IconShape$Squircle;-><init>(F)V

    goto :goto_0

    :sswitch_3
    const-string p0, "TearDrop"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Lcom/honeyspace/transition/floating/IconShape$TearDrop;

    invoke-direct {p0, p2}, Lcom/honeyspace/transition/floating/IconShape$TearDrop;-><init>(F)V

    :goto_0
    return-object p0

    :cond_0
    :goto_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid shape type: "

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :sswitch_data_0
    .sparse-switch
        -0x5f5ab76f -> :sswitch_3
        -0x2aba5404 -> :sswitch_2
        -0x1b5a6df6 -> :sswitch_1
        0x7851a8f0 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public final getNormalizationScale()F
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/floating/IconShape;->access$getNormalizationScale$cp()F

    move-result p0

    return p0
.end method

.method public final getShape()Lcom/honeyspace/transition/floating/IconShape;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/floating/IconShape;->access$getShape$cp()Lcom/honeyspace/transition/floating/IconShape;

    move-result-object p0

    return-object p0
.end method

.method public final init(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/floating/IconShape$Companion;->pickBestShape(Landroid/content/Context;)V

    return-void
.end method

.method public final pickBestShape(Landroid/content/Context;)V
    .locals 6

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Landroid/graphics/Region;

    const/4 p1, 0x0

    const/16 v0, 0xc8

    invoke-direct {p0, p1, p1, v0, v0}, Landroid/graphics/Region;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Region;

    invoke-direct {v1}, Landroid/graphics/Region;-><init>()V

    new-instance v2, Landroid/graphics/drawable/AdaptiveIconDrawable;

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v4, -0x1000000

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v5, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-direct {v2, v3, v5}, Landroid/graphics/drawable/AdaptiveIconDrawable;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, p1, p1, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v2}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getIconMask()Landroid/graphics/Path;

    move-result-object p1

    invoke-virtual {v1, p1, p0}, Landroid/graphics/Region;->setPath(Landroid/graphics/Path;Landroid/graphics/Region;)Z

    sget-object p0, Lcom/honeyspace/transition/floating/IconNormalizer;->Companion:Lcom/honeyspace/transition/floating/IconNormalizer$Companion;

    const/4 p1, 0x0

    invoke-virtual {p0, v2, v0, p1}, Lcom/honeyspace/transition/floating/IconNormalizer$Companion;->normalizeAdaptiveIcon(Landroid/graphics/drawable/Drawable;ILandroid/graphics/RectF;)F

    move-result p0

    invoke-static {p0}, Lcom/honeyspace/transition/floating/IconShape;->access$setNormalizationScale$cp(F)V

    return-void
.end method
