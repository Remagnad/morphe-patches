.class public abstract enum Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/rubin/sdk/common/TpoContext;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/common/Tpo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DestinationPrediction"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$HEADING_TO;,
        Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$FINISH_HEADING;,
        Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$CANCELED_HEADING;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;",
        ">;",
        "Lcom/samsung/android/rubin/sdk/common/TpoContext;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

.field public static final enum CANCELED_HEADING:Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

.field public static final enum FINISH_HEADING:Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

.field public static final enum HEADING_TO:Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;


# direct methods
.method private static final synthetic $values()[Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    const/4 v1, 0x0

    sget-object v2, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;->HEADING_TO:Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;->FINISH_HEADING:Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;->CANCELED_HEADING:Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$HEADING_TO;

    const-string v1, "HEADING_TO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$HEADING_TO;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;->HEADING_TO:Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    new-instance v0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$FINISH_HEADING;

    const-string v1, "FINISH_HEADING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$FINISH_HEADING;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;->FINISH_HEADING:Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    new-instance v0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$CANCELED_HEADING;

    const-string v1, "CANCELED_HEADING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$CANCELED_HEADING;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;->CANCELED_HEADING:Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;->$values()[Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;->$VALUES:[Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ILkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;
    .locals 1

    const-class v0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    return-object p0
.end method

.method public static values()[Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;->$VALUES:[Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;

    return-object v0
.end method


# virtual methods
.method public getCategory()Lcom/samsung/android/rubin/sdk/common/TpoCategory;
    .locals 0

    invoke-static {p0}, Lcom/samsung/android/rubin/sdk/common/TpoContext$DefaultImpls;->getCategory(Lcom/samsung/android/rubin/sdk/common/TpoContext;)Lcom/samsung/android/rubin/sdk/common/TpoCategory;

    move-result-object p0

    return-object p0
.end method

.method public getSubCategory()Lcom/samsung/android/rubin/sdk/common/TpoSubCategory;
    .locals 0

    invoke-static {p0}, Lcom/samsung/android/rubin/sdk/common/TpoContext$DefaultImpls;->getSubCategory(Lcom/samsung/android/rubin/sdk/common/TpoContext;)Lcom/samsung/android/rubin/sdk/common/TpoSubCategory;

    move-result-object p0

    return-object p0
.end method
