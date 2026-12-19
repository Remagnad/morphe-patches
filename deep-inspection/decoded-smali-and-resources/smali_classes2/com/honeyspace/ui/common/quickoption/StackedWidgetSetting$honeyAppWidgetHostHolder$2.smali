.class final Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$honeyAppWidgetHostHolder$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;)V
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$honeyAppWidgetHostHolder$2;->this$0:Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$honeyAppWidgetHostHolder$2;->$context:Landroid/content/Context;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$honeyAppWidgetHostHolder$2;->this$0:Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;->access$getGeneratedComponentManager$p(Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;)Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object v0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$honeyAppWidgetHostHolder$2;->$context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 4
    :goto_0
    invoke-interface {v0, p0}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/honeyspace/ui/common/quickoption/WidgetSettingEntryPoint;

    .line 5
    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/quickoption/WidgetSettingEntryPoint;

    .line 6
    invoke-interface {p0}, Lcom/honeyspace/ui/common/quickoption/WidgetSettingEntryPoint;->getHoneyAppWidgetHostHolder()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$honeyAppWidgetHostHolder$2;->invoke()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    move-result-object p0

    return-object p0
.end method
