.class public final Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell$Creator;,
        Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell$Companion;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;

.field public static final Companion:Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell$Companion;

.field private static final VERSION:I = 0x1


# instance fields
.field private final category:Ljava/lang/String;
    .annotation runtime Lz7/b;
        value = "category"
    .end annotation
.end field

.field private final configuration:Lcom/samsung/android/gtscell/data/GtsConfiguration;
    .annotation runtime Lz7/b;
        value = "config"
    .end annotation
.end field

.field private final groups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/samsung/android/gtscell/data/GtsExpressionGroup;",
            ">;"
        }
    .end annotation

    .annotation runtime Lz7/b;
        value = "items"
    .end annotation
.end field

.field private final privateCategory:Ljava/lang/String;
    .annotation runtime Lz7/b;
        value = "private_category"
    .end annotation
.end field

.field private final providerInfo:Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;
    .annotation runtime Lz7/b;
        value = "gts_provider_info"
    .end annotation
.end field

.field private final version:I
    .annotation runtime Lz7/b;
        value = "version"
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->Companion:Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell$Companion;

    new-instance v0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell$Creator;

    invoke-direct {v0}, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell$Creator;-><init>()V

    sput-object v0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;Ljava/util/List;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/samsung/android/gtscell/data/GtsConfiguration;",
            "Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;",
            "Ljava/util/List<",
            "Lcom/samsung/android/gtscell/data/GtsExpressionGroup;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    const-string v0, "category"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "configuration"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "providerInfo"

    invoke-static {p3, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "groups"

    invoke-static {p4, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->category:Ljava/lang/String;

    iput-object p2, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->configuration:Lcom/samsung/android/gtscell/data/GtsConfiguration;

    iput-object p3, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->providerInfo:Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    iput-object p4, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->groups:Ljava/util/List;

    iput-object p5, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->privateCategory:Ljava/lang/String;

    iput p6, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->version:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;Ljava/util/List;Ljava/lang/String;IILkotlin/jvm/internal/f;)V
    .locals 7

    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_0

    const/4 p6, 0x1

    :cond_0
    move v6, p6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 2
    invoke-direct/range {v0 .. v6}, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;-><init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;Ljava/util/List;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;Ljava/lang/String;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;Ljava/util/List;Ljava/lang/String;IILjava/lang/Object;)Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->category:Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->configuration:Lcom/samsung/android/gtscell/data/GtsConfiguration;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->providerInfo:Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->groups:Ljava/util/List;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->privateCategory:Ljava/lang/String;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget p6, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->version:I

    :cond_5
    move v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->copy(Ljava/lang/String;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;Ljava/util/List;Ljava/lang/String;I)Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->category:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Lcom/samsung/android/gtscell/data/GtsConfiguration;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->configuration:Lcom/samsung/android/gtscell/data/GtsConfiguration;

    return-object p0
.end method

.method public final component3()Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->providerInfo:Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    return-object p0
.end method

.method public final component4()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/android/gtscell/data/GtsExpressionGroup;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->groups:Ljava/util/List;

    return-object p0
.end method

.method public final component5()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->privateCategory:Ljava/lang/String;

    return-object p0
.end method

.method public final component6()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->version:I

    return p0
.end method

.method public final copy(Ljava/lang/String;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;Ljava/util/List;Ljava/lang/String;I)Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/samsung/android/gtscell/data/GtsConfiguration;",
            "Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;",
            "Ljava/util/List<",
            "Lcom/samsung/android/gtscell/data/GtsExpressionGroup;",
            ">;",
            "Ljava/lang/String;",
            "I)",
            "Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;"
        }
    .end annotation

    const-string p0, "category"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "configuration"

    invoke-static {p2, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "providerInfo"

    invoke-static {p3, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "groups"

    invoke-static {p4, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;-><init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;Ljava/util/List;Ljava/lang/String;I)V

    return-object p0
.end method

.method public describeContents()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-eq p0, p1, :cond_1

    instance-of v0, p1, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;

    iget-object v0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->category:Ljava/lang/String;

    iget-object v1, p1, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->category:Ljava/lang/String;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->configuration:Lcom/samsung/android/gtscell/data/GtsConfiguration;

    iget-object v1, p1, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->configuration:Lcom/samsung/android/gtscell/data/GtsConfiguration;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->providerInfo:Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    iget-object v1, p1, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->providerInfo:Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->groups:Ljava/util/List;

    iget-object v1, p1, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->groups:Ljava/util/List;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->privateCategory:Ljava/lang/String;

    iget-object v1, p1, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->privateCategory:Ljava/lang/String;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->version:I

    iget p1, p1, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->version:I

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public final getCategory()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->category:Ljava/lang/String;

    return-object p0
.end method

.method public final getConfiguration()Lcom/samsung/android/gtscell/data/GtsConfiguration;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->configuration:Lcom/samsung/android/gtscell/data/GtsConfiguration;

    return-object p0
.end method

.method public final getExpressionCount()I
    .locals 2

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->groups:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/gtscell/data/GtsExpressionGroup;

    invoke-virtual {v1}, Lcom/samsung/android/gtscell/data/GtsExpressionGroup;->getExpressions()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public final getGroups()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/android/gtscell/data/GtsExpressionGroup;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->groups:Ljava/util/List;

    return-object p0
.end method

.method public final getPrivateCategory()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->privateCategory:Ljava/lang/String;

    return-object p0
.end method

.method public final getProviderInfo()Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->providerInfo:Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    return-object p0
.end method

.method public final getVersion()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->version:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->category:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->configuration:Lcom/samsung/android/gtscell/data/GtsConfiguration;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/samsung/android/gtscell/data/GtsConfiguration;->hashCode()I

    move-result v2

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->providerInfo:Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;->hashCode()I

    move-result v2

    goto :goto_2

    :cond_2
    move v2, v1

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->groups:Ljava/util/List;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_3

    :cond_3
    move v2, v1

    :goto_3
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->privateCategory:Ljava/lang/String;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_4
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->version:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GtsExpressionCell(category="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->category:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", configuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->configuration:Lcom/samsung/android/gtscell/data/GtsConfiguration;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", providerInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->providerInfo:Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", groups="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->groups:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", privateCategory="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->privateCategory:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->version:I

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    const-string p2, "parcel"

    invoke-static {p1, p2}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->category:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->configuration:Lcom/samsung/android/gtscell/data/GtsConfiguration;

    const/4 v0, 0x0

    invoke-interface {p2, p1, v0}, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V

    iget-object p2, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->providerInfo:Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    invoke-interface {p2, p1, v0}, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V

    iget-object p2, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->groups:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/gtscell/data/GtsExpressionGroup;

    invoke-interface {v1, p1, v0}, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->privateCategory:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget p0, p0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;->version:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
