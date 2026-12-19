.class public final Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private final commonSettingsDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final contextProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private final quickOptionUtilProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;",
            ">;"
        }
    .end annotation
.end field

.field private final widgetSizeUtilProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;->commonSettingsDataSourceProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;->widgetSizeUtilProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;->quickOptionUtilProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;",
            ">;)",
            "Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;)Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;->commonSettingsDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;->newInstance(Landroid/content/Context;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;)Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;->widgetSizeUtilProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;->injectWidgetSizeUtil(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;)V

    .line 4
    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;->quickOptionUtilProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-static {v0, p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;->injectQuickOptionUtil(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;->get()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object p0

    return-object p0
.end method
