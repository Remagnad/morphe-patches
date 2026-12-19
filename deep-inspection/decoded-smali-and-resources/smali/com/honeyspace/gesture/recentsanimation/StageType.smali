.class public final Lcom/honeyspace/gesture/recentsanimation/StageType;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;
    }
.end annotation


# static fields
.field private static final BOTTOM:I = 0x40

.field public static final Companion:Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;

.field private static final LEFT:I = 0x8

.field private static final LEFT_BOTTOM:I = 0x48

.field private static final LEFT_TOP:I = 0x18

.field private static final RIGHT:I = 0x20

.field private static final RIGHT_BOTTOM:I = 0x60

.field private static final RIGHT_TOP:I = 0x30

.field private static final SUPPORT_SPLIT_BACKGROUND:Z

.field private static final TOP:I = 0x10


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/StageType;->Companion:Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    sput-boolean v0, Lcom/honeyspace/gesture/recentsanimation/StageType;->SUPPORT_SPLIT_BACKGROUND:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getSUPPORT_SPLIT_BACKGROUND$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/gesture/recentsanimation/StageType;->SUPPORT_SPLIT_BACKGROUND:Z

    return v0
.end method
