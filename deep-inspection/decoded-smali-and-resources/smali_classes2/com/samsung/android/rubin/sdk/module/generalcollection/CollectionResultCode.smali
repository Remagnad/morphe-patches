.class public final enum Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field public static final Companion:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode$Companion;

.field public static final enum RESULT_FAIL_OTHERS:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field public static final enum RESULT_ICS_DISABLED:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field public static final enum RESULT_NOT_ALLOWED_PACKAGE:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field public static final enum RESULT_NOT_DEFINED_ERROR:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field public static final enum RESULT_NOT_DEFINED_METHOD:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field public static final enum RESULT_NOT_PERMITTED_PACKAGE:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field public static final enum RESULT_NOT_SUPPORTED_RUNESTONE_VERSION:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field public static final enum RESULT_RUNESTONE_NOT_AVAILABLE:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field public static final enum RESULT_SUCCESS:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field private static final resultNotAllowedPackage:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field private static final resultNotDefinedError:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field private static final resultNotSupportedRunestoneVersion:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field private static final resultRunestoneNotAvailable:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

.field private static final resultSuccess:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;


# instance fields
.field private final contractCode:I


# direct methods
.method private static final synthetic $values()[Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;
    .locals 3

    const/16 v0, 0x9

    new-array v0, v0, [Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    const/4 v1, 0x0

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_SUCCESS:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_FAIL_OTHERS:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_NOT_PERMITTED_PACKAGE:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_NOT_DEFINED_METHOD:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_ICS_DISABLED:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_NOT_ALLOWED_PACKAGE:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_RUNESTONE_NOT_AVAILABLE:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_NOT_DEFINED_ERROR:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_NOT_SUPPORTED_RUNESTONE_VERSION:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 8

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    const-string v1, "RESULT_SUCCESS"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_SUCCESS:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    new-instance v1, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    const-string v2, "RESULT_FAIL_OTHERS"

    const/16 v4, 0x9

    invoke-direct {v1, v2, v3, v4}, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_FAIL_OTHERS:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    new-instance v1, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    const/4 v2, 0x2

    const/16 v3, 0x64

    const-string v4, "RESULT_NOT_PERMITTED_PACKAGE"

    invoke-direct {v1, v4, v2, v3}, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_NOT_PERMITTED_PACKAGE:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    new-instance v1, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    const/4 v2, 0x3

    const/16 v3, 0x65

    const-string v4, "RESULT_NOT_DEFINED_METHOD"

    invoke-direct {v1, v4, v2, v3}, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_NOT_DEFINED_METHOD:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    new-instance v1, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    const/4 v2, 0x4

    const/16 v3, 0x66

    const-string v4, "RESULT_ICS_DISABLED"

    invoke-direct {v1, v4, v2, v3}, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_ICS_DISABLED:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    new-instance v1, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    const-string v2, "RESULT_NOT_ALLOWED_PACKAGE"

    const/4 v3, 0x5

    const/4 v4, -0x1

    invoke-direct {v1, v2, v3, v4}, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_NOT_ALLOWED_PACKAGE:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    new-instance v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    const-string v3, "RESULT_RUNESTONE_NOT_AVAILABLE"

    const/4 v5, 0x6

    invoke-direct {v2, v3, v5, v4}, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_RUNESTONE_NOT_AVAILABLE:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    new-instance v3, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    const-string v5, "RESULT_NOT_DEFINED_ERROR"

    const/4 v6, 0x7

    invoke-direct {v3, v5, v6, v4}, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_NOT_DEFINED_ERROR:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    new-instance v5, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    const-string v6, "RESULT_NOT_SUPPORTED_RUNESTONE_VERSION"

    const/16 v7, 0x8

    invoke-direct {v5, v6, v7, v4}, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->RESULT_NOT_SUPPORTED_RUNESTONE_VERSION:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    invoke-static {}, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->$values()[Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    move-result-object v4

    sput-object v4, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->$VALUES:[Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    new-instance v4, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode$Companion;

    const/4 v6, 0x0

    invoke-direct {v4, v6}, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v4, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->Companion:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode$Companion;

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->resultSuccess:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    sput-object v1, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->resultNotAllowedPackage:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    sput-object v2, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->resultRunestoneNotAvailable:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    sput-object v3, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->resultNotDefinedError:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    sput-object v5, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->resultNotSupportedRunestoneVersion:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->contractCode:I

    return-void
.end method

.method public static final synthetic access$getContractCode$p(Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;)I
    .locals 0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->contractCode:I

    return p0
.end method

.method public static final synthetic access$getResultNotAllowedPackage$cp()Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->resultNotAllowedPackage:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    return-object v0
.end method

.method public static final synthetic access$getResultNotDefinedError$cp()Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->resultNotDefinedError:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    return-object v0
.end method

.method public static final synthetic access$getResultNotSupportedRunestoneVersion$cp()Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->resultNotSupportedRunestoneVersion:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    return-object v0
.end method

.method public static final synthetic access$getResultRunestoneNotAvailable$cp()Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->resultRunestoneNotAvailable:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    return-object v0
.end method

.method public static final synthetic access$getResultSuccess$cp()Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->resultSuccess:Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;
    .locals 1

    const-class v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    return-object p0
.end method

.method public static values()[Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;->$VALUES:[Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/android/rubin/sdk/module/generalcollection/CollectionResultCode;

    return-object v0
.end method
