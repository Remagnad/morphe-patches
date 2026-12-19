.class final Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TextColorAttr"
.end annotation


# instance fields
.field private shadowColor:I

.field private shadowDy:F

.field private shadowRadius:F

.field private textColor:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->textColor:I

    return-void
.end method


# virtual methods
.method public final copyToStyle(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
    .locals 1

    const-string v0, "style"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->textColor:I

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setTextColor(I)V

    iget v0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowColor:I

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setShadowColor(I)V

    iget v0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowDy:F

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setShadowDy(F)V

    iget p0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowRadius:F

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setShadowRadius(F)V

    return-void
.end method

.method public final getShadowColor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowColor:I

    return p0
.end method

.method public final getShadowDy()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowDy:F

    return p0
.end method

.method public final getShadowRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowRadius:F

    return p0
.end method

.method public final getTextColor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->textColor:I

    return p0
.end method

.method public final setShadowColor(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowColor:I

    return-void
.end method

.method public final setShadowDy(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowDy:F

    return-void
.end method

.method public final setShadowRadius(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowRadius:F

    return-void
.end method

.method public final setTextColor(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->textColor:I

    return-void
.end method

.method public final setUp(Landroid/content/Context;ZZLcom/honeyspace/sdk/source/OpenThemeDataSource;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "openThemeDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz p3, :cond_0

    invoke-interface {p4}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result p3

    if-nez p3, :cond_0

    sget p1, Lcom/honeyspace/common/R$integer;->text_shadow_radius:I

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowRadius:F

    sget p1, Lcom/honeyspace/common/R$integer;->text_shadow_dy:I

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowDy:F

    sget-object p1, Lcom/honeyspace/sdk/source/entity/ThemeItem;->TEXT_SHADOW_COLOR:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {p4, p1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadColor(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowColor:I

    sget-object p1, Lcom/honeyspace/sdk/source/entity/ThemeItem;->HOME_TITLE_COLOR:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {p4, p1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadColor(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->textColor:I

    return-void

    :cond_0
    const-string p3, "res"

    invoke-static {v0, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->setUpDarkColor(Landroid/content/Context;ZLandroid/content/res/Resources;)V

    return-void
.end method

.method public final setUpDarkColor(Landroid/content/Context;ZLandroid/content/res/Resources;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "res"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    sget p2, Lcom/honeyspace/common/R$color;->text_dark_color:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p2

    goto :goto_0

    :cond_0
    sget p2, Lcom/honeyspace/common/R$color;->text_color:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p2

    :goto_0
    iput p2, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->textColor:I

    sget p2, Lcom/honeyspace/common/R$integer;->text_shadow_radius:I

    invoke-virtual {p3, p2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowRadius:F

    sget p2, Lcom/honeyspace/common/R$integer;->text_shadow_dy:I

    invoke-virtual {p3, p2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowDy:F

    sget p2, Lcom/honeyspace/common/R$color;->text_shadow_color:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->shadowColor:I

    return-void
.end method
