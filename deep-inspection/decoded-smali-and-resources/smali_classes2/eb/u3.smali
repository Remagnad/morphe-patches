.class public final Leb/u3;
.super Ltm/a;
.source "SourceFile"


# static fields
.field public static final s:Leb/u3;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Leb/u3;

    invoke-direct {v0}, Leb/u3;-><init>()V

    sput-object v0, Leb/u3;->s:Leb/u3;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ltm/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final J(Leb/c4;)Lmm/f;
    .locals 7

    iget-boolean p0, p1, Leb/c4;->i:Z

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p1, Leb/c4;->a:[I

    iget-object v3, p1, Leb/c4;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    iget-object v4, p1, Leb/c4;->c:Landroid/util/Size;

    iget-object v5, p1, Leb/c4;->b:Landroid/util/Size;

    if-eqz p0, :cond_2

    new-instance p0, Lmm/f;

    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getHorizontalStyle()Z

    move-result v6

    if-eqz v6, :cond_0

    aget v1, v2, v1

    invoke-virtual {v3}, Landroid/view/View;->getPaddingStart()I

    move-result v2

    goto :goto_0

    :cond_0
    aget v1, v2, v1

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    :goto_0
    add-int/2addr v2, v1

    sub-int/2addr v5, v2

    iget-object p1, p1, Leb/c4;->d:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v1

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v1

    sub-int/2addr v5, v1

    iget p1, p1, Landroid/graphics/Rect;->right:I

    if-ge v5, p1, :cond_1

    move v5, p1

    :cond_1
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    new-instance p0, Lmm/f;

    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result p1

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v4

    sub-int/2addr p1, v4

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getHorizontalStyle()Z

    move-result v4

    if-eqz v4, :cond_3

    aget v1, v2, v1

    invoke-virtual {v3}, Landroid/view/View;->getPaddingStart()I

    move-result v2

    goto :goto_1

    :cond_3
    aget v1, v2, v1

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    :goto_1
    add-int/2addr v2, v1

    if-le p1, v2, :cond_4

    move p1, v2

    :cond_4
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_2
    return-object p0
.end method

.method public final Y(Leb/c4;)Z
    .locals 2

    iget-object p0, p1, Leb/c4;->b:Landroid/util/Size;

    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    iget-object v0, p1, Leb/c4;->a:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object p1, p1, Leb/c4;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    add-int/2addr p1, v0

    if-le p0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method
