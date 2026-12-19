.class public final Lcom/honeyspace/sdk/HomeScreen$Drag;
.super Lcom/honeyspace/sdk/HomeScreen;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HomeScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Drag"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

.field private static final capturedBlurFactor:F

.field private static final needToUpdateDimColor:Z

.field private static final supportWhiteBg:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/HomeScreen$Drag;

    invoke-direct {v0}, Lcom/honeyspace/sdk/HomeScreen$Drag;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lcom/honeyspace/sdk/HomeScreen$Drag;->capturedBlurFactor:F

    return-void
.end method

.method private constructor <init>()V
    .locals 6

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/sdk/HomeScreen;-><init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyState;ILkotlin/jvm/internal/f;)V

    return-void
.end method


# virtual methods
.method public getBlurFactor(Lcom/honeyspace/sdk/BackgroundUtils;)F
    .locals 1

    const-string p0, "backgroundUtils"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    const/4 v0, 0x1

    invoke-static {p1, p0, v0, p0}, Lcom/honeyspace/sdk/BackgroundUtils$DefaultImpls;->useHomeUpBlurFactor$default(Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;ILjava/lang/Object;)Z

    move-result p0

    const/high16 v0, 0x3f000000    # 0.5f

    if-eqz p0, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/BackgroundUtils;->getHomeUpBlurFactor()F

    move-result p0

    mul-float/2addr v0, p0

    :cond_0
    return v0
.end method

.method public getCapturedBlurFactor()F
    .locals 0

    sget p0, Lcom/honeyspace/sdk/HomeScreen$Drag;->capturedBlurFactor:F

    return p0
.end method

.method public getNeedToUpdateDimColor()Z
    .locals 0

    sget-boolean p0, Lcom/honeyspace/sdk/HomeScreen$Drag;->needToUpdateDimColor:Z

    return p0
.end method

.method public getSupportWhiteBg()Z
    .locals 0

    sget-boolean p0, Lcom/honeyspace/sdk/HomeScreen$Drag;->supportWhiteBg:Z

    return p0
.end method
