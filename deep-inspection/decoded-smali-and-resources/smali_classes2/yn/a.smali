.class public final Lyn/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Ljava/lang/ThreadLocal;


# instance fields
.field public final a:I

.field public b:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lyn/a;->c:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x25

    iput v0, p0, Lyn/a;->a:I

    const/16 v0, 0x11

    iput v0, p0, Lyn/a;->b:I

    return-void
.end method

.method public static b(Ljava/lang/Object;Ljava/lang/Class;Lyn/a;[Ljava/lang/String;)V
    .locals 10

    sget-object v0, Lyn/a;->c:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    new-instance v4, Lyn/c;

    invoke-direct {v4, p0}, Lyn/c;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-eqz v1, :cond_1

    return-void

    :cond_1
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_2

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_2
    new-instance v4, Lyn/c;

    invoke-direct {v4, p0}, Lyn/c;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-static {p1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible([Ljava/lang/reflect/AccessibleObject;Z)V

    array-length v1, p1

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_9

    aget-object v5, p1, v4

    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    const/4 v7, -0x1

    if-nez v6, :cond_4

    move v6, v3

    :goto_2
    array-length v8, p3

    if-ge v6, v8, :cond_6

    aget-object v8, p3, v6

    if-nez v8, :cond_3

    goto :goto_4

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_4
    move v8, v3

    :goto_3
    array-length v9, p3

    if-ge v8, v9, :cond_6

    aget-object v9, p3, v8

    invoke-virtual {v6, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    move v6, v8

    goto :goto_4

    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_6
    move v6, v7

    :goto_4
    if-eq v6, v7, :cond_7

    move v6, v2

    goto :goto_5

    :cond_7
    move v6, v3

    :goto_5
    if-nez v6, :cond_8

    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "$"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_8

    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isTransient(I)Z

    move-result v6

    if-nez v6, :cond_8

    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6

    if-nez v6, :cond_8

    const-class v6, Lyn/b;

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v6, :cond_8

    :try_start_1
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p2, v5}, Lyn/a;->a(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6

    :catch_0
    :try_start_2
    new-instance p1, Ljava/lang/InternalError;

    const-string p2, "Unexpected IllegalAccessException"

    invoke-direct {p1, p2}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_8
    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_9
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_a

    new-instance p2, Lyn/c;

    invoke-direct {p2, p0}, Lyn/c;-><init>(Ljava/lang/Object;)V

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_a

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    :cond_a
    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Set;

    if-eqz p2, :cond_b

    new-instance p3, Lyn/c;

    invoke-direct {p3, p0}, Lyn/c;-><init>(Ljava/lang/Object;)V

    invoke-interface {p2, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_b

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    :cond_b
    throw p1
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 9

    iget v0, p0, Lyn/a;->a:I

    if-nez p1, :cond_0

    iget p1, p0, Lyn/a;->b:I

    mul-int/2addr p1, v0

    iput p1, p0, Lyn/a;->b:I

    goto/16 :goto_9

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->isArray()Z

    move-result v1

    if-eqz v1, :cond_9

    instance-of v1, p1, [J

    const/16 v2, 0x20

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    check-cast p1, [J

    array-length v1, p1

    :goto_0
    if-ge v3, v1, :cond_a

    aget-wide v4, p1, v3

    iget v6, p0, Lyn/a;->b:I

    mul-int/2addr v6, v0

    shr-long v7, v4, v2

    xor-long/2addr v4, v7

    long-to-int v4, v4

    add-int/2addr v6, v4

    iput v6, p0, Lyn/a;->b:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    instance-of v1, p1, [I

    if-eqz v1, :cond_2

    check-cast p1, [I

    array-length v1, p1

    :goto_1
    if-ge v3, v1, :cond_a

    aget v2, p1, v3

    iget v4, p0, Lyn/a;->b:I

    mul-int/2addr v4, v0

    add-int/2addr v4, v2

    iput v4, p0, Lyn/a;->b:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    instance-of v1, p1, [S

    if-eqz v1, :cond_3

    check-cast p1, [S

    array-length v1, p1

    :goto_2
    if-ge v3, v1, :cond_a

    aget-short v2, p1, v3

    iget v4, p0, Lyn/a;->b:I

    mul-int/2addr v4, v0

    add-int/2addr v4, v2

    iput v4, p0, Lyn/a;->b:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    instance-of v1, p1, [C

    if-eqz v1, :cond_4

    check-cast p1, [C

    array-length v1, p1

    :goto_3
    if-ge v3, v1, :cond_a

    aget-char v2, p1, v3

    iget v4, p0, Lyn/a;->b:I

    mul-int/2addr v4, v0

    add-int/2addr v4, v2

    iput v4, p0, Lyn/a;->b:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_4
    instance-of v1, p1, [B

    if-eqz v1, :cond_5

    check-cast p1, [B

    array-length v1, p1

    :goto_4
    if-ge v3, v1, :cond_a

    aget-byte v2, p1, v3

    iget v4, p0, Lyn/a;->b:I

    mul-int/2addr v4, v0

    add-int/2addr v4, v2

    iput v4, p0, Lyn/a;->b:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_5
    instance-of v1, p1, [D

    if-eqz v1, :cond_6

    check-cast p1, [D

    array-length v1, p1

    :goto_5
    if-ge v3, v1, :cond_a

    aget-wide v4, p1, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    iget v6, p0, Lyn/a;->b:I

    mul-int/2addr v6, v0

    shr-long v7, v4, v2

    xor-long/2addr v4, v7

    long-to-int v4, v4

    add-int/2addr v6, v4

    iput v6, p0, Lyn/a;->b:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_6
    instance-of v1, p1, [F

    if-eqz v1, :cond_7

    check-cast p1, [F

    array-length v1, p1

    :goto_6
    if-ge v3, v1, :cond_a

    aget v2, p1, v3

    iget v4, p0, Lyn/a;->b:I

    mul-int/2addr v4, v0

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    add-int/2addr v2, v4

    iput v2, p0, Lyn/a;->b:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_7
    instance-of v1, p1, [Z

    if-eqz v1, :cond_8

    check-cast p1, [Z

    array-length v1, p1

    :goto_7
    if-ge v3, v1, :cond_a

    aget-boolean v2, p1, v3

    iget v4, p0, Lyn/a;->b:I

    mul-int/2addr v4, v0

    xor-int/lit8 v2, v2, 0x1

    add-int/2addr v4, v2

    iput v4, p0, Lyn/a;->b:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_8
    check-cast p1, [Ljava/lang/Object;

    array-length v0, p1

    :goto_8
    if-ge v3, v0, :cond_a

    aget-object v1, p1, v3

    invoke-virtual {p0, v1}, Lyn/a;->a(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_9
    iget v1, p0, Lyn/a;->b:I

    mul-int/2addr v1, v0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    add-int/2addr p1, v1

    iput p1, p0, Lyn/a;->b:I

    :cond_a
    :goto_9
    return-void
.end method

.method public final hashCode()I
    .locals 0

    iget p0, p0, Lyn/a;->b:I

    return p0
.end method
