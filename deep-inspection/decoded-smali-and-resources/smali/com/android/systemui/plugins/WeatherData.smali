.class public final Lcom/android/systemui/plugins/WeatherData;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/plugins/WeatherData$Companion;,
        Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/android/systemui/plugins/WeatherData$Companion;

.field public static final DEBUG:Z = true

.field public static final DESCRIPTION_KEY:Ljava/lang/String; = "description"

.field private static final INVALID_WEATHER_ICON_STATE:I = -0x1

.field public static final STATE_KEY:Ljava/lang/String; = "state"

.field private static final TAG:Ljava/lang/String; = "WeatherData"

.field public static final TEMPERATURE_KEY:Ljava/lang/String; = "temperature"

.field public static final USE_CELSIUS_KEY:Ljava/lang/String; = "use_celsius"


# instance fields
.field private final description:Ljava/lang/String;

.field private final state:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

.field private final temperature:I

.field private final useCelsius:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/android/systemui/plugins/WeatherData$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/systemui/plugins/WeatherData$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/android/systemui/plugins/WeatherData;->Companion:Lcom/android/systemui/plugins/WeatherData$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;ZI)V
    .locals 1

    const-string v0, "description"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/plugins/WeatherData;->description:Ljava/lang/String;

    iput-object p2, p0, Lcom/android/systemui/plugins/WeatherData;->state:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    iput-boolean p3, p0, Lcom/android/systemui/plugins/WeatherData;->useCelsius:Z

    iput p4, p0, Lcom/android/systemui/plugins/WeatherData;->temperature:I

    return-void
.end method


# virtual methods
.method public final getDescription()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/plugins/WeatherData;->description:Ljava/lang/String;

    return-object p0
.end method

.method public final getState()Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/plugins/WeatherData;->state:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    return-object p0
.end method

.method public final getTemperature()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/plugins/WeatherData;->temperature:I

    return p0
.end method

.method public final getUseCelsius()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/plugins/WeatherData;->useCelsius:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-boolean v0, p0, Lcom/android/systemui/plugins/WeatherData;->useCelsius:Z

    if-eqz v0, :cond_0

    const-string v0, "C"

    goto :goto_0

    :cond_0
    const-string v0, "F"

    :goto_0
    iget-object v1, p0, Lcom/android/systemui/plugins/WeatherData;->state:Lcom/android/systemui/plugins/WeatherData$WeatherStateIcon;

    iget-object v2, p0, Lcom/android/systemui/plugins/WeatherData;->description:Ljava/lang/String;

    iget p0, p0, Lcom/android/systemui/plugins/WeatherData;->temperature:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " (\""

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\") "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\u00b0"

    invoke-static {v3, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
