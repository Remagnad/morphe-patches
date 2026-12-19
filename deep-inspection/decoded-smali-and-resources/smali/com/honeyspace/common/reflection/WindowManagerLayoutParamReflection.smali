.class public final Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;
.super Lcom/honeyspace/common/reflection/AbstractBaseReflection;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    return-void
.end method


# virtual methods
.method public getBaseClassName()Ljava/lang/String;
    .locals 0

    const-string p0, "android.view.WindowManager$LayoutParams"

    return-object p0
.end method

.method public final getTypeEdgeOverlay()I
    .locals 2

    const-string v0, "SEM_TYPE_EDGE_OVERLAY"

    const/16 v1, 0x8b2

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getIntStaticValue(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public final getTypeNaviPanel()I
    .locals 2

    const-string v0, "TYPE_NAVIGATION_BAR_PANEL"

    const/16 v1, 0x7e8

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getIntStaticValue(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method
