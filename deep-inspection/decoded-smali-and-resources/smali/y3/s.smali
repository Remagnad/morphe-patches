.class public final Ly3/s;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Ly3/s;

.field public static final d:Ly3/s;

.field public static final e:Ly3/s;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:F


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Ly3/s;

    const-string v1, "expandContainers"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ly3/s;-><init>(Ljava/lang/String;F)V

    sput-object v0, Ly3/s;->c:Ly3/s;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0}, Loc/a;->x(F)Ly3/s;

    move-result-object v0

    sput-object v0, Ly3/s;->d:Ly3/s;

    new-instance v0, Ly3/s;

    const-string v1, "hinge"

    const/high16 v2, -0x40800000    # -1.0f

    invoke-direct {v0, v1, v2}, Ly3/s;-><init>(Ljava/lang/String;F)V

    sput-object v0, Ly3/s;->e:Ly3/s;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;F)V
    .locals 1

    const-string v0, "description"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly3/s;->a:Ljava/lang/String;

    iput p2, p0, Ly3/s;->b:F

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Ly3/s;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Ly3/s;

    iget v1, p1, Ly3/s;->b:F

    iget v3, p0, Ly3/s;->b:F

    cmpg-float v1, v3, v1

    if-nez v1, :cond_2

    move v1, v0

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    if-eqz v1, :cond_3

    iget-object p0, p0, Ly3/s;->a:Ljava/lang/String;

    iget-object p1, p1, Ly3/s;->a:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_1

    :cond_3
    move v0, v2

    :goto_1
    return v0
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, Ly3/s;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iget p0, p0, Ly3/s;->b:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    mul-int/lit8 p0, p0, 0x1f

    add-int/2addr p0, v0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ly3/s;->a:Ljava/lang/String;

    return-object p0
.end method
