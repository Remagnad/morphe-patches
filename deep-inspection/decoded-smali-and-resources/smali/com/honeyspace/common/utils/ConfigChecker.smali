.class public final Lcom/honeyspace/common/utils/ConfigChecker;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final CONFIG_ASSETS_PATHS:I

.field private currentConfig:Landroid/content/res/Configuration;


# direct methods
.method public constructor <init>(Landroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "config"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/ConfigChecker;->currentConfig:Landroid/content/res/Configuration;

    const/high16 p1, -0x80000000

    iput p1, p0, Lcom/honeyspace/common/utils/ConfigChecker;->CONFIG_ASSETS_PATHS:I

    return-void
.end method


# virtual methods
.method public final invoke(Landroid/content/res/Configuration;)Z
    .locals 2

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/utils/ConfigChecker;->currentConfig:Landroid/content/res/Configuration;

    invoke-virtual {v0, p1}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result v0

    new-instance v1, Landroid/content/res/Configuration;

    invoke-direct {v1, p1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput-object v1, p0, Lcom/honeyspace/common/utils/ConfigChecker;->currentConfig:Landroid/content/res/Configuration;

    const p1, 0x40003f04

    iget p0, p0, Lcom/honeyspace/common/utils/ConfigChecker;->CONFIG_ASSETS_PATHS:I

    or-int/2addr p0, p1

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isDarkModeChanged(Landroid/content/res/Configuration;)Z
    .locals 3

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/utils/ConfigChecker;->currentConfig:Landroid/content/res/Configuration;

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0x20

    if-ne p0, v2, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    if-ne p1, v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    xor-int/2addr p0, v0

    return p0
.end method

.method public final isNewDexModeChanged(Landroid/content/res/Configuration;)Z
    .locals 1

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/utils/ConfigChecker;->currentConfig:Landroid/content/res/Configuration;

    iget p0, p0, Landroid/content/res/Configuration;->semDesktopModeEnabled:I

    iget p1, p1, Landroid/content/res/Configuration;->semDesktopModeEnabled:I

    xor-int/2addr p0, p1

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
