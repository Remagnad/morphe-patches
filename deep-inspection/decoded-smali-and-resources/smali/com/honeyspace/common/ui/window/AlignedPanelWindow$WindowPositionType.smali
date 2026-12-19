.class public final enum Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/ui/window/AlignedPanelWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "WindowPositionType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

.field public static final enum DEFAULT:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

.field public static final enum LEFT_BOTTOM:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

.field public static final enum LEFT_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

.field public static final enum RIGHT_BOTTOM:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

.field public static final enum RIGHT_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->DEFAULT:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->LEFT_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->RIGHT_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->LEFT_BOTTOM:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->RIGHT_BOTTOM:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->DEFAULT:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    const-string v1, "LEFT_TOP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->LEFT_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    const-string v1, "RIGHT_TOP"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->RIGHT_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    const-string v1, "LEFT_BOTTOM"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->LEFT_BOTTOM:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    const-string v1, "RIGHT_BOTTOM"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->RIGHT_BOTTOM:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    invoke-static {}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->$values()[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->$VALUES:[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;
    .locals 1

    const-class v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;
    .locals 1

    sget-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;->$VALUES:[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/common/ui/window/AlignedPanelWindow$WindowPositionType;

    return-object v0
.end method
