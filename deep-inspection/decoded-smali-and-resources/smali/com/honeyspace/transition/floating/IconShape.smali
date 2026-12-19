.class public abstract Lcom/honeyspace/transition/floating/IconShape;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/floating/IconShape$Circle;,
        Lcom/honeyspace/transition/floating/IconShape$Companion;,
        Lcom/honeyspace/transition/floating/IconShape$PathShape;,
        Lcom/honeyspace/transition/floating/IconShape$RoundedSquare;,
        Lcom/honeyspace/transition/floating/IconShape$SimpleRectShape;,
        Lcom/honeyspace/transition/floating/IconShape$Squircle;,
        Lcom/honeyspace/transition/floating/IconShape$TearDrop;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/transition/floating/IconShape$Companion;

.field private static final ICON_VISIBLE_AREA_FACTOR:F = 0.92f

.field private static normalizationScale:F

.field private static shape:Lcom/honeyspace/transition/floating/IconShape;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/transition/floating/IconShape$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/floating/IconShape$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/floating/IconShape;->Companion:Lcom/honeyspace/transition/floating/IconShape$Companion;

    new-instance v0, Lcom/honeyspace/transition/floating/IconShape$Circle;

    invoke-direct {v0}, Lcom/honeyspace/transition/floating/IconShape$Circle;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/floating/IconShape;->shape:Lcom/honeyspace/transition/floating/IconShape;

    const v0, 0x3f6b851f    # 0.92f

    sput v0, Lcom/honeyspace/transition/floating/IconShape;->normalizationScale:F

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getNormalizationScale$cp()F
    .locals 1

    sget v0, Lcom/honeyspace/transition/floating/IconShape;->normalizationScale:F

    return v0
.end method

.method public static final synthetic access$getShape$cp()Lcom/honeyspace/transition/floating/IconShape;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/floating/IconShape;->shape:Lcom/honeyspace/transition/floating/IconShape;

    return-object v0
.end method

.method public static final synthetic access$setNormalizationScale$cp(F)V
    .locals 0

    sput p0, Lcom/honeyspace/transition/floating/IconShape;->normalizationScale:F

    return-void
.end method


# virtual methods
.method public abstract addToPath(Landroid/graphics/Path;FFF)V
.end method

.method public abstract createRevealAnimator(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;FZ)Landroid/animation/Animator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ":",
            "Lcom/honeyspace/transition/floating/ClipPathView;",
            ">(TT;",
            "Landroid/graphics/Rect;",
            "Landroid/graphics/Rect;",
            "FZ)",
            "Landroid/animation/Animator;"
        }
    .end annotation
.end method

.method public abstract drawShape(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
.end method

.method public enableShapeDetection()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
