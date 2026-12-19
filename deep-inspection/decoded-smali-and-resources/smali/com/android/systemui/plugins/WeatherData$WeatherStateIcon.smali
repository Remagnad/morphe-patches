.class public final enum Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/plugins/WeatherData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "WeatherStateIcon"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum BLIZZARD:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum BLOWING_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum CLEAR_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum CLOUDY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final Companion:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon$Companion;

.field public static final enum DRIZZLE:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum FLURRIES:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum HAZE_FOG_DUST_SMOKE:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum HEAVY_RAIN:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum HEAVY_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum ISOLATED_SCATTERED_TSTORMS_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum ISOLATED_SCATTERED_TSTORMS_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum MIXED_RAIN_HAIL_RAIN_SLEET:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum MOSTLY_CLEAR_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum MOSTLY_CLOUDY_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum MOSTLY_CLOUDY_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum MOSTLY_SUNNY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum PARTLY_CLOUDY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum PARTLY_CLOUDY_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum SCATTERED_SHOWERS_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum SCATTERED_SHOWERS_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum SCATTERED_SNOW_SHOWERS_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum SCATTERED_SNOW_SHOWERS_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum SHOWERS_RAIN:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum SLEET_HAIL:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum SNOW_SHOWERS_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum STRONG_TSTORMS:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum SUNNY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum TORNADO:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum TROPICAL_STORM_HURRICANE:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum UNKNOWN_ICON:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum WINDY_BREEZY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field public static final enum WINTRY_MIX_RAIN_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;


# instance fields
.field private final id:I


# direct methods
.method private static final synthetic $values()[Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;
    .locals 3

    const/16 v0, 0x20

    new-array v0, v0, [Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const/4 v1, 0x0

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->UNKNOWN_ICON:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SUNNY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->CLEAR_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->MOSTLY_SUNNY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->MOSTLY_CLEAR_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->PARTLY_CLOUDY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->PARTLY_CLOUDY_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->MOSTLY_CLOUDY_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->MOSTLY_CLOUDY_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->CLOUDY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->HAZE_FOG_DUST_SMOKE:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->DRIZZLE:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->HEAVY_RAIN:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SHOWERS_RAIN:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SCATTERED_SHOWERS_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SCATTERED_SHOWERS_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->ISOLATED_SCATTERED_TSTORMS_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->ISOLATED_SCATTERED_TSTORMS_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->STRONG_TSTORMS:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->BLIZZARD:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->BLOWING_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x15

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->FLURRIES:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x16

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->HEAVY_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x17

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SCATTERED_SNOW_SHOWERS_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x18

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SCATTERED_SNOW_SHOWERS_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x19

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SNOW_SHOWERS_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->MIXED_RAIN_HAIL_RAIN_SLEET:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SLEET_HAIL:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->TORNADO:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->TROPICAL_STORM_HURRICANE:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->WINDY_BREEZY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    sget-object v2, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->WINTRY_MIX_RAIN_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "UNKNOWN_ICON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->UNKNOWN_ICON:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "SUNNY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SUNNY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "CLEAR_NIGHT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->CLEAR_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "MOSTLY_SUNNY"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->MOSTLY_SUNNY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "MOSTLY_CLEAR_NIGHT"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->MOSTLY_CLEAR_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "PARTLY_CLOUDY"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->PARTLY_CLOUDY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "PARTLY_CLOUDY_NIGHT"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->PARTLY_CLOUDY_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "MOSTLY_CLOUDY_DAY"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->MOSTLY_CLOUDY_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "MOSTLY_CLOUDY_NIGHT"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->MOSTLY_CLOUDY_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "CLOUDY"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->CLOUDY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "HAZE_FOG_DUST_SMOKE"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->HAZE_FOG_DUST_SMOKE:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "DRIZZLE"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->DRIZZLE:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "HEAVY_RAIN"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->HEAVY_RAIN:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "SHOWERS_RAIN"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SHOWERS_RAIN:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "SCATTERED_SHOWERS_DAY"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SCATTERED_SHOWERS_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "SCATTERED_SHOWERS_NIGHT"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SCATTERED_SHOWERS_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "ISOLATED_SCATTERED_TSTORMS_DAY"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->ISOLATED_SCATTERED_TSTORMS_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "ISOLATED_SCATTERED_TSTORMS_NIGHT"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->ISOLATED_SCATTERED_TSTORMS_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "STRONG_TSTORMS"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->STRONG_TSTORMS:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "BLIZZARD"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->BLIZZARD:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "BLOWING_SNOW"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->BLOWING_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const-string v1, "FLURRIES"

    const/16 v2, 0x15

    invoke-direct {v0, v1, v2, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->FLURRIES:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const/16 v1, 0x16

    const/16 v2, 0x16

    const-string v3, "HEAVY_SNOW"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->HEAVY_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const/16 v1, 0x17

    const/16 v2, 0x17

    const-string v3, "SCATTERED_SNOW_SHOWERS_DAY"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SCATTERED_SNOW_SHOWERS_DAY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const/16 v1, 0x18

    const/16 v2, 0x18

    const-string v3, "SCATTERED_SNOW_SHOWERS_NIGHT"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SCATTERED_SNOW_SHOWERS_NIGHT:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const/16 v1, 0x19

    const/16 v2, 0x19

    const-string v3, "SNOW_SHOWERS_SNOW"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SNOW_SHOWERS_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const/16 v1, 0x1a

    const/16 v2, 0x1a

    const-string v3, "MIXED_RAIN_HAIL_RAIN_SLEET"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->MIXED_RAIN_HAIL_RAIN_SLEET:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const/16 v1, 0x1b

    const/16 v2, 0x1b

    const-string v3, "SLEET_HAIL"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->SLEET_HAIL:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const/16 v1, 0x1c

    const/16 v2, 0x1c

    const-string v3, "TORNADO"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->TORNADO:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const/16 v1, 0x1d

    const/16 v2, 0x1d

    const-string v3, "TROPICAL_STORM_HURRICANE"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->TROPICAL_STORM_HURRICANE:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const/16 v1, 0x1e

    const/16 v2, 0x1e

    const-string v3, "WINDY_BREEZY"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->WINDY_BREEZY:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    const/16 v1, 0x1f

    const/16 v2, 0x1f

    const-string v3, "WINTRY_MIX_RAIN_SNOW"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->WINTRY_MIX_RAIN_SNOW:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    invoke-static {}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->$values()[Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->$VALUES:[Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->Companion:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon$Companion;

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

    iput p3, p0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->id:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;
    .locals 1

    const-class v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    return-object p0
.end method

.method public static values()[Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;
    .locals 1

    sget-object v0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->$VALUES:[Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    return-object v0
.end method


# virtual methods
.method public final getId()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;->id:I

    return p0
.end method
