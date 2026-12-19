.class public final Lcom/honeyspace/transition/data/LowEndTransitionParams;
.super Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/data/LowEndTransitionParams$Companion;
    }
.end annotation


# static fields
.field private static final APP_ENTER_EXIT_RADIUS_MAX_VALUE:F = 590.0f

.field private static final APP_ENTER_EXIT_RADIUS_MID_VALUE:F = 156.0f

.field private static final APP_EXIT_WINDOW_SCALE_WITHOUT_ICON_VALUE:F = 0.7f

.field public static final Companion:Lcom/honeyspace/transition/data/LowEndTransitionParams$Companion;

.field private static final DURATION_117_MS:I = 0x75

.field private static final DURATION_150_MS:I = 0x96

.field private static final DURATION_200_MS:I = 0xc8

.field private static final DURATION_250_MS:I = 0xfa

.field private static final DURATION_75_MS:I = 0x4b

.field private static final DURATION_DELAY_100_MS:I = 0x64

.field private static final DURATION_DELAY_50_MS:I = 0x32

.field private static final DURATION_DELAY_62_MS:I = 0x3e

.field private static final ENTER_HOME_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final ENTER_RADIUS_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final ENTER_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final ENTER_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final ENTER_WINDOW_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_ADAPTIVE_WINDOW_ALPHA_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_HOME_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_WALLPAPER_BLUR_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_WINDOW_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_WINDOW_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final HOME_SCALED_VALUE:F = 0.9f

.field private static final MAX_VALUE:F = 1.0f

.field private static final MIN_VALUE:F = 0.0f

.field private static final NO_DURATION_DELAY_MS:I = 0x0

.field private static final UPPER_BOUND_FOR_WIDGET_BACKGROUND:F = 0.9f

.field private static final UPPER_BOUND_FOR_WIDGET_WINDOW:F = 0.6f

.field private static final WALLPAPER_SCALED_MAX_VALUE:F = 1.1f

.field private static final WALLPAPER_SCALED_MIN_VALUE:F = 1.0f

.field private static final WIDGET_WINDOW_FROM_RADIUS:F = 20.0f

.field private static final WIDGET_WINDOW_TO_RADIUS:F = 26.0f

