.class public final Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ImageUriTransformer;
.super Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/BitmapTransformer;
.source "SourceFile"


# instance fields
.field private final TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/BitmapTransformer;-><init>()V

    const-string v0, "ImageUriTransformer"

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ImageUriTransformer;->TAG:Ljava/lang/String;

    return-void
.end method

.method public static synthetic a(Landroid/graphics/Rect;IILandroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ImageUriTransformer;->getBitmapByDecoder$lambda$4(Landroid/graphics/Rect;IILandroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V

    return-void
.end method

.method private final getBitmapByDecoder(Landroid/content/Context;Landroid/net/Uri;IILandroid/graphics/Rect;)Landroid/graphics/Bitmap;
    .locals 1

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;

    const/4 v0, 0x0

    invoke-direct {p2, p5, p3, p4, v0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;-><init>(Landroid/graphics/Rect;III)V

    invoke-static {p1, p2}, Landroid/graphics/ImageDecoder;->decodeDrawable(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const-string p2, "decodeDrawable(\n        \u2026OR_SOFTWARE\n            }"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p2, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz p2, :cond_0

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ImageUriTransformer;->getTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "getBitmapByDecoder: crop error"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static final getBitmapByDecoder$lambda$4(Landroid/graphics/Rect;IILandroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 1

    const-string v0, "decoder"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "<anonymous parameter 1>"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "<anonymous parameter 2>"

    invoke-static {p5, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    invoke-virtual {p3, p0}, Landroid/graphics/ImageDecoder;->setCrop(Landroid/graphics/Rect;)V

    goto :goto_0

    :cond_0
    if-lez p1, :cond_1

    if-lez p2, :cond_1

    invoke-virtual {p3, p1, p2}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    :cond_1
    :goto_0
    const/4 p0, 0x1

    invoke-virtual {p3, p0}, Landroid/graphics/ImageDecoder;->setAllocator(I)V

    return-void
.end method

.method private final getCroppedBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-le v0, p0, :cond_1

    if-le p0, p2, :cond_0

    goto :goto_1

    :cond_0
    move p2, p0

    goto :goto_1

    :cond_1
    if-le v0, p3, :cond_2

    goto :goto_0

    :cond_2
    move p3, v0

    :goto_0
    move p2, p3

    :goto_1
    shr-int/lit8 p0, p0, 0x1

    shr-int/lit8 p3, p2, 0x1

    sub-int/2addr p0, p3

    shr-int/lit8 v0, v0, 0x1

    sub-int/2addr v0, p3

    invoke-static {p1, p0, v0, p2, p2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    const-string p2, "createBitmap(\n          \u2026    pivotOffset\n        )"

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    return-object p0
.end method


# virtual methods
.method public getTAG()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ImageUriTransformer;->TAG:Ljava/lang/String;

    return-object p0
.end method

.method public transformerBitmap(Landroid/content/Context;Landroid/net/Uri;IILandroid/graphics/Rect;)Landroid/graphics/Bitmap;
    .locals 6

    const-string v0, "ImageUriTransformer"

    const-string v1, "context"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "uri"

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_0

    const/4 v4, 0x1

    :try_start_1
    iput-boolean v4, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {v3, v2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v3, v2}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception v4

    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v3, v4}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    const-string v3, "transformerBitmap: decode error"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-gt v3, p3, :cond_1

    iget v4, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-le v4, p4, :cond_2

    :cond_1
    iget v4, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-virtual {p0, v3, v4, p3, p4}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/BitmapTransformer;->calculateInSampleSize(IIII)I

    move-result v3

    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    :cond_2
    :try_start_5
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    if-eqz v3, :cond_5

    const/4 v4, 0x0

    :try_start_6
    iput-boolean v4, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {v3, v2, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_3

    if-eqz p5, :cond_3

    invoke-virtual {p5}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {p5}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-direct {p0, v1, v4, v5}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ImageUriTransformer;->getCroppedBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v1

    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/BitmapTransformer;->getOrientation(Landroid/content/Context;Landroid/net/Uri;)I

    move-result v4

    invoke-virtual {p0, v1, v4}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/BitmapTransformer;->setRotation(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :cond_4
    :try_start_7
    invoke-static {v3, v2}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    return-object v1

    :catchall_2
    move-exception v1

    :try_start_8
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v4

    :try_start_9
    invoke-static {v3, v1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    :catch_1
    const-string v1, "transformerBitmap: transform error"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    invoke-direct/range {p0 .. p5}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ImageUriTransformer;->getBitmapByDecoder(Landroid/content/Context;Landroid/net/Uri;IILandroid/graphics/Rect;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_6

    return-object p0

    :cond_6
    :try_start_a
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2

    if-eqz p0, :cond_8

    :try_start_b
    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    instance-of p2, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz p2, :cond_7

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :try_start_c
    invoke-static {p0, v2}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object p1

    :cond_7
    invoke-static {p0, v2}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2

    goto :goto_1

    :catchall_4
    move-exception p1

    :try_start_d
    throw p1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :catchall_5
    move-exception p2

    :try_start_e
    invoke-static {p0, p1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_2

    :catch_2
    const-string p0, "transformerBitmap: create error"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_1
    return-object v2
.end method
