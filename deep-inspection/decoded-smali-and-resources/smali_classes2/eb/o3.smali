.class public final Leb/o3;
.super Ltm/a;
.source "SourceFile"


# static fields
.field public static final s:Leb/o3;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Leb/o3;

    invoke-direct {v0}, Leb/o3;-><init>()V

    sput-object v0, Leb/o3;->s:Leb/o3;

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

    iget v2, p1, Leb/c4;->f:I

    iget-object v3, p1, Leb/c4;->a:[I

    iget-object v4, p1, Leb/c4;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz p0, :cond_2

    new-instance p0, Lmm/f;

    iget-object v5, p1, Leb/c4;->b:Landroid/util/Size;

    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getHorizontalStyle()Z

    move-result v6

    if-eqz v6, :cond_0

    aget v3, v3, v1

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v6

    add-int/2addr v6, v3

    invoke-virtual {v4}, Landroid/view/View;->getPaddingStart()I

    move-result v3

    goto :goto_0

    :cond_0
    aget v3, v3, v1

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v6

    add-int/2addr v6, v3

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    :goto_0
    add-int/2addr v3, v6

    sub-int/2addr v5, v3

    iget-object p1, p1, Leb/c4;->c:Landroid/util/Size;

    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result p1

    sub-int/2addr v5, p1

    sub-int/2addr v5, v2

    if-gez v5, :cond_1

    goto :goto_1

    :cond_1
    move v1, v5

    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4

    :cond_2
    new-instance p0, Lmm/f;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getHorizontalStyle()Z

    move-result p1

    if-eqz p1, :cond_3

    aget p1, v3, v1

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    add-int/2addr v3, p1

    invoke-virtual {v4}, Landroid/view/View;->getPaddingStart()I

    move-result p1

    goto :goto_2

    :cond_3
    aget p1, v3, v1

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    add-int/2addr v3, p1

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v4

    sub-int/2addr p1, v4

    div-int/lit8 p1, p1, 0x2

    :goto_2
    add-int/2addr p1, v3

    add-int/2addr p1, v2

    if-gez p1, :cond_4

    goto :goto_3

    :cond_4
    move v1, p1

    :goto_3
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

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

    if-le p0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method
