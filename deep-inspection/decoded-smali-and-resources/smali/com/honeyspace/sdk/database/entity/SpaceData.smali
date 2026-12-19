.class public final Lcom/honeyspace/sdk/database/entity/SpaceData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final dbName:Ljava/lang/String;

.field private final packageName:Ljava/lang/String;

.field private final title:Ljava/lang/String;

.field private final uniqueKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "dbName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uniqueKey"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->dbName:Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->uniqueKey:Ljava/lang/String;

    iput-object p4, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->packageName:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/database/entity/SpaceData;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/honeyspace/sdk/database/entity/SpaceData;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->dbName:Ljava/lang/String;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->title:Ljava/lang/String;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->uniqueKey:Ljava/lang/String;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->packageName:Ljava/lang/String;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/database/entity/SpaceData;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/sdk/database/entity/SpaceData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->dbName:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->title:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->uniqueKey:Ljava/lang/String;

    return-object p0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/sdk/database/entity/SpaceData;
    .locals 0

    const-string p0, "dbName"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "title"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "uniqueKey"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "packageName"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/database/entity/SpaceData;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/database/entity/SpaceData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/database/entity/SpaceData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/database/entity/SpaceData;

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->dbName:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/SpaceData;->dbName:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/SpaceData;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->uniqueKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/SpaceData;->uniqueKey:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->packageName:Ljava/lang/String;

    iget-object p1, p1, Lcom/honeyspace/sdk/database/entity/SpaceData;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getDbName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->dbName:Ljava/lang/String;

    return-object p0
.end method

.method public final getPackageName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->title:Ljava/lang/String;

    return-object p0
.end method

.method public final getUniqueKey()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->uniqueKey:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->dbName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->title:Ljava/lang/String;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->uniqueKey:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->packageName:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->dbName:Ljava/lang/String;

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->uniqueKey:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/SpaceData;->packageName:Ljava/lang/String;

    const-string v3, "SpaceData(dbName="

    const-string v4, ", title="

    const-string v5, ", uniqueKey="

    invoke-static {v3, v0, v4, v1, v5}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", packageName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
