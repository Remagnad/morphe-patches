.class public final Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;",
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

.field private final systemGestureUseCaseProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;",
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
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory_Factory;->systemGestureUseCaseProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;",
            ">;)",
            "Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory_Factory;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;)Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory_Factory;->systemGestureUseCaseProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-static {v0, p0}, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory_Factory;->newInstance(Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;)Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory_Factory;->get()Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;

    move-result-object p0

    return-object p0
.end method
