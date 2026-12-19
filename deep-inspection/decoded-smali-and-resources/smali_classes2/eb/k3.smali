.class public final Leb/k3;
.super Ltm/a;
.source "SourceFile"


# static fields
.field public static final s:Leb/k3;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Leb/k3;

    invoke-direct {v0}, Leb/k3;-><init>()V

    sput-object v0, Leb/k3;->s:Leb/k3;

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

    iget-object v0, p1, Leb/c4;->b:Landroid/util/Size;

    iget-object v1, p1, Leb/c4;->j:Landroid/graphics/Insets;

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v2

    invoke-static {p1}, Luh/a;->B(Leb/c4;)I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, v1, Landroid/graphics/Insets;->right:I

    sub-int/2addr v2, v3

    goto :goto_0

    :cond_0
    invoke-static {p1}, Luh/a;->B(Leb/c4;)I

    move-result v2

    :goto_0
    iget-object v3, p1, Leb/c4;->c:Landroid/util/Size;

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    if-eqz p0, :cond_1

    sub-int v4, v2, v3

    iget v5, v1, Landroid/graphics/Insets;->right:I

    add-int/2addr v4, v5

    goto :goto_1

    :cond_1
    sub-int v4, v2, v3

    :goto_1
    add-int/2addr v2, v3

    if-eqz p0, :cond_2

    iget p0, v1, Landroid/graphics/Insets;->right:I

    goto :goto_2

    :cond_2
    iget p0, v1, Landroid/graphics/Insets;->left:I

    :goto_2
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget p1, p1, Leb/c4;->h:I

    if-le v2, v1, :cond_3

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result p0

    sub-int/2addr v2, p0

    add-int/2addr v2, p1

    sub-int/2addr v4, v2

    goto :goto_3

    :cond_3
    if-gt v4, p0, :cond_5

    if-ge p0, p1, :cond_4

    move v4, p1

    goto :goto_3

    :cond_4
    move v4, p0

    :cond_5
    :goto_3
    new-instance p0, Lmm/f;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public final Y(Leb/c4;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
