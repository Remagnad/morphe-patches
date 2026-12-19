.class public final Leb/q3;
.super Ltm/a;
.source "SourceFile"


# static fields
.field public static final s:Leb/q3;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Leb/q3;

    invoke-direct {v0}, Leb/q3;-><init>()V

    sput-object v0, Leb/q3;->s:Leb/q3;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ltm/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final J(Leb/c4;)Lmm/f;
    .locals 2

    new-instance p0, Lmm/f;

    invoke-static {p1}, Luh/a;->z(Leb/c4;)I

    move-result v0

    iget-object p1, p1, Leb/c4;->c:Landroid/util/Size;

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public final Y(Leb/c4;)Z
    .locals 4

    iget-object p0, p1, Leb/c4;->b:Landroid/util/Size;

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p1, Leb/c4;->a:[I

    const/4 v2, 0x1

    aget v3, v1, v2

    if-le v0, v3, :cond_0

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    aget v0, v1, v2

    iget-object p1, p1, Leb/c4;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr p1, v0

    if-ge p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method
