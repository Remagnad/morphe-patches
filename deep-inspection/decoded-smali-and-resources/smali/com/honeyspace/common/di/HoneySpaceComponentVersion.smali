.class public final Lcom/honeyspace/common/di/HoneySpaceComponentVersion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/di/HoneySpaceComponentVersion$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/di/HoneySpaceComponentVersion$Companion;

.field private static final versionSeq:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private final version:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/di/HoneySpaceComponentVersion$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->Companion:Lcom/honeyspace/common/di/HoneySpaceComponentVersion$Companion;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->versionSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 1
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1}, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;-><init>(IILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput p1, p0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->version:I

    return-void
.end method

.method public synthetic constructor <init>(IILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 4
    sget-object p1, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->versionSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p1

    .line 5
    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;-><init>(I)V

    return-void
.end method

.method private final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->version:I

    return p0
.end method

.method public static synthetic copy$default(Lcom/honeyspace/common/di/HoneySpaceComponentVersion;IILjava/lang/Object;)Lcom/honeyspace/common/di/HoneySpaceComponentVersion;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget p1, p0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->version:I

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->copy(I)Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final copy(I)Lcom/honeyspace/common/di/HoneySpaceComponentVersion;
    .locals 0

    new-instance p0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    invoke-direct {p0, p1}, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;-><init>(I)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    iget p0, p0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->version:I

    iget p1, p1, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->version:I

    if-eq p0, p1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public hashCode()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->version:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget p0, p0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->version:I

    const-string v0, "HoneySpaceComponentVersion(version="

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Landroidx/appcompat/widget/b3;->d(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
