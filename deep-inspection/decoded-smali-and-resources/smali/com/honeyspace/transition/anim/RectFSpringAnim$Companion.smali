.class public final Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/anim/RectFSpringAnim;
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
    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getCURRENT_SCALE_INTERPOLATOR()Landroid/view/animation/PathInterpolator;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->access$getCURRENT_SCALE_INTERPOLATOR$cp()Landroid/view/animation/PathInterpolator;

    move-result-object p0

    return-object p0
.end method
