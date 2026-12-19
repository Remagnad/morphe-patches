.class public final enum Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ScrollState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

.field public static final enum DRAGGING:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

.field public static final enum IDLE:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

.field public static final enum SETTLING:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->IDLE:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->DRAGGING:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->SETTLING:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->IDLE:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    const-string v1, "DRAGGING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->DRAGGING:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    const-string v1, "SETTLING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->SETTLING:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    invoke-static {}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->$values()[Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->$VALUES:[Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;
    .locals 1

    const-class v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->$VALUES:[Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    return-object v0
.end method
