.class public final Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/surfaceeffects/ripple/RippleShader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "RippleSize"
.end annotation


# instance fields
.field private currentHeight:F

.field private currentSizeIndex:I

.field private currentWidth:F

.field private final initialSize:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

.field private sizes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/systemui/surfaceeffects/ripple/RippleShader;


# direct methods
.method public constructor <init>(Lcom/android/systemui/surfaceeffects/ripple/RippleShader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->this$0:Lcom/android/systemui/surfaceeffects/ripple/RippleShader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    new-instance p1, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, v0}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;-><init>(FFF)V

    iput-object p1, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->initialSize:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    return-void
.end method

.method public static synthetic getCurrentSizeIndex$annotations()V
    .locals 0

    return-void
.end method

.method public static synthetic getInitialSize$annotations()V
    .locals 0

    return-void
.end method

.method public static synthetic getSizes$annotations()V
    .locals 0

    return-void
.end method

.method private final updateTargetIndex(F)I
    .locals 3

    iget-object v0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_0

    invoke-static {}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader;->access$getTAG$cp()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Did you forget to set the ripple size? Use [setMaxSize] or [setSizeAtProgresses] before playing the animation."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    new-array p1, v1, [Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->initialSize:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    aput-object v1, p1, v0

    invoke-virtual {p0, p1}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->setSizeAtProgresses([Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;)V

    iget p0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentSizeIndex:I

    return p0

    :cond_1
    iget-object v0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    iget v2, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentSizeIndex:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    :goto_0
    invoke-virtual {v0}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;->getT()F

    move-result v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_2

    iget v0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentSizeIndex:I

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentSizeIndex:I

    iget-object v2, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    goto :goto_0

    :cond_2
    iget p0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentSizeIndex:I

    return p0
.end method


# virtual methods
.method public final getCurrentHeight()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentHeight:F

    return p0
.end method

.method public final getCurrentSizeIndex()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentSizeIndex:I

    return p0
.end method

.method public final getCurrentWidth()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentWidth:F

    return p0
.end method

.method public final getInitialSize()Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->initialSize:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    return-object p0
.end method

.method public final getSizes()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    return-object p0
.end method

.method public final setCurrentSizeIndex(I)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentSizeIndex:I

    return-void
.end method

.method public final setMaxSize(FF)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->initialSize:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    aput-object v2, v0, v1

    new-instance v1, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, p1, p2}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;-><init>(FFF)V

    const/4 p1, 0x1

    aput-object v1, v0, p1

    invoke-virtual {p0, v0}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->setSizeAtProgresses([Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;)V

    return-void
.end method

.method public final varargs setSizeAtProgresses([Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;)V
    .locals 1

    const-string v0, "sizes"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentSizeIndex:I

    iget-object v0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    invoke-static {v0, p1}, Lnm/l;->z0(Ljava/util/List;[Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    new-instance p1, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize$setSizeAtProgresses$$inlined$sortBy$1;

    invoke-direct {p1}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize$setSizeAtProgresses$$inlined$sortBy$1;-><init>()V

    invoke-static {p0, p1}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_0
    return-void
.end method

.method public final setSizes(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    return-void
.end method

.method public final update(F)V
    .locals 5

    invoke-direct {p0, p1}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->updateTargetIndex(F)I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    iget-object v2, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->sizes:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;

    sget-object v2, Lcom/android/systemui/surfaceeffects/ripple/RippleShader;->Companion:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$Companion;

    invoke-virtual {v1}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;->getT()F

    move-result v3

    invoke-virtual {v0}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;->getT()F

    move-result v4

    invoke-static {v2, v3, v4, p1}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$Companion;->access$subProgress(Lcom/android/systemui/surfaceeffects/ripple/RippleShader$Companion;FFF)F

    move-result p1

    invoke-virtual {v0}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;->getWidth()F

    move-result v2

    mul-float/2addr v2, p1

    invoke-virtual {v1}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;->getWidth()F

    move-result v3

    add-float/2addr v3, v2

    iput v3, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentWidth:F

    invoke-virtual {v0}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;->getHeight()F

    move-result v0

    mul-float/2addr v0, p1

    invoke-virtual {v1}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$SizeAtProgress;->getHeight()F

    move-result p1

    add-float/2addr p1, v0

    iput p1, p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleSize;->currentHeight:F

    return-void
.end method
