.class public final Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$7;
.super Landroidx/dynamicanimation/animation/o;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/anim/RectFAnimation;-><init>(Landroid/graphics/RectF;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/dynamicanimation/animation/o;"
    }
.end annotation


# instance fields
.field final synthetic $receiver$inlined:Lcom/honeyspace/transition/anim/RectFAnimation;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/honeyspace/transition/anim/RectFAnimation;)V
    .locals 0

    iput-object p2, p0, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$7;->$receiver$inlined:Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-direct {p0, p1}, Landroidx/dynamicanimation/animation/o;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getValue(Ljava/lang/Object;)F
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/RectF;",
            ")F"
        }
    .end annotation

    check-cast p1, Landroid/graphics/RectF;

    iget p0, p1, Landroid/graphics/RectF;->bottom:F

    return p0
.end method

.method public setValue(Ljava/lang/Object;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/RectF;",
            "F)V"
        }
    .end annotation

    check-cast p1, Landroid/graphics/RectF;

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFAnimation$special$$inlined$springAnimation$7;->$receiver$inlined:Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-static {p0, p1}, Lcom/honeyspace/transition/anim/RectFAnimation;->access$onUpdate(Lcom/honeyspace/transition/anim/RectFAnimation;Landroid/graphics/RectF;)V

    return-void
.end method
