.class public final Lcom/honeyspace/ui/common/iconview/IconView$scaleAnimator$1;
.super Landroid/util/Property;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/IconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;",
        "Ljava/lang/Float;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/IconView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/IconView;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/iconview/IconView;",
            "Ljava/lang/Class<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$scaleAnimator$1;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    const-string p1, "scaleAnimator"

    invoke-direct {p0, p2, p1}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public get(Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;)Ljava/lang/Float;
    .locals 0

    const-string p0, "property"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->getScale()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/IconView$scaleAnimator$1;->get(Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public set(Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;F)V
    .locals 1

    const-string v0, "property"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->setScale(F)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$scaleAnimator$1;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/IconView$scaleAnimator$1;->set(Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;F)V

    return-void
.end method
