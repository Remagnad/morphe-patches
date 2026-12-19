.class public abstract Lcom/honeyspace/ui/common/taskbar/TaskbarControllerModule;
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
.method public abstract binds(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lcom/honeyspace/common/ui/taskbar/TaskbarController;
    .annotation runtime Ldagger/Binds;
    .end annotation
.end method
