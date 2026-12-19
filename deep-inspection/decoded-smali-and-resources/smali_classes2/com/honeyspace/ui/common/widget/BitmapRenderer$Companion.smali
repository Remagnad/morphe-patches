.class public final Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/widget/BitmapRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;

.field private static final USE_HARDWARE_BITMAP:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;->$$INSTANCE:Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;->USE_HARDWARE_BITMAP:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final createSoftwareBitmap(IILcom/honeyspace/ui/common/widget/BitmapRenderer;)Landroid/graphics/Bitmap;
    .locals 0

    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-interface {p3, p1}, Lcom/honeyspace/ui/common/widget/BitmapRenderer;->draw(Landroid/graphics/Canvas;)V

    const-string p1, "result"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public final createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    .locals 8

    const-string v0, "source"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v0, v1, :cond_0

    new-instance v0, Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion$createBitmap$1;

    move-object v2, v0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion$createBitmap$1;-><init>(Landroid/graphics/Bitmap;IIII)V

    invoke-virtual {p0, p4, p5, v0}, Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;->createHardwareBitmap(IILcom/honeyspace/ui/common/widget/BitmapRenderer;)Landroid/graphics/Bitmap;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p1, p2, p3, p4, p5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    const-string p1, "{\n                Bitmap\u2026th, height)\n            }"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    return-object p0
.end method

.method public final createHardwareBitmap(IILcom/honeyspace/ui/common/widget/BitmapRenderer;)Landroid/graphics/Bitmap;
    .locals 1

    const-string v0, "renderer"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-boolean v0, Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;->USE_HARDWARE_BITMAP:Z

    if-nez v0, :cond_0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/widget/BitmapRenderer$Companion;->createSoftwareBitmap(IILcom/honeyspace/ui/common/widget/BitmapRenderer;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Landroid/graphics/Picture;

    invoke-direct {p0}, Landroid/graphics/Picture;-><init>()V

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Picture;->beginRecording(II)Landroid/graphics/Canvas;

    move-result-object p1

    invoke-interface {p3, p1}, Lcom/honeyspace/ui/common/widget/BitmapRenderer;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/graphics/Picture;->endRecording()V

    invoke-static {p0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Picture;)Landroid/graphics/Bitmap;

    move-result-object p0

    const-string p1, "createBitmap(picture)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
