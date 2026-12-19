.class public final Lcom/honeyspace/common/utils/IconBaseInfo;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final ICON_SIZE_DEFINED_IN_APP_DP:I = 0x30

.field private static final ICON_TEXT_SIZE_COEFFICIENT:F = 0.1f

.field private static final ICON_TEXT_SIZE_MAX_RATIO:F = 1.3f

.field private static final ICON_TEXT_SIZE_MIN_RATIO:F = 0.8f

.field public static final INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

.field private static final densityList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static iconDensity:I

.field private static iconTextSizeRatio:F

.field private static requiredIconSize:I

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/IconBaseInfo;-><init>()V

    sput-object v0, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    const-string v0, "DensityInfo"

    sput-object v0, Lcom/honeyspace/common/utils/IconBaseInfo;->tag:Ljava/lang/String;

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Integer;

    const/16 v1, 0x280

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x1e0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const/16 v2, 0x140

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v0, v3

    const/16 v2, 0xf0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v0, v3

    const/16 v2, 0xd5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v0, v3

    const/16 v2, 0xa0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v0, v3

    const/16 v2, 0x78

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v0, v3

    invoke-static {v0}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/utils/IconBaseInfo;->densityList:Ljava/util/ArrayList;

    const/16 v0, 0x90

    sput v0, Lcom/honeyspace/common/utils/IconBaseInfo;->requiredIconSize:I

    sput v1, Lcom/honeyspace/common/utils/IconBaseInfo;->iconDensity:I

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lcom/honeyspace/common/utils/IconBaseInfo;->iconTextSizeRatio:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final calculateIconDensity(Landroid/content/Context;)I
    .locals 3

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/honeyspace/common/R$dimen;->app_icon_size:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    sput p0, Lcom/honeyspace/common/utils/IconBaseInfo;->requiredIconSize:I

    sget-object p0, Lcom/honeyspace/common/utils/IconBaseInfo;->densityList:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/16 p1, 0x280

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    mul-int/lit8 v1, v0, 0x30

    div-int/lit16 v1, v1, 0xa0

    sget v2, Lcom/honeyspace/common/utils/IconBaseInfo;->requiredIconSize:I

    if-lt v1, v2, :cond_0

    move p1, v0

    goto :goto_0

    :cond_1
    return p1
.end method

.method public final getIconDensity()I
    .locals 0

    sget p0, Lcom/honeyspace/common/utils/IconBaseInfo;->iconDensity:I

    return p0
.end method

.method public final getIconTextSizeRatio()F
    .locals 0

    sget p0, Lcom/honeyspace/common/utils/IconBaseInfo;->iconTextSizeRatio:F

    return p0
.end method

.method public final getRequiredIconSize()I
    .locals 0

    sget p0, Lcom/honeyspace/common/utils/IconBaseInfo;->requiredIconSize:I

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/utils/IconBaseInfo;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setIconDensity(I)V
    .locals 0

    sput p1, Lcom/honeyspace/common/utils/IconBaseInfo;->iconDensity:I

    return-void
.end method

.method public final setIconTextSizeRatio(F)V
    .locals 0

    sput p1, Lcom/honeyspace/common/utils/IconBaseInfo;->iconTextSizeRatio:F

    return-void
.end method

.method public final setRequiredIconSize(I)V
    .locals 0

    sput p1, Lcom/honeyspace/common/utils/IconBaseInfo;->requiredIconSize:I

    return-void
.end method

.method public final updateHoneySpaceIconDensity(Landroid/content/Context;)Z
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/IconBaseInfo;->calculateIconDensity(Landroid/content/Context;)I

    move-result p1

    sget v0, Lcom/honeyspace/common/utils/IconBaseInfo;->iconDensity:I

    const-string v1, " | "

    if-eq p1, v0, :cond_0

    sput p1, Lcom/honeyspace/common/utils/IconBaseInfo;->iconDensity:I

    sget-object p0, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    sget v0, Lcom/honeyspace/common/utils/IconBaseInfo;->requiredIconSize:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "update icon density : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    sget p1, Lcom/honeyspace/common/utils/IconBaseInfo;->requiredIconSize:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "not updated : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final updateHoneySpaceIconTextRatio(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "font_size"

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3dcccccd    # 0.1f

    mul-float/2addr p1, v0

    const v0, 0x3f4ccccd    # 0.8f

    add-float/2addr p1, v0

    const v0, 0x3fa66666    # 1.3f

    cmpl-float v1, v0, p1

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    sput p1, Lcom/honeyspace/common/utils/IconBaseInfo;->iconTextSizeRatio:F

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "update text ratio : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
