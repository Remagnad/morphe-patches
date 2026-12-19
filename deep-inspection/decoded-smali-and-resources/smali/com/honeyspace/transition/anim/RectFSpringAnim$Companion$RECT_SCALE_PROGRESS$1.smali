.class public final Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion$RECT_SCALE_PROGRESS$1;
.super Landroidx/dynamicanimation/animation/o;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/anim/RectFSpringAnim;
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


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "rectScaleProgress"

    invoke-direct {p0, v0}, Landroidx/dynamicanimation/animation/o;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getValue(Lcom/honeyspace/transition/anim/RectFSpringAnim;)F
    .locals 0

    const-string p0, "object"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-static {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->access$getCurrentScaleProgress$p(Lcom/honeyspace/transition/anim/RectFSpringAnim;)F

    move-result p0

    return p0
.end method

.method public bridge synthetic getValue(Ljava/lang/Object;)F
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/transition/anim/RectFSpringAnim;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion$RECT_SCALE_PROGRESS$1;->getValue(Lcom/honeyspace/transition/anim/RectFSpringAnim;)F

    move-result p0

    return p0
.end method

.method public setValue(Lcom/honeyspace/transition/anim/RectFSpringAnim;F)V
    .locals 0

    const-string p0, "object"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-static {p1, p2}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->access$setCurrentScaleProgress$p(Lcom/honeyspace/transition/anim/RectFSpringAnim;F)V

    .line 3
    invoke-static {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->access$onUpdate(Lcom/honeyspace/transition/anim/RectFSpringAnim;)V

    return-void
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;F)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/transition/anim/RectFSpringAnim;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion$RECT_SCALE_PROGRESS$1;->setValue(Lcom/honeyspace/transition/anim/RectFSpringAnim;F)V

    return-void
.end method
