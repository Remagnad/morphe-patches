.class public Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;
.super Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController$PartialBlurBgHandler;
    }
.end annotation


# static fields
.field private static final BITMAP_SCALE_RATIO:F = 1.0f

.field private static final BLUR_RADIUS:F = 80.0f

.field private static final TAG:Ljava/lang/String; = "Edge.CapturedBlurController"


# instance fields
.field private mBitmap:Landroid/graphics/Bitmap;

.field private final mBlurFilter:Lcom/samsung/android/graphics/SemGfxImageFilter;

.field private mCapture:Landroid/graphics/drawable/BitmapDrawable;

.field private final mCaptureRect:Landroid/graphics/Rect;

.field private final mHandler:Landroid/os/Handler;

.field private final mPartialBlurBgHandler:Landroid/os/Handler;

.field private final mSemWindowManager:Lcom/samsung/android/view/SemWindowManager;

.field private final mSizePoint:Landroid/graphics/Point;

.field private mVisible:Z

.field private final mWindowManager:Landroid/view/WindowManager;

.field private final runnable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mCaptureRect:Landroid/graphics/Rect;

    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mSizePoint:Landroid/graphics/Point;

    new-instance p1, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController$1;

    invoke-direct {p1, p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController$1;-><init>(Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->runnable:Ljava/lang/Runnable;

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mHandler:Landroid/os/Handler;

    new-instance p1, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController$PartialBlurBgHandler;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController$PartialBlurBgHandler;-><init>(Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;I)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mPartialBlurBgHandler:Landroid/os/Handler;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mWindowManager:Landroid/view/WindowManager;

    invoke-static {}, Lcom/samsung/android/view/SemWindowManager;->getInstance()Lcom/samsung/android/view/SemWindowManager;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mSemWindowManager:Lcom/samsung/android/view/SemWindowManager;

    new-instance p1, Lcom/samsung/android/graphics/SemGfxImageFilter;

    invoke-direct {p1}, Lcom/samsung/android/graphics/SemGfxImageFilter;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBlurFilter:Lcom/samsung/android/graphics/SemGfxImageFilter;

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->updateBlurRadius()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->updateScreenSize()V

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mVisible:Z

    return-void
.end method

.method public static bridge synthetic a(Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mVisible:Z

    return p0
.end method

.method public static bridge synthetic b(Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;IIII)Landroid/graphics/drawable/BitmapDrawable;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->createPanelBlurBG(IIII)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic c(Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;)Lcom/samsung/android/graphics/SemGfxImageFilter;
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->getBlurFilter()Lcom/samsung/android/graphics/SemGfxImageFilter;

    move-result-object p0

    return-object p0
.end method

.method private checkValidBitmapSize(Landroid/graphics/Bitmap;IIII)Z
    .locals 1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    add-int v0, p2, p4

    if-lt p0, v0, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    add-int p1, p3, p5

    if-lt p0, p1, :cond_0

    if-ltz p2, :cond_0

    if-ltz p3, :cond_0

    if-ltz p4, :cond_0

    if-ltz p5, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private createPanelBlurBG(IIII)Landroid/graphics/drawable/BitmapDrawable;
    .locals 7

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    const-string v6, "Edge.CapturedBlurController"

    if-nez v1, :cond_0

    const-string p0, "bitmap is null"

    invoke-static {v6, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    :cond_0
    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr p1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr p1, v2

    float-to-int p1, p1

    int-to-float p2, p2

    div-float/2addr p2, v0

    add-float/2addr p2, v2

    float-to-int p2, p2

    int-to-float p3, p3

    div-float/2addr p3, v0

    add-float/2addr p3, v2

    float-to-int p3, p3

    int-to-float p4, p4

    div-float/2addr p4, v0

    add-float/2addr p4, v2

    float-to-int p4, p4

    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->checkValidBitmapSize(Landroid/graphics/Bitmap;IIII)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wrong bitmap size "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0, p2, v1, p3, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p1, p2, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object p1

    :cond_1
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    invoke-static {p0, p1, p2, p3, p4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public static bridge synthetic d(Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->updateBackground()V

    return-void
.end method

.method private getBlurFilter()Lcom/samsung/android/graphics/SemGfxImageFilter;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBlurFilter:Lcom/samsung/android/graphics/SemGfxImageFilter;

    return-object p0
.end method

.method private getDegreesForRotation(I)F
    .locals 0

    const/4 p0, 0x1

    if-eq p1, p0, :cond_2

    const/4 p0, 0x2

    if-eq p1, p0, :cond_1

    const/4 p0, 0x3

    if-eq p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/high16 p0, 0x42b40000    # 90.0f

    return p0

    :cond_1
    const/high16 p0, 0x43340000    # 180.0f

    return p0

    :cond_2
    const/high16 p0, 0x43870000    # 270.0f

    return p0
.end method

.method private isKeyguardLocked()Z
    .locals 1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    const-string v0, "keyguard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p0

    return p0
.end method

.method private rotateBitmap(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .locals 7

    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v5, p2}, Landroid/graphics/Matrix;->postRotate(F)Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    move-object v0, p1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private takeScreenShot()V
    .locals 20

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getDisplayId()I

    move-result v1

    invoke-direct/range {p0 .. p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->isKeyguardLocked()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lzn/a;->D()Lfk/a;

    move-result-object v2

    iget v2, v2, Lfk/a;->e:I

    goto :goto_0

    :cond_0
    const/16 v2, 0x7d0

    :goto_0
    sget-object v3, Lzn/a;->w:Lbk/a;

    if-nez v3, :cond_1

    new-instance v3, Lbk/a;

    const/16 v4, 0x10

    invoke-direct {v3, v4}, Lbk/a;-><init>(I)V

    sput-object v3, Lzn/a;->w:Lbk/a;

    :cond_1
    sget-object v3, Lzn/a;->w:Lbk/a;

    iget-object v4, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mSemWindowManager:Lcom/samsung/android/view/SemWindowManager;

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mCaptureRect:Landroid/graphics/Rect;

    iget-object v6, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mSizePoint:Landroid/graphics/Point;

    iget v7, v6, Landroid/graphics/Point;->x:I

    iget v6, v6, Landroid/graphics/Point;->y:I

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v8, 0x9

    new-array v9, v8, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x0

    aput-object v10, v9, v11

    const/4 v12, 0x1

    aput-object v10, v9, v12

    sget-object v13, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v14, 0x2

    aput-object v13, v9, v14

    const/4 v15, 0x3

    const-class v16, Landroid/graphics/Rect;

    aput-object v16, v9, v15

    const/16 v16, 0x4

    aput-object v10, v9, v16

    const/16 v17, 0x5

    aput-object v10, v9, v17

    const/16 v18, 0x6

    aput-object v13, v9, v18

    const/16 v19, 0x7

    aput-object v10, v9, v19

    const/16 v10, 0x8

    aput-object v13, v9, v10

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v12

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v1, v8, v14

    aput-object v5, v8, v15

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v16

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v17

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v1, v8, v18

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v8, v19

    aput-object v1, v8, v10

    const-string v1, "screenshot"

    invoke-virtual {v3, v4, v1, v9, v8}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    iput-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v1, :cond_2

    const-string v0, "Edge.CapturedBlurController"

    const-string v1, "bitmap is null"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    if-ne v1, v14, :cond_3

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->getDegreesForRotation(I)F

    move-result v1

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2, v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->rotateBitmap(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    :cond_3
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mCapture:Landroid/graphics/drawable/BitmapDrawable;

    return-void
.end method

.method private updateBackground()V
    .locals 2

    const-string v0, "Edge.CapturedBlurController"

    const-string v1, "updateBackground"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->takeScreenShot()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lwk/i;->w(Z)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lwk/i;->w(Z)V

    return-void
.end method

.method private updateBlurRadius()V
    .locals 1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBlurFilter:Lcom/samsung/android/graphics/SemGfxImageFilter;

    const/high16 v0, 0x42a00000    # 80.0f

    invoke-virtual {p0, v0}, Lcom/samsung/android/graphics/SemGfxImageFilter;->setBlurRadius(F)V

    return-void
.end method

.method private updateScreenSize()V
    .locals 4

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    const/high16 v3, 0x3f800000    # 1.0f

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mSizePoint:Landroid/graphics/Point;

    iget v2, v0, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    div-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    div-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, v1, Landroid/graphics/Point;->y:I

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mSizePoint:Landroid/graphics/Point;

    iget v2, v0, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    div-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    div-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, v1, Landroid/graphics/Point;->y:I

    :goto_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mCaptureRect:Landroid/graphics/Rect;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public getDimAmount()F
    .locals 0

    const p0, 0x3f19999a    # 0.6f

    return p0
.end method

.method public getDimColor(Landroid/content/Context;)I
    .locals 1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f06007b

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getProgressDim(F)I
    .locals 0

    invoke-super {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->getProgressDim(F)I

    move-result p0

    return p0
.end method

.method public initPartialBlurView(Lcl/d;)V
    .locals 0

    return-void
.end method

.method public onConfigurationChanged()V
    .locals 2

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->updateScreenSize()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mVisible:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->runnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public bridge synthetic onNightModeChanged()V
    .locals 0

    invoke-super {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->onNightModeChanged()V

    return-void
.end method

.method public removeFullBlurBg(Landroid/view/View;)V
    .locals 0

    const/4 p0, 0x0

    invoke-static {p1, p0}, Lhi/a;->V0(Landroid/view/View;Lcom/samsung/android/graphics/SemGfxImageFilter;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p0, 0x8

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setFullBlurAlpha(Landroid/view/View;Landroid/view/View;F)V
    .locals 1

    invoke-virtual {p1, p3}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0, p3}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->getProgressDim(F)I

    move-result p1

    iget p3, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mDimColor:I

    invoke-static {p3}, Landroid/graphics/Color;->red(I)I

    move-result p3

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mDimColor:I

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mDimColor:I

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, p3, v0, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public setFullBlurBg(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBlurFilter:Lcom/samsung/android/graphics/SemGfxImageFilter;

    invoke-static {p1, v0}, Lhi/a;->V0(Landroid/view/View;Lcom/samsung/android/graphics/SemGfxImageFilter;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mCapture:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setPartialBlurAlpha(Lcl/d;F)V
    .locals 0

    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public setPartialBlurBg(Lcl/d;Z)V
    .locals 4

    invoke-virtual {p1}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v0

    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const-string v2, " already has blur bg"

    const-string v3, "Edge.CapturedBlurController"

    if-nez v1, :cond_1

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mPartialBlurBgHandler:Landroid/os/Handler;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcl/d;->getLabel()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mPartialBlurBgHandler:Landroid/os/Handler;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p2

    iput-object p1, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mPartialBlurBgHandler:Landroid/os/Handler;

    invoke-virtual {p0, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_3

    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mPartialBlurBgHandler:Landroid/os/Handler;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "removeMessages "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcl/d;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mPartialBlurBgHandler:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_2
    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/view/View;->semSetGfxImageFilter(Lcom/samsung/android/graphics/SemGfxImageFilter;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public updateBlurBackground(Landroid/view/View;Landroid/view/View;Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateBlurBackground: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mVisible:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.CapturedBlurController"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mVisible:Z

    if-ne v0, p3, :cond_0

    return-void

    :cond_0
    if-eqz p3, :cond_2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mCapture:Landroid/graphics/drawable/BitmapDrawable;

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->takeScreenShot()V

    :cond_1
    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->removeFullBlurBg(Landroid/view/View;)V

    const/16 p1, 0x8

    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mCapture:Landroid/graphics/drawable/BitmapDrawable;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mBitmap:Landroid/graphics/Bitmap;

    :goto_0
    iput-boolean p3, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->mVisible:Z

    return-void
.end method
