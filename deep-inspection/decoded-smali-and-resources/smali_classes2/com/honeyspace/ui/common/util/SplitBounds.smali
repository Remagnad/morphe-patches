.class public final Lcom/honeyspace/ui/common/util/SplitBounds;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/util/SplitBounds$Companion;
    }
.end annotation


# static fields
.field public static final BOTTOM:I = 0x40

.field public static final Companion:Lcom/honeyspace/ui/common/util/SplitBounds$Companion;

.field private static final DEBUG:Z = true

.field public static final DEFAULT_SPLIT_RATIO:F = 0.5f

.field public static final INVALID_POSITION:I = 0x0

.field public static final INVALID_TASK_ID:I = -0x1

.field public static final LEFT:I = 0x8

.field public static final RIGHT:I = 0x20

.field public static final STAGE_POSITION_TOP_OR_LEFT:I = 0x0

.field private static final SUPPORT_SPLIT_BACKGROUND:Z

.field public static final TOP:I = 0x10


# instance fields
.field private final appsStackedVertically:Z

.field private cellDividerBounds:Landroid/graphics/Rect;

.field private cellDividerHeightPercent:F

.field private cellDividerWidthPercent:F

.field private final cellLeftTaskPercent:F

.field private final cellPosition:I

.field private cellTaskBounds:Landroid/graphics/Rect;

.field private final cellTaskId:I

.field private final cellTopTaskPercent:F

.field private final dividerHeightPercent:F

.field private final dividerWidthPercent:F

.field private final leftTaskPercent:F

.field private final leftTopBounds:Landroid/graphics/Rect;

.field private final leftTopTaskId:I

.field private final rightBottomBounds:Landroid/graphics/Rect;

.field private final rightBottomTaskId:I

.field private final tag:Ljava/lang/String;

.field private final topTaskPercent:F

.field private final visualDividerBounds:Landroid/graphics/Rect;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/util/SplitBounds$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/util/SplitBounds$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/util/SplitBounds;->Companion:Lcom/honeyspace/ui/common/util/SplitBounds$Companion;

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
    sput-boolean v0, Lcom/honeyspace/ui/common/util/SplitBounds;->SUPPORT_SPLIT_BACKGROUND:Z

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "SplitBounds"

    .line 26
    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->tag:Ljava/lang/String;

    .line 27
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskBounds:Landroid/graphics/Rect;

    .line 28
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerBounds:Landroid/graphics/Rect;

    .line 29
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTopBounds:Landroid/graphics/Rect;

    .line 30
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->rightBottomBounds:Landroid/graphics/Rect;

    .line 31
    iput p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTopTaskId:I

    const/4 p1, -0x1

    .line 32
    iput p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->rightBottomTaskId:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 33
    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->topTaskPercent:F

    .line 34
    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTaskPercent:F

    .line 35
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->visualDividerBounds:Landroid/graphics/Rect;

    const/4 v0, 0x1

    .line 36
    iput-boolean v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    const/4 v0, 0x0

    .line 37
    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerWidthPercent:F

    .line 38
    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerHeightPercent:F

    .line 39
    iput p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskId:I

    const/4 p1, 0x0

    .line 40
    iput p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellPosition:I

    .line 41
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskBounds:Landroid/graphics/Rect;

    .line 42
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerBounds:Landroid/graphics/Rect;

    const/high16 p1, 0x3f000000    # 0.5f

    .line 43
    iput p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTopTaskPercent:F

    .line 44
    iput p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellLeftTaskPercent:F

    return-void
.end method

