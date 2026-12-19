.class public Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$Companion;,
        Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$DeviceType;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$Companion;


# instance fields
.field private iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

.field private layoutInfo:Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;

.field private final windowBounds$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->Companion:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZZ)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$windowBounds$2;

    invoke-direct {v0, p1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$windowBounds$2;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->windowBounds$delegate:Lmm/d;

    sget-object v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->Companion:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v0, p1, v1, p2, p3}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$Companion;->getLayoutInfo(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;ZZ)Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->layoutInfo:Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getIconStyleInfo()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-void
.end method


# virtual methods
.method public getIconStyleInfo()Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-object p0
.end method

.method public final getLayoutInfo()Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->layoutInfo:Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;

    return-object p0
.end method

.method public final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->windowBounds$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method public setIconStyleInfo(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-void
.end method

.method public final setLayoutInfo(Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->layoutInfo:Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;

    return-void
.end method
