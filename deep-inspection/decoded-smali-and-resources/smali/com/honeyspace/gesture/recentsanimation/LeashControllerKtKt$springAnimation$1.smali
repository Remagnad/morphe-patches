.class public final Lcom/honeyspace/gesture/recentsanimation/LeashControllerKtKt$springAnimation$1;
.super Landroidx/dynamicanimation/animation/o;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentsanimation/LeashControllerKtKt;->springAnimation(Ljava/lang/String;Ljava/lang/Object;Lum/c;Lum/e;Lum/c;)Landroidx/dynamicanimation/animation/q;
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
.field final synthetic $getter:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field final synthetic $onUpdate:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field final synthetic $setter:Lum/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/e;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Lum/c;Lum/e;Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lum/c;",
            "Lum/e;",
            "Lum/c;",
            ")V"
        }
    .end annotation

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/LeashControllerKtKt$springAnimation$1;->$getter:Lum/c;

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/LeashControllerKtKt$springAnimation$1;->$setter:Lum/e;

    iput-object p4, p0, Lcom/honeyspace/gesture/recentsanimation/LeashControllerKtKt$springAnimation$1;->$onUpdate:Lum/c;

    invoke-direct {p0, p1}, Landroidx/dynamicanimation/animation/o;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getValue(Ljava/lang/Object;)F
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)F"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashControllerKtKt$springAnimation$1;->$getter:Lum/c;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method

.method public setValue(Ljava/lang/Object;F)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;F)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashControllerKtKt$springAnimation$1;->$setter:Lum/e;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashControllerKtKt$springAnimation$1;->$onUpdate:Lum/c;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
