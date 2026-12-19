.class public final Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;
.super Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$Companion;

.field private static final DEFAULT_EASYMODE_PHONE_WORKSPACE_GRID:Landroid/graphics/Point;

.field private static final DEFAULT_PHONE_WORKSPACE_GRID:Landroid/graphics/Point;


# instance fields
.field private containerHeight:I

.field private final defaultGrid:Landroid/graphics/Point;

.field private iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

.field private final phoneIconPadding$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->Companion:Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$Companion;

    new-instance v0, Landroid/graphics/Point;

    const/4 v1, 0x5

    const/4 v2, 0x4

    invoke-direct {v0, v2, v1}, Landroid/graphics/Point;-><init>(II)V

    sput-object v0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->DEFAULT_PHONE_WORKSPACE_GRID:Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    const/4 v1, 0x3

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    sput-object v0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->DEFAULT_EASYMODE_PHONE_WORKSPACE_GRID:Landroid/graphics/Point;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Z)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    new-instance p2, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$phoneIconPadding$2;

    invoke-direct {p2, p0}, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$phoneIconPadding$2;-><init>(Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->phoneIconPadding$delegate:Lmm/d;

    if-eqz p3, :cond_0

    sget-object p2, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->DEFAULT_EASYMODE_PHONE_WORKSPACE_GRID:Landroid/graphics/Point;

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->DEFAULT_PHONE_WORKSPACE_GRID:Landroid/graphics/Point;

    :goto_0
    iput-object p2, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->defaultGrid:Landroid/graphics/Point;

    sget-object p3, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFlipModel()Z

    move-result p3

    const/4 v0, 0x0

    if-eqz p3, :cond_1

    new-instance p3, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;

    invoke-direct {p3, p1}, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p2, v0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    goto :goto_1

    :cond_1
    new-instance p3, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;

    invoke-direct {p3, p1}, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p2, v0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->getPhoneIconPadding()Landroid/graphics/Point;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconPadding(Landroid/graphics/Point;)V

    :goto_1
    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    sget p1, Lcom/honeyspace/ui/common/R$fraction;->container_height:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getAvailableHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->containerHeight:I

    return-void
.end method

.method public static final synthetic access$getDEFAULT_EASYMODE_PHONE_WORKSPACE_GRID$cp()Landroid/graphics/Point;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->DEFAULT_EASYMODE_PHONE_WORKSPACE_GRID:Landroid/graphics/Point;

    return-object v0
.end method

.method public static final synthetic access$getDEFAULT_PHONE_WORKSPACE_GRID$cp()Landroid/graphics/Point;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->DEFAULT_PHONE_WORKSPACE_GRID:Landroid/graphics/Point;

    return-object v0
.end method

.method private final getPhoneIconPadding()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->phoneIconPadding$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Point;

    return-object p0
.end method


# virtual methods
.method public getContainerHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->containerHeight:I

    return p0
.end method

.method public getIconStyleInfo()Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-object p0
.end method

.method public setContainerHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->containerHeight:I

    return-void
.end method

.method public setIconStyleInfo(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-void
.end method
