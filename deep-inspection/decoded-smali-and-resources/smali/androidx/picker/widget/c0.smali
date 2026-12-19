.class public final Landroidx/picker/widget/c0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public b:Ljava/lang/Integer;

.field public c:I

.field public final d:[F


# direct methods
.method public constructor <init>(I)V
    .locals 4

    iput p1, p0, Landroidx/picker/widget/c0;->a:I

    const/4 v0, 0x1

    const/4 v1, 0x3

    const/16 v2, 0xff

    const/4 v3, 0x0

    if-eq p1, v0, :cond_0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Landroidx/picker/widget/c0;->b:Ljava/lang/Integer;

    iput v2, p0, Landroidx/picker/widget/c0;->c:I

    new-array p1, v1, [F

    iput-object p1, p0, Landroidx/picker/widget/c0;->d:[F

    return-void

    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Landroidx/picker/widget/c0;->b:Ljava/lang/Integer;

    iput v2, p0, Landroidx/picker/widget/c0;->c:I

    new-array p1, v1, [F

    iput-object p1, p0, Landroidx/picker/widget/c0;->d:[F

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Landroidx/picker/widget/c0;->a:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Landroidx/picker/widget/c0;->b:Ljava/lang/Integer;

    return-object p0

    :goto_0
    iget-object p0, p0, Landroidx/picker/widget/c0;->b:Ljava/lang/Integer;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(I)V
    .locals 2

    iget v0, p0, Landroidx/picker/widget/c0;->a:I

    iget-object v1, p0, Landroidx/picker/widget/c0;->d:[F

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iput p1, p0, Landroidx/picker/widget/c0;->c:I

    invoke-static {p1, v1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/c0;->b:Ljava/lang/Integer;

    return-void

    :goto_0
    iput p1, p0, Landroidx/picker/widget/c0;->c:I

    invoke-static {p1, v1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/c0;->b:Ljava/lang/Integer;

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c(I)V
    .locals 2

    iget v0, p0, Landroidx/picker/widget/c0;->a:I

    iget-object v1, p0, Landroidx/picker/widget/c0;->d:[F

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/c0;->b:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    iput p1, p0, Landroidx/picker/widget/c0;->c:I

    iget-object p0, p0, Landroidx/picker/widget/c0;->b:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    return-void

    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/c0;->b:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    iput p1, p0, Landroidx/picker/widget/c0;->c:I

    iget-object p0, p0, Landroidx/picker/widget/c0;->b:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final d(F)V
    .locals 2

    const/4 v0, 0x2

    iget-object v1, p0, Landroidx/picker/widget/c0;->d:[F

    aput p1, v1, v0

    iget p1, p0, Landroidx/picker/widget/c0;->c:I

    invoke-static {p1, v1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/c0;->b:Ljava/lang/Integer;

    return-void
.end method
