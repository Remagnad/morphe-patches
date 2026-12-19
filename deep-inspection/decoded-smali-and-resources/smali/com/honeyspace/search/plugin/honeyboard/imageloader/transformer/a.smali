.class public final synthetic Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/graphics/Rect;

.field public final synthetic c:I

.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Landroid/graphics/Rect;III)V
    .locals 0

    iput p4, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;->a:I

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;->b:Landroid/graphics/Rect;

    iput p2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;->c:I

    iput p3, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onHeaderDecoded(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 7

    iget v0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;->a:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;->b:Landroid/graphics/Rect;

    iget v2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;->c:I

    iget v3, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;->d:I

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ImageUriTransformer;->a(Landroid/graphics/Rect;IILandroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V

    return-void

    :goto_0
    iget-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;->b:Landroid/graphics/Rect;

    if-eqz p2, :cond_0

    invoke-virtual {p1, p2}, Landroid/graphics/ImageDecoder;->setCrop(Landroid/graphics/Rect;)V

    goto :goto_1

    :cond_0
    iget p2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;->c:I

    if-lez p2, :cond_1

    iget p0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/a;->d:I

    if-lez p0, :cond_1

    invoke-virtual {p1, p2, p0}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    :cond_1
    :goto_1
    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Landroid/graphics/ImageDecoder;->setAllocator(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
