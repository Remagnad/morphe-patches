.class public final Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion$VALUE$1;
.super Landroid/util/FloatProperty;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/util/MultiValueAlpha;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/FloatProperty<",
        "Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "value"

    invoke-direct {p0, v0}, Landroid/util/FloatProperty;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public get(Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;)Ljava/lang/Float;
    .locals 0

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->getValue()F

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion$VALUE$1;->get(Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public setValue(Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;F)V
    .locals 0

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->setValue(F)V

    :cond_0
    return-void
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;F)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion$VALUE$1;->setValue(Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;F)V

    return-void
.end method