.method public synthetic constructor <init>(IILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, -0x1

    .line 45
    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/util/SplitBounds;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Lcom/android/wm/shell/util/SplitBounds;)V
    .locals 5

    const-string v0, "splitBounds"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "SplitBounds"

    .line 47
    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->tag:Ljava/lang/String;

    .line 48
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskBounds:Landroid/graphics/Rect;

    .line 49
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerBounds:Landroid/graphics/Rect;

    .line 50
    iget-object v0, p1, Lcom/android/wm/shell/util/SplitBounds;->leftTopBounds:Landroid/graphics/Rect;

    const-string v1, "splitBounds.leftTopBounds"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTopBounds:Landroid/graphics/Rect;

    .line 51
    iget v0, p1, Lcom/android/wm/shell/util/SplitBounds;->leftTopTaskId:I

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTopTaskId:I

    .line 52
    iget-object v0, p1, Lcom/android/wm/shell/util/SplitBounds;->rightBottomBounds:Landroid/graphics/Rect;

    const-string v1, "splitBounds.rightBottomBounds"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->rightBottomBounds:Landroid/graphics/Rect;

    .line 53
    iget v0, p1, Lcom/android/wm/shell/util/SplitBounds;->rightBottomTaskId:I

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->rightBottomTaskId:I

    .line 54
    iget-object v0, p1, Lcom/android/wm/shell/util/SplitBounds;->cellTaskBounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_0

    .line 55
    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskBounds:Landroid/graphics/Rect;

    .line 56
    :cond_0
    iget v0, p1, Lcom/android/wm/shell/util/SplitBounds;->cellTaskId:I

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskId:I

    .line 57
    iget v0, p1, Lcom/android/wm/shell/util/SplitBounds;->topTaskPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->topTaskPercent:F

    .line 58
    iget v0, p1, Lcom/android/wm/shell/util/SplitBounds;->leftTaskPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTaskPercent:F

    .line 59
    iget v0, p1, Lcom/android/wm/shell/util/SplitBounds;->cellTopTaskPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTopTaskPercent:F

    .line 60
    iget v0, p1, Lcom/android/wm/shell/util/SplitBounds;->cellLeftTaskPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellLeftTaskPercent:F

    .line 61
    iget-object v0, p1, Lcom/android/wm/shell/util/SplitBounds;->visualDividerBounds:Landroid/graphics/Rect;

    const-string v1, "splitBounds.visualDividerBounds"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->visualDividerBounds:Landroid/graphics/Rect;

    .line 62
    iget-object v0, p1, Lcom/android/wm/shell/util/SplitBounds;->cellDividerBounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_1

    .line 63
    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerBounds:Landroid/graphics/Rect;

    .line 64
    :cond_1
    iget v0, p1, Lcom/android/wm/shell/util/SplitBounds;->cellPosition:I

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellPosition:I

    .line 65
    iget-boolean v0, p1, Lcom/android/wm/shell/util/SplitBounds;->appsStackedVertically:Z

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    .line 66
    iget v0, p1, Lcom/android/wm/shell/util/SplitBounds;->dividerWidthPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerWidthPercent:F

    .line 67
    iget v1, p1, Lcom/android/wm/shell/util/SplitBounds;->dividerHeightPercent:F

    iput v1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerHeightPercent:F

    .line 68
    iget v2, p1, Lcom/android/wm/shell/util/SplitBounds;->cellDividerWidthPercent:F

    iput v2, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerWidthPercent:F

    .line 69
    iget v3, p1, Lcom/android/wm/shell/util/SplitBounds;->cellDividerHeightPercent:F

    iput v3, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerHeightPercent:F

    .line 70
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "\n(Divider Percent) width="

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", height="

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", cellWidth="

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", cellHeight="

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 71
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/ui/common/util/SplitBounds;)V
    .locals 2

    const-string v0, "splitBounds"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "SplitBounds"

    .line 2
    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->tag:Ljava/lang/String;

    .line 3
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskBounds:Landroid/graphics/Rect;

    .line 4
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerBounds:Landroid/graphics/Rect;

    .line 5
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTopBounds:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTopBounds:Landroid/graphics/Rect;

    .line 6
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->rightBottomBounds:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->rightBottomBounds:Landroid/graphics/Rect;

    .line 7
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->topTaskPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->topTaskPercent:F

    .line 8
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTaskPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTaskPercent:F

    .line 9
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->visualDividerBounds:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->visualDividerBounds:Landroid/graphics/Rect;

    .line 10
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerWidthPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerWidthPercent:F

    .line 11
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerHeightPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerHeightPercent:F

    .line 12
    iget-boolean v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    .line 13
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTopTaskId:I

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTopTaskId:I

    .line 14
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->rightBottomTaskId:I

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->rightBottomTaskId:I

    .line 15
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskId:I

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskId:I

    .line 16
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->cellPosition:I

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellPosition:I

    .line 17
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskBounds:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskBounds:Landroid/graphics/Rect;

    .line 18
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerBounds:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerBounds:Landroid/graphics/Rect;

    .line 19
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTopTaskPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTopTaskPercent:F

    .line 20
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->cellLeftTaskPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellLeftTaskPercent:F

    .line 21
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerWidthPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerWidthPercent:F

    .line 22
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerHeightPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerHeightPercent:F

    .line 23
    iget v0, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerWidthPercent:F

    iput v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerWidthPercent:F

    .line 24
    iget p1, p1, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerHeightPercent:F

    iput p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerHeightPercent:F

    return-void
.end method

.method public static final synthetic access$getSUPPORT_SPLIT_BACKGROUND$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/ui/common/util/SplitBounds;->SUPPORT_SPLIT_BACKGROUND:Z

    return v0
.end method


# virtual methods
.method public final getAppsStackedVertically()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    return p0
.end method

.method public final getCellDividerBounds()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerBounds:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getCellDividerHeightPercent()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerHeightPercent:F

    return p0
.end method

.method public final getCellDividerWidthPercent()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerWidthPercent:F

    return p0
.end method

.method public final getCellLeftTaskPercent()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellLeftTaskPercent:F

    return p0
.end method

.method public final getCellPosition()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellPosition:I

    return p0
.end method

.method public final getCellRatio()F
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellLeftTaskPercent:F

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTopTaskPercent:F

    :goto_0
    return p0
.end method

.method public final getCellTaskBounds()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskBounds:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getCellTaskId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskId:I

    return p0
.end method

.method public final getCellTopTaskPercent()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTopTaskPercent:F

    return p0
.end method

.method public final getDividerHeightPercent()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerHeightPercent:F

    return p0
.end method

