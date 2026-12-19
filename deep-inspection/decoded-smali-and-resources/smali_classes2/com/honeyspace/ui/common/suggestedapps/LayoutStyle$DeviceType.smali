.class public final enum Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DeviceType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

.field public static final enum FOLD_FRONT:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

.field public static final enum FOLD_MAIN:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

.field public static final enum PHONE:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

.field public static final enum TABLET:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;


# instance fields
.field private final deviceName:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->PHONE:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->TABLET:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->FOLD_MAIN:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->FOLD_FRONT:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    const/4 v1, 0x0

    const-string v2, "Phone"

    const-string v3, "PHONE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->PHONE:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    new-instance v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    const/4 v1, 0x1

    const-string v2, "Tablet"

    const-string v3, "TABLET"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->TABLET:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    new-instance v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    const/4 v1, 0x2

    const-string v2, "Fold_Main"

    const-string v3, "FOLD_MAIN"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->FOLD_MAIN:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    new-instance v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    const/4 v1, 0x3

    const-string v2, "Fold_Front"

    const-string v3, "FOLD_FRONT"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->FOLD_FRONT:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    invoke-static {}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->$values()[Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->$VALUES:[Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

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

    iput-object p3, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->deviceName:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;
    .locals 1

    const-class v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->$VALUES:[Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;

    return-object v0
.end method


# virtual methods
.method public final getDeviceName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;->deviceName:Ljava/lang/String;

    return-object p0
.end method
