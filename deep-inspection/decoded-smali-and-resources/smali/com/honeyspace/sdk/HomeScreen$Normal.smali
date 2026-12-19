.class public final Lcom/honeyspace/sdk/HomeScreen$Normal;
.super Lcom/honeyspace/sdk/HomeScreen;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/NormalMode;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HomeScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Normal"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

.field private static final needToUpdateDimColor:Z

.field private static final reapplyState:Lcom/honeyspace/sdk/HomeScreen$Normal;

.field private static final stateToBack:Lcom/honeyspace/sdk/HomeScreen$Normal;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-direct {v0}, Lcom/honeyspace/sdk/HomeScreen$Normal;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sput-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->stateToBack:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sput-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->reapplyState:Lcom/honeyspace/sdk/HomeScreen$Normal;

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
.method public getMaxY(Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F
    .locals 0

    const-string p0, "res"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "backgroundUtils"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget p0, Lcom/honeyspace/sdk/R$integer;->wallpaper_view_blur_normal_max_y:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-float p0, p0

    return p0
.end method

.method public getNeedToUpdateDimColor()Z
    .locals 0

    sget-boolean p0, Lcom/honeyspace/sdk/HomeScreen$Normal;->needToUpdateDimColor:Z

    return p0
.end method

.method public getReapplyState()Lcom/honeyspace/sdk/HomeScreen$Normal;
    .locals 0

    .line 2
    sget-object p0, Lcom/honeyspace/sdk/HomeScreen$Normal;->reapplyState:Lcom/honeyspace/sdk/HomeScreen$Normal;

    return-object p0
.end method

.method public bridge synthetic getReapplyState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/sdk/HomeScreen$Normal;->getReapplyState()Lcom/honeyspace/sdk/HomeScreen$Normal;

    move-result-object p0

    return-object p0
.end method

.method public getStateToBack()Lcom/honeyspace/sdk/HomeScreen$Normal;
    .locals 0

    .line 2
    sget-object p0, Lcom/honeyspace/sdk/HomeScreen$Normal;->stateToBack:Lcom/honeyspace/sdk/HomeScreen$Normal;

    return-object p0
.end method

.method public bridge synthetic getStateToBack()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/sdk/HomeScreen$Normal;->getStateToBack()Lcom/honeyspace/sdk/HomeScreen$Normal;

    move-result-object p0

    return-object p0
.end method
