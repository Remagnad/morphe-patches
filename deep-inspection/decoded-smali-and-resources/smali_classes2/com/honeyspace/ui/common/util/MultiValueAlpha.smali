.class public final Lcom/honeyspace/ui/common/util/MultiValueAlpha;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;,
        Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion;
    }
.end annotation


# static fields
.field public static final ALPHA_CUTOFF_THRESHOLD:F = 0.01f

.field public static final Companion:Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion;

.field private static final VALUE:Landroid/util/FloatProperty;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/FloatProperty<",
            "Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mView:Landroid/view/View;

.field private final properties:[Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

.field private updateVisibility:Z

.field private validMask:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->Companion:Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion;

    new-instance v0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion$VALUE$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion$VALUE$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->VALUE:Landroid/util/FloatProperty;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;I)V
    .locals 3

    const-string v0, "mView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->mView:Landroid/view/View;

    new-array p1, p2, [Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    const/4 v1, 0x1

    shl-int/2addr v1, v0

    iget v2, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->validMask:I

    or-int/2addr v2, v1

    iput v2, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->validMask:I

    new-instance v2, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

    invoke-direct {v2, p0, v1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;-><init>(Lcom/honeyspace/ui/common/util/MultiValueAlpha;I)V

    aput-object v2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iput-object p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->properties:[Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

    return-void
.end method

.method public static final synthetic access$getMView$p(Lcom/honeyspace/ui/common/util/MultiValueAlpha;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->mView:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getProperties$p(Lcom/honeyspace/ui/common/util/MultiValueAlpha;)[Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->properties:[Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

    return-object p0
.end method

.method public static final synthetic access$getUpdateVisibility$p(Lcom/honeyspace/ui/common/util/MultiValueAlpha;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->updateVisibility:Z

    return p0
.end method

.method public static final synthetic access$getVALUE$cp()Landroid/util/FloatProperty;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->VALUE:Landroid/util/FloatProperty;

    return-object v0
.end method

.method public static final synthetic access$getValidMask$p(Lcom/honeyspace/ui/common/util/MultiValueAlpha;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->validMask:I

    return p0
.end method

.method public static final synthetic access$setValidMask$p(Lcom/honeyspace/ui/common/util/MultiValueAlpha;I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->validMask:I

    return-void
.end method


# virtual methods
.method public final getProperty(I)Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->properties:[Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public final setUpdateVisibility(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->updateVisibility:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->properties:[Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "toString(this)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
