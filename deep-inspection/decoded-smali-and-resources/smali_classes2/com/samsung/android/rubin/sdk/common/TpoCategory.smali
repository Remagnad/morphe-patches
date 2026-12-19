.class public final enum Lcom/samsung/android/rubin/sdk/common/TpoCategory;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/rubin/sdk/common/TpoCategory$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/android/rubin/sdk/common/TpoCategory;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/samsung/android/rubin/sdk/common/TpoCategory;

.field public static final Companion:Lcom/samsung/android/rubin/sdk/common/TpoCategory$Companion;

.field public static final enum OCCASION:Lcom/samsung/android/rubin/sdk/common/TpoCategory;

.field public static final enum PLACE:Lcom/samsung/android/rubin/sdk/common/TpoCategory;

.field public static final enum TIME:Lcom/samsung/android/rubin/sdk/common/TpoCategory;

.field public static final enum UNKNOWN:Lcom/samsung/android/rubin/sdk/common/TpoCategory;


# instance fields
.field private final contractCategory:Lug/a;


# direct methods
.method private static final synthetic $values()[Lcom/samsung/android/rubin/sdk/common/TpoCategory;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    const/4 v1, 0x0

    sget-object v2, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->UNKNOWN:Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->TIME:Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->PLACE:Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->OCCASION:Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    const/4 v1, 0x0

    sget-object v2, Lug/a;->h:Lug/a;

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/android/rubin/sdk/common/TpoCategory;-><init>(Ljava/lang/String;ILug/a;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->UNKNOWN:Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    new-instance v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    const/4 v1, 0x1

    sget-object v2, Lug/a;->i:Lug/a;

    const-string v3, "TIME"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/android/rubin/sdk/common/TpoCategory;-><init>(Ljava/lang/String;ILug/a;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->TIME:Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    new-instance v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    const/4 v1, 0x2

    sget-object v2, Lug/a;->j:Lug/a;

    const-string v3, "PLACE"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/android/rubin/sdk/common/TpoCategory;-><init>(Ljava/lang/String;ILug/a;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->PLACE:Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    new-instance v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    const/4 v1, 0x3

    sget-object v2, Lug/a;->k:Lug/a;

    const-string v3, "OCCASION"

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/android/rubin/sdk/common/TpoCategory;-><init>(Ljava/lang/String;ILug/a;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->OCCASION:Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->$values()[Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->$VALUES:[Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    new-instance v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/samsung/android/rubin/sdk/common/TpoCategory$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->Companion:Lcom/samsung/android/rubin/sdk/common/TpoCategory$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILug/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lug/a;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->contractCategory:Lug/a;

    return-void
.end method

.method public static final synthetic access$getContractCategory$p(Lcom/samsung/android/rubin/sdk/common/TpoCategory;)Lug/a;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->contractCategory:Lug/a;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/android/rubin/sdk/common/TpoCategory;
    .locals 1

    const-class v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    return-object p0
.end method

.method public static values()[Lcom/samsung/android/rubin/sdk/common/TpoCategory;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/common/TpoCategory;->$VALUES:[Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    return-object v0
.end method
