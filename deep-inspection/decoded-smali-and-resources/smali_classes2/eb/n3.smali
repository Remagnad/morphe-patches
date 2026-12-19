.class public final Leb/n3;
.super Ltm/a;
.source "SourceFile"


# static fields
.field public static final s:Leb/n3;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Leb/n3;

    invoke-direct {v0}, Leb/n3;-><init>()V

    sput-object v0, Leb/n3;->s:Leb/n3;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ltm/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final J(Leb/c4;)Lmm/f;
    .locals 6

    iget-boolean p0, p1, Leb/c4;->i:Z

    const/4 v0, 0x0

    iget v1, p1, Leb/c4;->f:I

    iget-object v2, p1, Leb/c4;->a:[I

    iget-object v3, p1, Leb/c4;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    iget-object v4, p1, Leb/c4;->c:Landroid/util/Size;

    if-eqz p0, :cond_2

    new-instance p0, Lmm/f;

    iget-object p1, p1, Leb/c4;->b:Landroid/util/Size;

    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result p1

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getHorizontalStyle()Z

    move-result v5

    if-eqz v5, :cond_0

    aget v2, v2, v0

    invoke-virtual {v3}, Landroid/view/View;->getPaddingStart()I

    move-result v3

    add-int/2addr v3, v2

    goto :goto_0

    :cond_0
    aget v2, v2, v0

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    sub-int/2addr v5, v3

    div-int/lit8 v5, v5, 0x2

    add-int v3, v5, v2

    :goto_0
    sub-int/2addr p1, v3

    add-int/2addr p1, v1

    if-gez p1, :cond_1

    goto :goto_1

    :cond_1
    move v0, p1

    :goto_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4

    :cond_2
    new-instance p0, Lmm/f;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getHorizontalStyle()Z

    move-result p1

    if-eqz p1, :cond_3

    aget p1, v2, v0

    invoke-virtual {v3}, Landroid/view/View;->getPaddingStart()I

    move-result v2

    goto :goto_2

    :cond_3
    aget p1, v2, v0

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    :goto_2
    add-int/2addr v2, p1

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result p1

    sub-int/2addr v2, p1

    sub-int/2addr v2, v1

    if-gez v2, :cond_4

    goto :goto_3

    :cond_4
    move v0, v2

    :goto_3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_4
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

    if-ge p0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method
