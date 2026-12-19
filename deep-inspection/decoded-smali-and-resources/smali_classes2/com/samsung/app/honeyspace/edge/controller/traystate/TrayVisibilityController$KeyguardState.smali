.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "KeyguardState"
.end annotation


# instance fields
.field bouncerShowing:Z

.field occluded:Z

.field showing:Z

.field timeStamp:J


# direct methods
.method public constructor <init>(ZZZJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->showing:Z

    iput-boolean p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->occluded:Z

    iput-boolean p3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->bouncerShowing:Z

    iput-wide p4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->timeStamp:J

    return-void
.end method


# virtual methods
.method public updateState(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;)V
    .locals 2

    iget-boolean v0, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->showing:Z

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->showing:Z

    iget-boolean v0, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->occluded:Z

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->occluded:Z

    iget-boolean v0, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->bouncerShowing:Z

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->bouncerShowing:Z

    iget-wide v0, p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->timeStamp:J

    iput-wide v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;->timeStamp:J

    return-void
.end method
