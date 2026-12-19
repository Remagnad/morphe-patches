.class public abstract Lcom/honeyspace/sdk/HomeScreen;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/HoneyState;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/HomeScreen$AddWidget;,
        Lcom/honeyspace/sdk/HomeScreen$AddWidgetFolder;,
        Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;,
        Lcom/honeyspace/sdk/HomeScreen$AppPicker;,
        Lcom/honeyspace/sdk/HomeScreen$ApplicationLaunch;,
        Lcom/honeyspace/sdk/HomeScreen$CreateStackWidgetList;,
        Lcom/honeyspace/sdk/HomeScreen$Drag;,
        Lcom/honeyspace/sdk/HomeScreen$Edit;,
        Lcom/honeyspace/sdk/HomeScreen$EditStackWidgetList;,
        Lcom/honeyspace/sdk/HomeScreen$FolderSelect;,
        Lcom/honeyspace/sdk/HomeScreen$Grid;,
        Lcom/honeyspace/sdk/HomeScreen$Normal;,
        Lcom/honeyspace/sdk/HomeScreen$OpenFolder;,
        Lcom/honeyspace/sdk/HomeScreen$OpenPopupFolder;,
        Lcom/honeyspace/sdk/HomeScreen$PopupFolderSelect;,
        Lcom/honeyspace/sdk/HomeScreen$Select;,
        Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;,
        Lcom/honeyspace/sdk/HomeScreen$Transition;,
        Lcom/honeyspace/sdk/HomeScreen$WidgetList;
    }
.end annotation


# instance fields
.field private final capturedBlurFactor:F

.field private final name:Lcom/honeyspace/sdk/HoneyScreen$Name;

.field private final reapplyState:Lcom/honeyspace/sdk/HoneyState;

.field private final stateToBack:Lcom/honeyspace/sdk/HoneyState;

.field private final supportWhiteBg:Z


# direct methods
.method private constructor <init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyState;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/sdk/HomeScreen;->name:Lcom/honeyspace/sdk/HoneyScreen$Name;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/sdk/HomeScreen;->stateToBack:Lcom/honeyspace/sdk/HoneyState;

    .line 5
    iput-object p3, p0, Lcom/honeyspace/sdk/HomeScreen;->reapplyState:Lcom/honeyspace/sdk/HoneyState;

    const/4 p1, 0x1

    .line 6
    iput-boolean p1, p0, Lcom/honeyspace/sdk/HomeScreen;->supportWhiteBg:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyState;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    .line 7
    sget-object p1, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    .line 8
    sget-object p2, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    .line 9
    sget-object p3, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    :cond_2
    const/4 p4, 0x0

    .line 10
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/HomeScreen;-><init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyState;Lkotlin/jvm/internal/f;)V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyState;Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/HomeScreen;-><init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyState;)V

    return-void
.end method


# virtual methods
.method public getBlurFactor(Lcom/honeyspace/sdk/BackgroundUtils;)F
    .locals 0

    const-string p0, "backgroundUtils"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public getCapturedBlurFactor()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HomeScreen;->capturedBlurFactor:F

    return p0
.end method

.method public getDimColor(Lcom/honeyspace/sdk/BackgroundUtils;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneyState$DefaultImpls;->getDimColor(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/BackgroundUtils;)I

    move-result p0

    return p0
.end method

.method public getDimColorResourceId(Lcom/honeyspace/sdk/BackgroundUtils;)I
    .locals 0

    const-string p0, "backgroundUtils"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget p0, Lcom/honeyspace/sdk/R$color;->normal_dim_color:I

    return p0
.end method

.method public getDimFactor(Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/sdk/HoneyState$DefaultImpls;->getDimFactor(Lcom/honeyspace/sdk/HoneyState;Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F

    move-result p0

    return p0
.end method

.method public getMaxY(Landroid/content/res/Resources;Lcom/honeyspace/sdk/BackgroundUtils;)F
    .locals 0

    const-string p0, "res"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "backgroundUtils"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget p0, Lcom/honeyspace/sdk/R$integer;->wallpaper_view_blur_max_y:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-float p0, p0

    return p0
.end method

.method public final getName()Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/HomeScreen;->name:Lcom/honeyspace/sdk/HoneyScreen$Name;

    return-object p0
.end method

.method public getNeedToUpdateDimColor()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyState$DefaultImpls;->getNeedToUpdateDimColor(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result p0

    return p0
.end method

.method public getNeedToUpdateProperty()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyState$DefaultImpls;->getNeedToUpdateProperty(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result p0

    return p0
.end method

.method public getReapplyState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/HomeScreen;->reapplyState:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public getScreenName()Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/HomeScreen;->name:Lcom/honeyspace/sdk/HoneyScreen$Name;

    return-object p0
.end method

.method public getStateToBack()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/HomeScreen;->stateToBack:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public getSupportWhiteBg()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/HomeScreen;->supportWhiteBg:Z

    return p0
.end method

.method public supportHomeUpBlur()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyState$DefaultImpls;->supportHomeUpBlur(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result p0

    return p0
.end method

.method public supportHomeUpDim()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyState$DefaultImpls;->supportHomeUpDim(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result p0

    return p0
.end method
