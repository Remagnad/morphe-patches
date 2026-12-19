.class public final Leb/w3;
.super Ltm/a;
.source "SourceFile"


# static fields
.field public static final s:Leb/w3;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Leb/w3;

    invoke-direct {v0}, Leb/w3;-><init>()V

    sput-object v0, Leb/w3;->s:Leb/w3;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ltm/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final J(Leb/c4;)Lmm/f;
    .locals 3

    invoke-static {p1}, Luh/a;->z(Leb/c4;)I

    move-result p0

    iget-object v0, p1, Leb/c4;->c:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, p0

    invoke-static {p1}, Luh/a;->z(Leb/c4;)I

    move-result p0

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p0, v0

    iget-object v0, p1, Leb/c4;->b:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v2

    if-le v1, v2, :cond_0

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result p1

    sub-int/2addr v1, p1

    sub-int/2addr p0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p1, Leb/c4;->j:Landroid/graphics/Insets;

    iget v0, v0, Landroid/graphics/Insets;->top:I

    iget v1, p1, Leb/c4;->k:I

    add-int/2addr v0, v1

    if-gt p0, v0, :cond_1

    move p0, v0

    goto :goto_0

    :cond_1
    iget p1, p1, Leb/c4;->h:I

    if-gt p0, p1, :cond_2

    add-int/2addr p0, p1

    :cond_2
    :goto_0
    new-instance p1, Lmm/f;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method public final Y(Leb/c4;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
