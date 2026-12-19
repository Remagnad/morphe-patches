.class public final enum Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/shared/navigationbar/NavBarEvents;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "IconType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_A11Y:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_BACK:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_BACK_ALT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_BACK_ALT_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_BACK_ALT_LAND:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_BACK_ALT_LAND_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_BACK_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_BACK_LAND:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_BACK_LAND_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_DOCKED:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_GESTURE_HANDLE_HINT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_GESTURE_HINT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_GESTURE_HINT_VI:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_HIDE_PIN:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_HOME:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_HOME_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_IME:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_MENU:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_RECENT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_SECONDARY_HOME_HANDLE:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field public static final enum TYPE_SHOW_PIN:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;


# direct methods
.method private static final synthetic $values()[Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;
    .locals 3

    const/16 v0, 0x15

    new-array v0, v0, [Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const/4 v1, 0x0

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_LAND:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_ALT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_ALT_LAND:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_HOME:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_RECENT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_DOCKED:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_IME:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_MENU:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_SHOW_PIN:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_HIDE_PIN:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_A11Y:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_LAND_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_ALT_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_ALT_LAND_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_HOME_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_GESTURE_HINT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_GESTURE_HINT_VI:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_GESTURE_HANDLE_HINT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    sget-object v2, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_SECONDARY_HOME_HANDLE:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_BACK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_BACK_LAND"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_LAND:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_BACK_ALT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_ALT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_BACK_ALT_LAND"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_ALT_LAND:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_HOME"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_HOME:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_RECENT"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_RECENT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_DOCKED"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_DOCKED:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_IME"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_IME:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_MENU"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_MENU:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_SHOW_PIN"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_SHOW_PIN:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_HIDE_PIN"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_HIDE_PIN:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_A11Y"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_A11Y:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_BACK_CAR"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_BACK_LAND_CAR"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_LAND_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_BACK_ALT_CAR"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_ALT_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_BACK_ALT_LAND_CAR"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_BACK_ALT_LAND_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_HOME_CAR"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_HOME_CAR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_GESTURE_HINT"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_GESTURE_HINT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_GESTURE_HINT_VI"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_GESTURE_HINT_VI:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_GESTURE_HANDLE_HINT"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_GESTURE_HANDLE_HINT:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    const-string v1, "TYPE_SECONDARY_HOME_HANDLE"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->TYPE_SECONDARY_HOME_HANDLE:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    invoke-static {}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->$values()[Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->$VALUES:[Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;
    .locals 1

    const-class v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    return-object p0
.end method

.method public static values()[Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;
    .locals 1

    sget-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->$VALUES:[Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    return-object v0
.end method
