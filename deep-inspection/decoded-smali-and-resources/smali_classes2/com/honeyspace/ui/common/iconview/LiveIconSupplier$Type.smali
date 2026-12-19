.class public abstract enum Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$CALENDAR;,
        Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$CLOCK;,
        Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$Companion;,
        Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$NONE;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

.field public static final enum CALENDAR:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

.field public static final enum CLOCK:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

.field public static final Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$Companion;

.field public static final enum NONE:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

.field public static final PACKAGE_CALENDAR:Ljava/lang/String; = "com.samsung.android.calendar"

.field public static final PACKAGE_CLOCK:Ljava/lang/String; = "com.sec.android.app.clockpackage"

.field private static final dateFormatter:Ljava/time/format/DateTimeFormatter;

.field private static final timeFormatter:Ljava/time/format/DateTimeFormatter;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->NONE:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->CLOCK:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->CALENDAR:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$NONE;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$NONE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->NONE:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$CLOCK;

    const-string v1, "CLOCK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$CLOCK;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->CLOCK:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$CALENDAR;

    const-string v1, "CALENDAR"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$CALENDAR;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->CALENDAR:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->$values()[Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->$VALUES:[Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type$Companion;

    const-string v0, "HH:mm"

    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->timeFormatter:Ljava/time/format/DateTimeFormatter;

    const-string v0, "dd"

    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->dateFormatter:Ljava/time/format/DateTimeFormatter;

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
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static final synthetic access$getDateFormatter$cp()Ljava/time/format/DateTimeFormatter;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->dateFormatter:Ljava/time/format/DateTimeFormatter;

    return-object v0
.end method

.method public static final synthetic access$getTimeFormatter$cp()Ljava/time/format/DateTimeFormatter;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->timeFormatter:Ljava/time/format/DateTimeFormatter;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;
    .locals 1

    const-class v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->$VALUES:[Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    return-object v0
.end method


# virtual methods
.method public abstract formatter()Ljava/time/format/DateTimeFormatter;
.end method

.method public abstract packageName()Ljava/lang/String;
.end method
