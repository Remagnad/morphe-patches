.class public abstract Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerModule;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/Module;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract bindGestureTouchEventTracker(Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;)Lcom/honeyspace/ui/common/gesture/GestureTouchEventTracker;
    .annotation runtime Ldagger/Binds;
    .end annotation

    .annotation runtime Ljavax/inject/Singleton;
    .end annotation
.end method