.field private static final WINDOW_SCALED_VALUE:F = 0.95f


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/honeyspace/transition/data/LowEndTransitionParams$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/data/LowEndTransitionParams$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->Companion:Lcom/honeyspace/transition/data/LowEndTransitionParams$Companion;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e6147ae    # 0.22f

    const v2, 0x3e8f5c29    # 0.28f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->ENTER_RADIUS_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ea8f5c3    # 0.33f

    invoke-direct {v0, v1, v3, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->ENTER_WINDOW_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v2, 0x3f2b851f    # 0.67f

    invoke-direct {v0, v1, v3, v2, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->ENTER_HOME_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v1, v3, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->ENTER_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v1, v3, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->ENTER_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v2, 0x3dcccccd    # 0.1f

    invoke-direct {v0, v1, v3, v2, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_WINDOW_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v5, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v1, v3, v5, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_WINDOW_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v6, 0x3e2e147b    # 0.17f

    invoke-direct {v0, v6, v6, v5, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_ADAPTIVE_WINDOW_ALPHA_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v5, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v1, v3, v5, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_HOME_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v1, v3, v2, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v1, v3, v2, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3f19999a    # 0.6f

    const v2, 0x3f547ae1    # 0.83f

    invoke-direct {v0, v1, v3, v2, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_WALLPAPER_BLUR_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;-><init>()V

    invoke-direct {p0}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap()V

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->initValue()V

    invoke-virtual {p0, p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->initAnimationOptions(Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;)V

    return-void
.end method

.method private final initAnimationPropertyMap()V
    .locals 16

    const/16 v1, 0x2081

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v3, -0x40800000    # -1.0f

    const/16 v4, 0x32

    const/4 v5, 0x0

    .line 1
    sget-object v7, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v6

    move-object/from16 v0, p0

    .line 2
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x481

    const v10, 0x44138000    # 590.0f

    const/high16 v11, 0x431c0000    # 156.0f

    const/16 v12, 0x96

    const/4 v13, 0x0

    .line 3
    sget-object v14, Lcom/honeyspace/transition/data/LowEndTransitionParams;->ENTER_RADIUS_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    move-object/from16 v8, p0

    .line 4
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x1081

    const/16 v4, 0xfa

    .line 5
    sget-object v15, Lcom/honeyspace/transition/data/LowEndTransitionParams;->ENTER_WINDOW_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    move-object v6, v15

    .line 6
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x281

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/16 v12, 0x32

    .line 7
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 8
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x2009

    const/16 v4, 0x32

    const/16 v5, 0x32

    .line 9
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v6

    .line 10
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x409

    const v10, 0x44138000    # 590.0f

    const/high16 v11, 0x431c0000    # 156.0f

    const/16 v12, 0xc8

    const/16 v13, 0x32

    move-object v14, v15

    .line 11
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x1009

    const/high16 v10, -0x40800000    # -1.0f

    const/high16 v11, -0x40800000    # -1.0f

    const/16 v12, 0xfa

    const/4 v13, 0x0

    .line 12
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x209

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    .line 13
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v6

    .line 14
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x205

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    const/16 v12, 0x32

    .line 15
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 16
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x1011

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f666666    # 0.9f

    const/16 v4, 0xfa

    .line 17
    sget-object v6, Lcom/honeyspace/transition/data/LowEndTransitionParams;->ENTER_HOME_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 18
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x211

    const/16 v12, 0xc8

    .line 19
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 20
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x1101

    const v3, 0x3f8ccccd    # 1.1f

    .line 21
    sget-object v6, Lcom/honeyspace/transition/data/LowEndTransitionParams;->ENTER_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 22
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x241

    const/high16 v10, -0x40800000    # -1.0f

    const/high16 v11, -0x40800000    # -1.0f

    const/16 v12, 0x64

    .line 23
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 24
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v1, 0x8001

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v3, -0x40800000    # -1.0f

    .line 25
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v6

    .line 26
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x10201

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    const/16 v12, 0x3e

    const/16 v13, 0x3e

    .line 27
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 28
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v1, 0x20201

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v4, 0x4b

    .line 29
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v6

    .line 30
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x20401

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/16 v12, 0xfa

    const/4 v13, 0x0

    .line 31
    sget-object v15, Lcom/honeyspace/transition/data/LowEndTransitionParams;->ENTER_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    move-object v14, v15

    .line 32
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v1, 0x60001

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v3, -0x40800000    # -1.0f

    const/16 v4, 0xfa

    move-object v6, v15

    .line 33
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v1, 0xa0001

    .line 34
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v1, 0x120001

    .line 35
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v1, 0x220001

    .line 36
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x400201

    const/16 v12, 0x3e

    const/16 v13, 0x3e

    .line 37
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 38
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v1, 0x400401

    const/high16 v2, 0x41a00000    # 20.0f

    const/high16 v3, 0x41d00000    # 26.0f

    .line 39
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x2082

    const/high16 v10, -0x40800000    # -1.0f

    const/high16 v11, -0x40800000    # -1.0f

    const/16 v12, 0xfa

    const/4 v13, 0x0

    .line 40
    sget-object v6, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_WINDOW_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    move-object v14, v6

    .line 41
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x482

    const/4 v2, 0x0

    const v3, 0x44138000    # 590.0f

    .line 42
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x1082

    .line 43
    sget-object v15, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_WINDOW_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    move-object v14, v15

    .line 44
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x282

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/16 v4, 0x96

    const/16 v5, 0x32

    .line 45
    sget-object v6, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_ADAPTIVE_WINDOW_ALPHA_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 46
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x200a

    const/16 v12, 0x64

    .line 47
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 48
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x40a

    const/4 v2, 0x0

    const/high16 v3, -0x40800000    # -1.0f

    const/16 v4, 0x64

    const/4 v5, 0x0

    .line 49
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v6

    .line 50
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x100a

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f733333    # 0.95f

    const/16 v4, 0xfa

    move-object v6, v15

    .line 51
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x500a

    const/high16 v2, -0x40800000    # -1.0f

    const v3, 0x3f333333    # 0.7f

    .line 52
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x20a

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    const/16 v12, 0x75

    const/16 v13, 0x64

    .line 53
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 54
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x420a

    const/high16 v3, -0x40800000    # -1.0f

    const/16 v4, 0x64

    const/16 v5, 0x32

    .line 55
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v6

    .line 56
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x206

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 57
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 58
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x1012

    const v2, 0x3f666666    # 0.9f

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v4, 0xfa

    const/4 v5, 0x0

    .line 59
    sget-object v6, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_HOME_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 60
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x1102

    const v10, 0x3f8ccccd    # 1.1f

    const/16 v12, 0xfa

    .line 61
    sget-object v14, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 62
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v1, 0x1008002

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v3, -0x40800000    # -1.0f

    .line 63
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v6

    .line 64
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x1010202

    const/4 v10, 0x0

    const/4 v12, 0x0

    .line 65
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 66
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v1, 0x1020202

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/16 v4, 0xc8

    .line 67
    sget-object v15, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    move-object v6, v15

    .line 68
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x820202

    const v11, 0x3f666666    # 0.9f

    .line 69
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 70
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x1400202

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    const/16 v12, 0xc8

    move-object v14, v15

    .line 71
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v1, 0xc00202

    const/4 v2, 0x0

    const v3, 0x3f19999a    # 0.6f

    const/4 v4, 0x0

    .line 72
    invoke-virtual {v7}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v6

    .line 73
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x1060002

    const/high16 v10, -0x40800000    # -1.0f

    const/high16 v11, -0x40800000    # -1.0f

    const/16 v12, 0xfa

    .line 74
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x10a0002

    .line 75
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x1120002

    .line 76
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x1220002

    .line 77
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x242

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v3, -0x40800000    # -1.0f

    const/16 v4, 0xfa

    .line 78
    sget-object v6, Lcom/honeyspace/transition/data/LowEndTransitionParams;->EXIT_WALLPAPER_BLUR_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 79
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    return-void
.end method

.method private final initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V
    .locals 3

    const/high16 p0, -0x40800000    # -1.0f

    cmpg-float v0, p2, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_1

    .line 80
    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getFromMap()Landroid/util/SparseArray;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1
    cmpg-float p0, p3, p0

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    if-nez v1, :cond_3

    .line 81
    sget-object p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getToMap()Landroid/util/SparseArray;

    move-result-object p0

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_3
    const/4 p0, -0x1

    if-eq p4, p0, :cond_4

    .line 82
    sget-object p2, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getDurationMap()Landroid/util/SparseIntArray;

    move-result-object p2

    invoke-virtual {p2, p1, p4}, Landroid/util/SparseIntArray;->put(II)V

    :cond_4
    if-eq p5, p0, :cond_5

    .line 83
    sget-object p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getDelayMap()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, p1, p5}, Landroid/util/SparseIntArray;->put(II)V

    :cond_5
    if-eqz p6, :cond_6

    .line 84
    sget-object p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getInterpolatorMap()Landroid/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0, p1, p6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_6
    return-void
.end method


# virtual methods
.method public final getType()Ljava/lang/String;
    .locals 0

    const-string p0, "LowEnd"

    return-object p0
.end method
