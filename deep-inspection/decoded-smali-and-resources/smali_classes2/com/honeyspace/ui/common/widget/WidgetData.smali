.class public final Lcom/honeyspace/ui/common/widget/WidgetData;
.super Lcom/honeyspace/ui/common/widget/BaseData;
.source "SourceFile"


# instance fields
.field private final hasPreviewLayout:Z

.field private final providerInfo:Landroid/appwidget/AppWidgetProviderInfo;


# direct methods
.method public constructor <init>(Landroid/appwidget/AppWidgetProviderInfo;)V
    .locals 10

    const-string v0, "providerInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v6, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const-string v0, "providerInfo.provider"

    invoke-static {v6, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object v7

    const-string v0, "providerInfo.profile"

    invoke-static {v7, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v8, 0xf

    const/4 v9, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v9}, Lcom/honeyspace/ui/common/widget/BaseData;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;Landroid/content/ComponentName;Landroid/os/UserHandle;ILkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetData;->providerInfo:Landroid/appwidget/AppWidgetProviderInfo;

    iget p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->previewLayout:I

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/honeyspace/ui/common/widget/WidgetData;->hasPreviewLayout:Z

    return-void
.end method


# virtual methods
.method public final getHasPreviewLayout()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/widget/WidgetData;->hasPreviewLayout:Z

    return p0
.end method

.method public final getProviderInfo()Landroid/appwidget/AppWidgetProviderInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetData;->providerInfo:Landroid/appwidget/AppWidgetProviderInfo;

    return-object p0
.end method
