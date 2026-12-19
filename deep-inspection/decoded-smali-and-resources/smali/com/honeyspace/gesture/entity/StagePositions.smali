.class public final Lcom/honeyspace/gesture/entity/StagePositions;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/entity/StagePositions$Companion;,
        Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/entity/StagePositions$Companion;

.field public static final INVALID_TASK_ID:I = -0x1

.field public static final STAGE_POSITION_BOTTOM_OR_RIGHT:I = 0x1

.field public static final STAGE_POSITION_CELL:I = 0x2

.field public static final STAGE_POSITION_TOP_OR_LEFT:I = 0x0

.field public static final STAGE_POSITION_UNDEFINED:I = -0x1

.field public static final STAGE_TYPE_CELL:I = 0x2

.field public static final STAGE_TYPE_MAIN:I = 0x0

.field public static final STAGE_TYPE_SIDE:I = 0x1

.field public static final STAGE_TYPE_UNDEFINED:I = -0x1


# instance fields
.field private final cell:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

.field private final main:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

.field private final side:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/entity/StagePositions$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/entity/StagePositions$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/entity/StagePositions;->Companion:Lcom/honeyspace/gesture/entity/StagePositions$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 5
    new-instance v0, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-direct {v0}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;-><init>()V

    new-instance v1, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-direct {v1}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;-><init>()V

    new-instance v2, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-direct {v2}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;-><init>()V

    invoke-direct {p0, v0, v1, v2}, Lcom/honeyspace/gesture/entity/StagePositions;-><init>(Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;)V

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;)V
    .locals 1

    const-string v0, "main"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "side"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cell"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/gesture/entity/StagePositions;->main:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/gesture/entity/StagePositions;->side:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    .line 4
    iput-object p3, p0, Lcom/honeyspace/gesture/entity/StagePositions;->cell:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/StagePositions;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;ILjava/lang/Object;)Lcom/honeyspace/gesture/entity/StagePositions;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/honeyspace/gesture/entity/StagePositions;->main:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/honeyspace/gesture/entity/StagePositions;->side:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/honeyspace/gesture/entity/StagePositions;->cell:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/gesture/entity/StagePositions;->copy(Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;)Lcom/honeyspace/gesture/entity/StagePositions;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/StagePositions;->main:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    return-object p0
.end method

.method public final component2()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/StagePositions;->side:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    return-object p0
.end method

.method public final component3()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/StagePositions;->cell:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    return-object p0
.end method

.method public final copy(Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;)Lcom/honeyspace/gesture/entity/StagePositions;
    .locals 0

    const-string p0, "main"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "side"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "cell"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/entity/StagePositions;-><init>(Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/StagePositions;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/StagePositions;

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/StagePositions;->main:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/StagePositions;->main:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/StagePositions;->side:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/StagePositions;->side:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/gesture/entity/StagePositions;->cell:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    iget-object p1, p1, Lcom/honeyspace/gesture/entity/StagePositions;->cell:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getCell()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/StagePositions;->cell:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    return-object p0
.end method

.method public final getMain()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/StagePositions;->main:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    return-object p0
.end method

.method public final getSide()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/StagePositions;->side:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/StagePositions;->main:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/StagePositions;->side:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/StagePositions;->cell:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;->hashCode()I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/StagePositions;->main:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/StagePositions;->side:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/StagePositions;->cell:Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "StagePositions(main="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", side="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", cell="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
