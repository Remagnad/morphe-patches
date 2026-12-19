.class public final Lfk/a;
.super Lcom/honeyspace/common/reflection/AbstractBaseReflection;
.source "SourceFile"


# instance fields
.field public e:I

.field public h:I

.field public i:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)I
    .locals 1

    const-string v0, "privateFlags"

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getNormalValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public final b(Landroid/view/WindowManager$LayoutParams;I)V
    .locals 1

    const-string v0, "privateFlags"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->setNormalValue(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final getBaseClassName()Ljava/lang/String;
    .locals 0

    const-string p0, "android.view.WindowManager$LayoutParams"

    return-object p0
.end method

.method public final loadStaticFields()V
    .locals 2

    const-string v0, "SEM_TYPE_EDGE_OVERLAY"

    const/16 v1, 0x8b2

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getIntStaticValue(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lfk/a;->e:I

    const-string v0, "PRIVATE_FLAG_UNRESTRICTED_GESTURE_EXCLUSION"

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getIntStaticValue(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lfk/a;->i:I

    const-string v0, "EXTENSION_FLAG_SHOULD_NOT_AFFECT_LIGHT_BAR_APPEARANCE"

    const/high16 v1, 0x400000

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getIntStaticValue(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lfk/a;->h:I

    return-void
.end method
