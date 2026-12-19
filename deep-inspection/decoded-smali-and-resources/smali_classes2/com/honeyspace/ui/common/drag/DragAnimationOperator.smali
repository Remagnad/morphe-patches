.class public interface abstract Lcom/honeyspace/ui/common/drag/DragAnimationOperator;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;,
        Lcom/honeyspace/ui/common/drag/DragAnimationOperator$DefaultImpls;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->$$INSTANCE:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    return-void
.end method


# virtual methods
.method public abstract finish()V
.end method

.method public abstract getDownTouchRawPos()Landroid/graphics/PointF;
.end method

.method public abstract isDragAnimRunning()Z
.end method

.method public abstract startDrag(Ljava/util/ArrayList;FLum/a;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/ui/common/drag/DragItem;",
            ">;F",
            "Lum/a;",
            ")V"
        }
    .end annotation
.end method
