.class public final Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;",
        ">;"
    }
.end annotation


# instance fields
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
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;->widgetSizeUtilProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;->quickOptionUtilProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectQuickOptionUtil(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    return-void
.end method

.method public static injectWidgetSizeUtil(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->widgetSizeUtil:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;->widgetSizeUtilProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;->injectWidgetSizeUtil(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;->quickOptionUtilProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;->injectQuickOptionUtil(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;)V

    return-void
.end method
