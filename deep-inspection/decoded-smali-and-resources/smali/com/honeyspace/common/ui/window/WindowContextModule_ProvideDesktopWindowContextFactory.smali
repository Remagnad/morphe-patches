.class public final Lcom/honeyspace/common/ui/window/WindowContextModule_ProvideDesktopWindowContextFactory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Landroid/content/Context;",
        ">;"
    }
.end annotation


# instance fields
.field private final contextProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowContextModule_ProvideDesktopWindowContextFactory;->contextProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Lcom/honeyspace/common/ui/window/WindowContextModule_ProvideDesktopWindowContextFactory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;)",
            "Lcom/honeyspace/common/ui/window/WindowContextModule_ProvideDesktopWindowContextFactory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/common/ui/window/WindowContextModule_ProvideDesktopWindowContextFactory;

    invoke-direct {v0, p0}, Lcom/honeyspace/common/ui/window/WindowContextModule_ProvideDesktopWindowContextFactory;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static provideDesktopWindowContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/honeyspace/common/ui/window/WindowContextModule;->INSTANCE:Lcom/honeyspace/common/ui/window/WindowContextModule;

    invoke-virtual {v0, p0}, Lcom/honeyspace/common/ui/window/WindowContextModule;->provideDesktopWindowContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public get()Landroid/content/Context;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowContextModule_ProvideDesktopWindowContextFactory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/ui/window/WindowContextModule_ProvideDesktopWindowContextFactory;->provideDesktopWindowContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowContextModule_ProvideDesktopWindowContextFactory;->get()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method
