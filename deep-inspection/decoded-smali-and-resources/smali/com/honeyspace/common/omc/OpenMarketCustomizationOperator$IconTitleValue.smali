.class public final Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IconTitleValue"
.end annotation


# instance fields
.field private icon:Landroid/graphics/Bitmap;

.field private iconPackage:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getIcon()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->icon:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final getIconPackage()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->iconPackage:Ljava/lang/String;

    return-object p0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->title:Ljava/lang/String;

    return-object p0
.end method

.method public final isValid()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->iconPackage:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->title:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final setIcon(Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->icon:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final setIconPackage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->iconPackage:Ljava/lang/String;

    return-void
.end method

.method public final setTitle(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->title:Ljava/lang/String;

    return-void
.end method
