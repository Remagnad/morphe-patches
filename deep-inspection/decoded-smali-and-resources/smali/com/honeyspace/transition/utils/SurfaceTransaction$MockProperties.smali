.class public final Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;
.super Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/utils/SurfaceTransaction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "MockProperties"
.end annotation


# instance fields
.field private alpha:F

.field private cornerRadius:F

.field private matrix:Landroid/graphics/Matrix;

.field private shadowRadius:F

.field final synthetic this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

.field private windowCrop:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/utils/SurfaceTransaction;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->this$0:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;-><init>(Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/view/SurfaceControl;)V

    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->alpha:F

    return-void
.end method


# virtual methods
.method public final getAlpha()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->alpha:F

    return p0
.end method

.method public final getCornerRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->cornerRadius:F

    return p0
.end method

.method public final getMatrix()Landroid/graphics/Matrix;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->matrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method public final getShadowRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->shadowRadius:F

    return p0
.end method

.method public final getWindowCrop()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->windowCrop:Landroid/graphics/Rect;

    return-object p0
.end method

.method public setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 0

    .line 2
    iput p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->alpha:F

    return-object p0
.end method

.method public final setAlpha(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->alpha:F

    return-void
.end method

.method public setCornerRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 0

    .line 2
    iput p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->cornerRadius:F

    return-object p0
.end method

.method public final setCornerRadius(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->cornerRadius:F

    return-void
.end method

.method public setLayer(I)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 0

    return-object p0
.end method

.method public setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->matrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method public final setMatrix(Landroid/graphics/Matrix;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->matrix:Landroid/graphics/Matrix;

    return-void
.end method

.method public setShadowRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 0

    .line 2
    iput p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->shadowRadius:F

    return-object p0
.end method

.method public final setShadowRadius(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->shadowRadius:F

    return-void
.end method

.method public setWindowCrop(Landroid/graphics/Rect;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->windowCrop:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final setWindowCrop(Landroid/graphics/Rect;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;->windowCrop:Landroid/graphics/Rect;

    return-void
.end method
