.class public final Leb/r3;
.super Ltm/a;
.source "SourceFile"


# static fields
.field public static final s:Leb/r3;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Leb/r3;

    invoke-direct {v0}, Leb/r3;-><init>()V

    sput-object v0, Leb/r3;->s:Leb/r3;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ltm/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final J(Leb/c4;)Lmm/f;
    .locals 4

    new-instance p0, Lmm/f;

    iget-object v0, p1, Leb/c4;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getHorizontalStyle()Z

    move-result v1

    const/4 v2, 0x1

    iget-object v3, p1, Leb/c4;->a:[I

    if-eqz v1, :cond_0

    aget v1, v3, v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v0

    sub-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    aget v1, v3, v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v0

    add-int v1, v0, v2

    :goto_0
    iget p1, p1, Leb/c4;->g:I

    add-int/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public final Y(Leb/c4;)Z
    .locals 2

    iget-object p0, p1, Leb/c4;->b:Landroid/util/Size;

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    iget v0, p1, Leb/c4;->k:I

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p0

    iget-object p0, p1, Leb/c4;->a:[I

    const/4 v1, 0x1

    aget p0, p0, v1

    iget-object p1, p1, Leb/c4;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    add-int/2addr p1, p0

    if-le v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
