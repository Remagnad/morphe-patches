.class public final Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/util/MultiValueAlpha;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getVALUE()Landroid/util/FloatProperty;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/FloatProperty<",
            "Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->access$getVALUE$cp()Landroid/util/FloatProperty;

    move-result-object p0

    return-object p0
.end method
