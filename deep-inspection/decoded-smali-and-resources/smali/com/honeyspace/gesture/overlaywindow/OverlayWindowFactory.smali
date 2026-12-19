.class public final Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final context:Landroid/content/Context;

.field private overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

.field private final systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemGestureUseCase"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    return-void
.end method


# virtual methods
.method public final create(I)Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;
    .locals 2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    new-instance p1, Lcom/honeyspace/gesture/overlaywindow/SGestureOverlayWindowImpl;

    iget-object v0, p0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-direct {p1, v0, v1}, Lcom/honeyspace/gesture/overlaywindow/SGestureOverlayWindowImpl;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;->overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;->overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    return-object p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;->context:Landroid/content/Context;

    return-object p0
.end method
