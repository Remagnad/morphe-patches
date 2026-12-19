.class public final Lcom/honeyspace/ui/common/accessibility/CustomAction;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;,
        Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;
    }
.end annotation


# static fields
.field private static final ADD_TO_HOME_SCREEN:I

.field private static final DISABLE:I

.field public static final INSTANCE:Lcom/honeyspace/ui/common/accessibility/CustomAction;

.field public static final INVALID_VALUE:I = -0x1

.field private static final MOVE:I

.field private static final MOVE_TO_APPLIST:I

.field private static final MOVE_TO_HOME:I

.field private static final REMOVE_FROM_HOME:I

.field private static final UNINSTALL:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->INSTANCE:Lcom/honeyspace/ui/common/accessibility/CustomAction;

    sget v0, Lcom/honeyspace/ui/common/R$id;->accessibility_custom_action_0:I

    sput v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->MOVE:I

    sget v0, Lcom/honeyspace/ui/common/R$id;->accessibility_custom_action_1:I

    sput v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->REMOVE_FROM_HOME:I

    sget v0, Lcom/honeyspace/ui/common/R$id;->accessibility_custom_action_2:I

    sput v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->ADD_TO_HOME_SCREEN:I

    sget v0, Lcom/honeyspace/ui/common/R$id;->accessibility_custom_action_3:I

    sput v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->DISABLE:I

    sget v0, Lcom/honeyspace/ui/common/R$id;->accessibility_custom_action_4:I

    sput v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->UNINSTALL:I

    sget v0, Lcom/honeyspace/ui/common/R$id;->accessibility_custom_action_5:I

    sput v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->MOVE_TO_HOME:I

    sget v0, Lcom/honeyspace/ui/common/R$id;->accessibility_custom_action_6:I

    sput v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->MOVE_TO_APPLIST:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getADD_TO_HOME_SCREEN()I
    .locals 0

    sget p0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->ADD_TO_HOME_SCREEN:I

    return p0
.end method

.method public final getDISABLE()I
    .locals 0

    sget p0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->DISABLE:I

    return p0
.end method

.method public final getMOVE()I
    .locals 0

    sget p0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->MOVE:I

    return p0
.end method

.method public final getMOVE_TO_APPLIST()I
    .locals 0

    sget p0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->MOVE_TO_APPLIST:I

    return p0
.end method

.method public final getMOVE_TO_HOME()I
    .locals 0

    sget p0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->MOVE_TO_HOME:I

    return p0
.end method

.method public final getREMOVE_FROM_HOME()I
    .locals 0

    sget p0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->REMOVE_FROM_HOME:I

    return p0
.end method

.method public final getUNINSTALL()I
    .locals 0

    sget p0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->UNINSTALL:I

    return p0
.end method
