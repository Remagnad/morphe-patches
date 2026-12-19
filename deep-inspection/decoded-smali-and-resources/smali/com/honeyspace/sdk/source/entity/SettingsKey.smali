.class public final Lcom/honeyspace/sdk/source/entity/SettingsKey;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;,
        Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private final dataType:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

.field private final def:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;

.field private final type:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;",
            "Ljava/lang/String;",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;",
            "TT;)V"
        }
    .end annotation

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dataType"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->type:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->dataType:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    iput-object p4, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->def:Ljava/lang/Object;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/SettingsKey;Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->type:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->name:Ljava/lang/String;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->dataType:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->def:Ljava/lang/Object;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->copy(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public compareTo(Lcom/honeyspace/sdk/source/entity/SettingsKey;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "TT;>;)I"
        }
    .end annotation

    const-string v0, "other"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/honeyspace/sdk/source/entity/SettingsKey;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->compareTo(Lcom/honeyspace/sdk/source/entity/SettingsKey;)I

    move-result p0

    return p0
.end method

.method public final component1()Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->type:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->dataType:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    return-object p0
.end method

.method public final component4()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->def:Ljava/lang/Object;

    return-object p0
.end method

.method public final copy(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;",
            "Ljava/lang/String;",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;",
            "TT;)",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "TT;>;"
        }
    .end annotation

    const-string p0, "type"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "name"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "dataType"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->type:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/SettingsKey;->type:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/SettingsKey;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->dataType:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/SettingsKey;->dataType:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->def:Ljava/lang/Object;

    iget-object p1, p1, Lcom/honeyspace/sdk/source/entity/SettingsKey;->def:Ljava/lang/Object;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getDataType()Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->dataType:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    return-object p0
.end method

.method public final getDef()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->def:Ljava/lang/Object;

    return-object p0
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final getType()Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->type:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->type:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->name:Ljava/lang/String;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->dataType:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->def:Ljava/lang/Object;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_0
    add-int/2addr v1, p0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;->name:Ljava/lang/String;

    return-object p0
.end method
