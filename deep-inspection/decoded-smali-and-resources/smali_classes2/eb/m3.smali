.class public final Leb/m3;
.super Ltm/a;
.source "SourceFile"


# static fields
.field public static final s:Leb/m3;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Leb/m3;

    invoke-direct {v0}, Leb/m3;-><init>()V

    sput-object v0, Leb/m3;->s:Leb/m3;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ltm/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final J(Leb/c4;)Lmm/f;
    .locals 5

    invoke-static {p1}, Luh/a;->B(Leb/c4;)I

    move-result p0

    iget-object v0, p1, Leb/c4;->c:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr p0, v1

    iget v1, p1, Leb/c4;->h:I

    if-gtz p0, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v2

    add-int/2addr v2, p0

    iget-object v3, p1, Leb/c4;->b:Landroid/util/Size;

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v4

    if-lt v2, v4, :cond_1

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v2

    add-int/2addr v2, p0

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr p0, v2

    iget-object p1, p1, Leb/c4;->d:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->right:I

    if-nez p1, :cond_1

    sub-int/2addr p0, v1

    :cond_1
    :goto_0
    new-instance p1, Lmm/f;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method public final Y(Leb/c4;)Z
    .locals 4

    iget-object p0, p1, Leb/c4;->b:Landroid/util/Size;

    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p1, Leb/c4;->a:[I

    const/4 v2, 0x0

    aget v3, v1, v2

    if-le v0, v3, :cond_0

    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    aget v0, v1, v2

    iget-object p1, p1, Leb/c4;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    add-int/2addr p1, v0

    if-ge p0, p1, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method
