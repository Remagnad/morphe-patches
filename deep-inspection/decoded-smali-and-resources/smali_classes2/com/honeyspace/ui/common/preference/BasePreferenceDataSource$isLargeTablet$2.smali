.class final Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$isLargeTablet$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;-><init>(Landroid/content/Context;Ljava/lang/String;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$isLargeTablet$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Boolean;
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$isLargeTablet$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 3
    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$isLargeTablet$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 4
    iget-object v2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$isLargeTablet$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->xdpi:F

    .line 5
    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$isLargeTablet$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->ydpi:F

    int-to-float v0, v0

    div-float/2addr v0, v2

    mul-float/2addr v0, v0

    int-to-float v1, v1

    div-float/2addr v1, p0

    mul-float/2addr v1, v1

    add-float/2addr v1, v0

    float-to-double v0, v1

    .line 6
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p0, v0

    const/high16 v0, 0x41600000    # 14.0f

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$isLargeTablet$2;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
