.class public final Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;
.super Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "EXITING"
.end annotation


# instance fields
.field private final originMode:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;)V
    .locals 1

    const-string v0, "originMode"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;-><init>(Lkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;->originMode:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;ILjava/lang/Object;)Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;->originMode:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;->copy(Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;)Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;->originMode:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    return-object p0
.end method

.method public final copy(Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;)Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;
    .locals 0

    const-string p0, "originMode"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;-><init>(Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;

    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;->originMode:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    iget-object p1, p1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;->originMode:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getOriginMode()Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;->originMode:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;->originMode:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;->originMode:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EXITING(originMode="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