.method public final getDividerRatio()Lcom/honeyspace/ui/common/util/PercentRatio;
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/honeyspace/ui/common/util/PercentRatio;

    iget v1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerHeightPercent:F

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerWidthPercent:F

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/ui/common/util/PercentRatio;

    iget v1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerHeightPercent:F

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerWidthPercent:F

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    :goto_0
    return-object v0
.end method

.method public final getDividerWidthPercent()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->dividerWidthPercent:F

    return p0
.end method

.method public final getLayoutType(ZI)I
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_4

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-nez p1, :cond_0

    iget p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellPosition:I

    const/16 p2, 0x20

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellPosition:I

    const/16 p2, 0x40

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v0, 0x5

    goto :goto_0

    :cond_1
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-nez p1, :cond_2

    iget p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellPosition:I

    const/16 p2, 0x8

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v0, 0x2

    goto :goto_0

    :cond_2
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-eqz p1, :cond_3

    iget p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellPosition:I

    const/16 p2, 0x10

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v0, 0x3

    goto :goto_0

    :cond_3
    iget-boolean p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-nez p0, :cond_5

    goto :goto_0

    :cond_4
    if-nez p1, :cond_7

    if-ne p2, v1, :cond_6

    :cond_5
    move v0, v1

    :cond_6
    :goto_0
    return v0

    :cond_7
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0
.end method

.method public final getLeftTaskPercent()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTaskPercent:F

    return p0
.end method

.method public final getLeftTopBounds()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTopBounds:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getLeftTopTaskId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTopTaskId:I

    return p0
.end method

.method public final getRightBottomBounds()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->rightBottomBounds:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getRightBottomTaskId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->rightBottomTaskId:I

    return p0
.end method

.method public final getSceneRatio()Lcom/honeyspace/ui/common/util/PercentRatio;
    .locals 4

    iget v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellPosition:I

    if-eqz v0, :cond_7

    const/16 v1, 0x18

    if-eq v0, v1, :cond_5

    const/16 v1, 0x30

    const/4 v2, 0x1

    if-eq v0, v1, :cond_3

    const/16 v1, 0x48

    if-eq v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/honeyspace/ui/common/util/PercentRatio;

    iget v1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->topTaskPercent:F

    int-to-float v2, v2

    iget v3, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerWidthPercent:F

    sub-float/2addr v2, v3

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellLeftTaskPercent:F

    sub-float/2addr v2, p0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/ui/common/util/PercentRatio;

    int-to-float v1, v2

    iget v2, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerHeightPercent:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTopTaskPercent:F

    sub-float/2addr v1, v2

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTaskPercent:F

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    goto :goto_0

    :cond_1
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-eqz v0, :cond_2

    new-instance v0, Lcom/honeyspace/ui/common/util/PercentRatio;

    iget v1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->topTaskPercent:F

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellLeftTaskPercent:F

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    goto :goto_0

    :cond_2
    new-instance v0, Lcom/honeyspace/ui/common/util/PercentRatio;

    int-to-float v1, v2

    iget v2, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerHeightPercent:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTopTaskPercent:F

    sub-float/2addr v1, v2

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTaskPercent:F

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    goto :goto_0

    :cond_3
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-eqz v0, :cond_4

    new-instance v0, Lcom/honeyspace/ui/common/util/PercentRatio;

    iget v1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->topTaskPercent:F

    int-to-float v2, v2

    iget v3, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerWidthPercent:F

    sub-float/2addr v2, v3

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellLeftTaskPercent:F

    sub-float/2addr v2, p0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    goto :goto_0

    :cond_4
    new-instance v0, Lcom/honeyspace/ui/common/util/PercentRatio;

    iget v1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTopTaskPercent:F

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTaskPercent:F

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    goto :goto_0

    :cond_5
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-eqz v0, :cond_6

    new-instance v0, Lcom/honeyspace/ui/common/util/PercentRatio;

    iget v1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->topTaskPercent:F

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellLeftTaskPercent:F

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    goto :goto_0

    :cond_6
    new-instance v0, Lcom/honeyspace/ui/common/util/PercentRatio;

    iget v1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTopTaskPercent:F

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTaskPercent:F

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    goto :goto_0

    :cond_7
    new-instance v0, Lcom/honeyspace/ui/common/util/PercentRatio;

    iget v1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->topTaskPercent:F

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTaskPercent:F

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    :goto_0
    return-object v0
.end method

.method public final getSplitRatio()F
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->appsStackedVertically:Z

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->topTaskPercent:F

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->leftTaskPercent:F

    :goto_0
    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTopTaskPercent()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->topTaskPercent:F

    return p0
.end method

.method public final getVisualDividerBounds()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->visualDividerBounds:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final setCellDividerBounds(Landroid/graphics/Rect;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerBounds:Landroid/graphics/Rect;

    return-void
.end method

.method public final setCellDividerHeightPercent(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerHeightPercent:F

    return-void
.end method

.method public final setCellDividerWidthPercent(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellDividerWidthPercent:F

    return-void
.end method

.method public final setCellTaskBounds(Landroid/graphics/Rect;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/SplitBounds;->cellTaskBounds:Landroid/graphics/Rect;

    return-void
.end method
