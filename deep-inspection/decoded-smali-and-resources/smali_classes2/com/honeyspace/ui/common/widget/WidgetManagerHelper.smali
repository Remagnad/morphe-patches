.class public final Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/widget/WidgetManagerHelper$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/widget/WidgetManagerHelper$Companion;

.field public static final OPTION_APPWIDGET_DARK_MODE_STATUS:Ljava/lang/String; = "darkModeStatus"

.field public static final OPTION_APPWIDGET_DEFAULT_CELL_HEIGHT:Ljava/lang/String; = "defaultCellHeight"

.field public static final OPTION_APPWIDGET_HOME_GRID:Ljava/lang/String; = "hsHomeGrid"

.field public static final OPTION_APPWIDGET_ICON_BITMAP_SIZE:Ljava/lang/String; = "appWidgetIconBitmapSize"

.field public static final SKIP_WIDGET_CONFIGURE_METADATA_NAME:Ljava/lang/String; = "com.sec.android.app.skipWidgetConfigure"


# instance fields
.field private final appWidgetManager:Landroid/appwidget/AppWidgetManager;

.field private final context:Landroid/content/Context;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->Companion:Lcom/honeyspace/ui/common/widget/WidgetManagerHelper$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->context:Landroid/content/Context;

    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p1

    const-string v0, "getInstance(context)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->appWidgetManager:Landroid/appwidget/AppWidgetManager;

    return-void
.end method


# virtual methods
.method public final bindAppWidgetIdIfAllowed(ILandroid/appwidget/AppWidgetProviderInfo;Landroid/os/Bundle;)Z
    .locals 1

    const-string v0, "info"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->appWidgetManager:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {p2}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object v0

    iget-object p2, p2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p0, p1, v0, p2, p3}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/os/UserHandle;Landroid/content/ComponentName;Landroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getLauncherAppWidgetInfo(ILandroid/graphics/Point;)Landroid/appwidget/AppWidgetProviderInfo;
    .locals 1

    const-string v0, "targetGrid"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->appWidgetManager:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {v0, p1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->Companion:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->context:Landroid/content/Context;

    invoke-virtual {v0, p0, p1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;->fromProviderInfo(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
