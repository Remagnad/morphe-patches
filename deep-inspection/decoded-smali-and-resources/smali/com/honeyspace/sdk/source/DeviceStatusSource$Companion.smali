.class public final Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/DeviceStatusSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

.field private static final DISPLAY_COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

.field private static final DISPLAY_MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    sput-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->DISPLAY_MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    sput-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->DISPLAY_COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 0

    sget-object p0, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->DISPLAY_COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    return-object p0
.end method

.method public final getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 0

    sget-object p0, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->DISPLAY_MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    return-object p0
.end method
