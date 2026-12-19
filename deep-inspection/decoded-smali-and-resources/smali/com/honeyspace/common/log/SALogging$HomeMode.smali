.class public final enum Lcom/honeyspace/common/log/SALogging$HomeMode;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/log/SALogging;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HomeMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/common/log/SALogging$HomeMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/common/log/SALogging$HomeMode;

.field public static final enum EASY_MODE:Lcom/honeyspace/common/log/SALogging$HomeMode;

.field public static final enum HOME_AND_APPS:Lcom/honeyspace/common/log/SALogging$HomeMode;

.field public static final enum HOME_ONLY:Lcom/honeyspace/common/log/SALogging$HomeMode;


# instance fields
.field private final prefix:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/common/log/SALogging$HomeMode;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/honeyspace/common/log/SALogging$HomeMode;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/common/log/SALogging$HomeMode;->HOME_AND_APPS:Lcom/honeyspace/common/log/SALogging$HomeMode;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/common/log/SALogging$HomeMode;->HOME_ONLY:Lcom/honeyspace/common/log/SALogging$HomeMode;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/common/log/SALogging$HomeMode;->EASY_MODE:Lcom/honeyspace/common/log/SALogging$HomeMode;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/common/log/SALogging$HomeMode;

    const/4 v1, 0x0

    const-string v2, "0"

    const-string v3, "HOME_AND_APPS"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/common/log/SALogging$HomeMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/common/log/SALogging$HomeMode;->HOME_AND_APPS:Lcom/honeyspace/common/log/SALogging$HomeMode;

    new-instance v0, Lcom/honeyspace/common/log/SALogging$HomeMode;

    const/4 v1, 0x1

    const-string v2, "3"

    const-string v3, "HOME_ONLY"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/common/log/SALogging$HomeMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/common/log/SALogging$HomeMode;->HOME_ONLY:Lcom/honeyspace/common/log/SALogging$HomeMode;

    new-instance v0, Lcom/honeyspace/common/log/SALogging$HomeMode;

    const/4 v1, 0x2

    const-string v2, "5"

    const-string v3, "EASY_MODE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/common/log/SALogging$HomeMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/common/log/SALogging$HomeMode;->EASY_MODE:Lcom/honeyspace/common/log/SALogging$HomeMode;

    invoke-static {}, Lcom/honeyspace/common/log/SALogging$HomeMode;->$values()[Lcom/honeyspace/common/log/SALogging$HomeMode;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/log/SALogging$HomeMode;->$VALUES:[Lcom/honeyspace/common/log/SALogging$HomeMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/honeyspace/common/log/SALogging$HomeMode;->prefix:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/common/log/SALogging$HomeMode;
    .locals 1

    const-class v0, Lcom/honeyspace/common/log/SALogging$HomeMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging$HomeMode;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/common/log/SALogging$HomeMode;
    .locals 1

    sget-object v0, Lcom/honeyspace/common/log/SALogging$HomeMode;->$VALUES:[Lcom/honeyspace/common/log/SALogging$HomeMode;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/common/log/SALogging$HomeMode;

    return-object v0
.end method


# virtual methods
.method public final getPrefix()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/log/SALogging$HomeMode;->prefix:Ljava/lang/String;

    return-object p0
.end method
