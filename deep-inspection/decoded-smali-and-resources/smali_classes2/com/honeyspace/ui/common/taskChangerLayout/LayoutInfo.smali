.class public final Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;

.field private static final DEFAULT_ONE:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

.field private static final DEFAULT_ZERO:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;


# instance fields
.field private final foldCover:I

.field private final foldMain:I

.field private final phone:I

.field private final tablet:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->Companion:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo$Companion;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->default_zero:I

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(I)V

    sput-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->DEFAULT_ZERO:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    sget v1, Lcom/honeyspace/ui/common/R$integer;->default_one:I

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(I)V

    sput-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->DEFAULT_ONE:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 6
    invoke-direct {p0, p1, p1, p1, p1}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->phone:I

    .line 3
    iput p2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->tablet:I

    .line 4
    iput p3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldMain:I

    .line 5
    iput p4, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldCover:I

    return-void
.end method

.method public static final synthetic access$getDEFAULT_ONE$cp()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->DEFAULT_ONE:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object v0
.end method

.method public static final synthetic access$getDEFAULT_ZERO$cp()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->DEFAULT_ZERO:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    return-object v0
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;IIIIILjava/lang/Object;)Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->phone:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->tablet:I

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldMain:I

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldCover:I

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->copy(IIII)Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->phone:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->tablet:I

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldMain:I

    return p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldCover:I

    return p0
.end method

.method public final copy(IIII)Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;
    .locals 0

    new-instance p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;-><init>(IIII)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->phone:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->phone:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->tablet:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->tablet:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldMain:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldMain:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldCover:I

    iget p1, p1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldCover:I

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getFoldCover()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldCover:I

    return p0
.end method

.method public final getFoldMain()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldMain:I

    return p0
.end method

.method public final getPhone()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->phone:I

    return p0
.end method

.method public final getTablet()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->tablet:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->phone:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->tablet:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldMain:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldCover:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final resInfo(I)I
    .locals 1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->phone:I

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldCover:I

    goto :goto_0

    :cond_1
    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldMain:I

    goto :goto_0

    :cond_2
    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->tablet:I

    :goto_0
    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->phone:I

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->tablet:I

    iget v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldMain:I

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->foldCover:I

    const-string v3, "LayoutInfo(phone="

    const-string v4, ", tablet="

    const-string v5, ", foldMain="

    invoke-static {v3, v0, v4, v1, v5}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", foldCover="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
