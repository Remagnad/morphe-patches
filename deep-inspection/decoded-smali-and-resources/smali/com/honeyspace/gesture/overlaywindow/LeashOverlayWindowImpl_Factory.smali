.class public final Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;",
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

.field private final launchTaskHelperProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/LaunchTaskHelper;",
            ">;"
        }
    .end annotation
.end field

.field private final topTaskUseCaseProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/LaunchTaskHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;->launchTaskHelperProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;->topTaskUseCaseProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/LaunchTaskHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;",
            ">;)",
            "Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;->launchTaskHelperProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;->topTaskUseCaseProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-static {v0, v1, p0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;->newInstance(Landroid/content/Context;Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl_Factory;->get()Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    move-result-object p0

    return-object p0
.end method
