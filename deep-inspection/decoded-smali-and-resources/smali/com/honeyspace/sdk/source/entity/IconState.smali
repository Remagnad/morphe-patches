.class public final enum Lcom/honeyspace/sdk/source/entity/IconState;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/entity/IconState$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/source/entity/IconState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum APP_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum APP_TIMER_ENABLED:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum APP_TIMER_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum AUTOINSTALL:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

.field public static final enum DISABLED:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum NONE:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum OMC_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum SCLOUD_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum SD_CARD_UNMOUNTED:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum SMARTSWITCH_DENYLIST_ICON_GALAXY_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum SMARTSWITCH_DENYLIST_ICON_NONE_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum SMARTSWITCH_DENYLIST_ICON_PLAY_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

.field public static final enum USER_LOCKED:Lcom/honeyspace/sdk/source/entity/IconState;


# instance fields
.field private final state:I


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/source/entity/IconState;
    .locals 3

    const/16 v0, 0xe

    new-array v0, v0, [Lcom/honeyspace/sdk/source/entity/IconState;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->AUTOINSTALL:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->OMC_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->SCLOUD_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_NONE_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_GALAXY_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_PLAY_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->APP_TIMER_ENABLED:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->APP_TIMER_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->APP_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->DISABLED:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->SD_CARD_UNMOUNTED:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->USER_LOCKED:Lcom/honeyspace/sdk/source/entity/IconState;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const-string v1, "AUTOINSTALL"

    const/4 v2, 0x1

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->AUTOINSTALL:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const-string v1, "OMC_RESTORED"

    const/16 v2, 0x20

    invoke-direct {v0, v1, v3, v2}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->OMC_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const/4 v1, 0x3

    const/16 v2, 0x40

    const-string v3, "SMARTSWITCH_RESTORED"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const/4 v1, 0x4

    const/16 v2, 0x80

    const-string v3, "SCLOUD_RESTORED"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->SCLOUD_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const/4 v1, 0x5

    const/16 v2, 0x100

    const-string v3, "SMARTSWITCH_DENYLIST_ICON_NONE_STORE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_NONE_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const/4 v1, 0x6

    const/16 v2, 0x200

    const-string v3, "SMARTSWITCH_DENYLIST_ICON_GALAXY_STORE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_GALAXY_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const/4 v1, 0x7

    const/16 v2, 0x400

    const-string v3, "SMARTSWITCH_DENYLIST_ICON_PLAY_STORE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_PLAY_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const/16 v1, 0x8

    const/16 v2, 0x800

    const-string v3, "APP_TIMER_ENABLED"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->APP_TIMER_ENABLED:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const-string v1, "APP_TIMER_SUSPENDED"

    const/16 v2, 0x9

    const/16 v3, 0x1000

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->APP_TIMER_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const-string v1, "APP_SUSPENDED"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->APP_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const/16 v1, 0xb

    const/16 v2, 0x2000

    const-string v3, "DISABLED"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->DISABLED:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const/16 v1, 0xc

    const/16 v2, 0x4000

    const-string v3, "SD_CARD_UNMOUNTED"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->SD_CARD_UNMOUNTED:Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState;

    const/16 v1, 0xd

    const v2, 0x8000

    const-string v3, "USER_LOCKED"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/IconState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->USER_LOCKED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-static {}, Lcom/honeyspace/sdk/source/entity/IconState;->$values()[Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->$VALUES:[Lcom/honeyspace/sdk/source/entity/IconState;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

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

    iput p3, p0, Lcom/honeyspace/sdk/source/entity/IconState;->state:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/source/entity/IconState;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/IconState;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/source/entity/IconState;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->$VALUES:[Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/source/entity/IconState;

    return-object v0
.end method


# virtual methods
.method public final getState()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconState;->state:I

    return p0
.end method

.method public final isGrayOrDimState()Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconState;->needToShowGrayIcon()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconState;->needToShowRestoredIcon()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final needToShowGrayIcon()Z
    .locals 1

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconState;->state:I

    if-lez p0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->APP_TIMER_ENABLED:Lcom/honeyspace/sdk/source/entity/IconState;

    iget v0, v0, Lcom/honeyspace/sdk/source/entity/IconState;->state:I

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    iget v0, v0, Lcom/honeyspace/sdk/source/entity/IconState;->state:I

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {v0, p0}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isDenyIconState(I)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final needToShowRestoredIcon()Z
    .locals 1

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconState;->state:I

    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    iget v0, v0, Lcom/honeyspace/sdk/source/entity/IconState;->state:I

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {v0, p0}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isDenyIconState(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
