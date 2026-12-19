.class public final Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;",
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

.field private final eventCallbackProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lum/c;",
            ">;"
        }
    .end annotation
.end field

.field private final regionPositionProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/region/RegionPosition;",
            ">;"
        }
    .end annotation
.end field

.field private final taskbarSizeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Ljava/lang/Integer;",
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
            "Lcom/honeyspace/gesture/region/RegionPosition;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lum/c;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;->regionPositionProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;->taskbarSizeProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;->eventCallbackProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/region/RegionPosition;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lum/c;",
            ">;)",
            "Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionPosition;ILum/c;)Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/gesture/region/RegionPosition;",
            "I",
            "Lum/c;",
            ")",
            "Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionPosition;ILum/c;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;->regionPositionProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/region/RegionPosition;

    iget-object v2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;->taskbarSizeProvider:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;->eventCallbackProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lum/c;

    invoke-static {v0, v1, v2, p0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;->newInstance(Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionPosition;ILum/c;)Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector_Factory;->get()Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

    move-result-object p0

    return-object p0
.end method
