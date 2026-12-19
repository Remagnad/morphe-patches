.class public final Lcom/honeyspace/transition/data/LowestEndTransitionParams;
.super Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/data/LowestEndTransitionParams$Companion;
    }
.end annotation


# static fields
.field private static final APP_ENTER_EXIT_RADIUS_MAX_VALUE:F = 590.0f

.field private static final APP_ENTER_EXIT_RADIUS_MID_VALUE:F = 156.0f

.field private static final APP_ENTER_WINDOW_SCALE_START_VALUE:F = 0.7f

.field private static final APP_EXIT_WINDOW_RADIUS_VALUE:F = 110.0f

.field private static final APP_EXIT_WINDOW_SCALE_WITHOUT_ICON_VALUE:F = 0.7f

.field private static final APP_WINDOW_PRE_ALPHA_FOR_PERFORMANCE:F = 0.1f

.field public static final Companion:Lcom/honeyspace/transition/data/LowestEndTransitionParams$Companion;

.field private static final DURATION_100_MS:I = 0x64

.field private static final DURATION_125_MS:I = 0x7d

.field private static final DURATION_50_MS:I = 0x32

.field private static final DURATION_75_MS:I = 0x4b

.field private static final DURATION_DELAY_62_MS:I = 0x3e

.field private static final ENTER_RADIUS_CROP_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final ENTER_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final ENTER_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_ALPHA_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_CROP_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_HOME_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_RADIUS_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_SCALE_WITHOUT_ICON_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final EXIT_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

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
    .locals 8

    new-instance v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/data/LowestEndTransitionParams$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->Companion:Lcom/honeyspace/transition/data/LowestEndTransitionParams$Companion;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ea8f5c3    # 0.33f

    const/4 v2, 0x0

    const v3, 0x3f2b851f    # 0.67f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->ENTER_RADIUS_CROP_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v5, 0x3e2e147b    # 0.17f

    const/high16 v6, 0x3f400000    # 0.75f

    const v7, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v5, v6, v7, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v1, v2, v2, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->ENTER_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_RADIUS_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v5, v5, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_CROP_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v1, v2, v7, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v6, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v1, v2, v6, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_SCALE_WITHOUT_ICON_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/high16 v6, 0x3f000000    # 0.5f

    invoke-direct {v0, v7, v6, v6, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_ALPHA_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v5, v5, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_HOME_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v3, 0x3dcccccd    # 0.1f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v1, v2, v2, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->ENTER_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;-><init>()V

    invoke-direct {p0}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap()V

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->initValue()V

    invoke-virtual {p0, p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->initAnimationOptions(Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;)V

    return-void
.end method

.method private final initAnimationPropertyMap()V
    .locals 15

    const/16 v1, 0x2009

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v3, -0x40800000    # -1.0f

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 1
    sget-object v12, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->ENTER_RADIUS_CROP_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    move-object v0, p0

    move-object v6, v12

    .line 2
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v7, 0x409

    const v8, 0x44138000    # 590.0f

    const/high16 v9, 0x431c0000    # 156.0f

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v6, p0

    .line 3
    invoke-direct/range {v6 .. v12}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v1, 0x1009

    const v2, 0x3f333333    # 0.7f

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v4, 0x7d

    .line 4
    sget-object v6, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 5
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v8, 0x209

    const v9, 0x3dcccccd    # 0.1f

    const/high16 v10, 0x3f800000    # 1.0f

    const/16 v11, 0x32

    const/4 v12, 0x0

    .line 6
    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v13

    move-object v7, p0

    .line 7
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v2, 0x205

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    .line 8
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v7

    move-object v1, p0

    .line 9
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x1011

    const v11, 0x3f666666    # 0.9f

    const/16 v12, 0x7d

    const/4 v13, 0x0

    .line 10
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    move-object v8, p0

    .line 11
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v2, 0x211

    const/high16 v3, -0x40800000    # -1.0f

    const/high16 v4, -0x40800000    # -1.0f

    .line 12
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v7

    .line 13
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x1101

    const v11, 0x3f8ccccd    # 1.1f

    .line 14
    sget-object v14, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->ENTER_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 15
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v2, 0x241

    .line 16
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v7

    .line 17
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x8001

    const/high16 v10, -0x40800000    # -1.0f

    const/high16 v11, -0x40800000    # -1.0f

    .line 18
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 19
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v2, 0x10201

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const/16 v6, 0x3e

    .line 20
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v7

    .line 21
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x20201

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/16 v12, 0x4b

    .line 22
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 23
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v2, 0x20401

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/16 v5, 0x7d

    const/4 v6, 0x0

    .line 24
    sget-object v14, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->ENTER_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    move-object v7, v14

    .line 25
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v8, 0x60001

    const/high16 v9, -0x40800000    # -1.0f

    const/high16 v10, -0x40800000    # -1.0f

    const/16 v11, 0x7d

    const/4 v12, 0x0

    move-object v7, p0

    move-object v13, v14

    .line 26
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v8, 0xa0001

    .line 27
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v8, 0x120001

    .line 28
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v8, 0x220001

    .line 29
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v2, 0x400201

    const/16 v5, 0x3e

    const/16 v6, 0x3e

    .line 30
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v7

    .line 31
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v8, 0x400401

    const/high16 v9, 0x41a00000    # 20.0f

    const/high16 v10, 0x41d00000    # 26.0f

    move-object v7, p0

    .line 32
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v2, 0x200a

    const/high16 v3, -0x40800000    # -1.0f

    const/high16 v4, -0x40800000    # -1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 33
    sget-object v7, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_CROP_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 34
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x40a

    const/high16 v10, 0x42dc0000    # 110.0f

    const/high16 v11, -0x40800000    # -1.0f

    const/4 v13, 0x0

    .line 35
    sget-object v14, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_RADIUS_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    move-object v8, p0

    .line 36
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v2, 0x100a

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3f733333    # 0.95f

    const/16 v5, 0x7d

    .line 37
    sget-object v7, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 38
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x500a

    const/high16 v10, -0x40800000    # -1.0f

    const v11, 0x3f333333    # 0.7f

    const/16 v12, 0x7d

    .line 39
    sget-object v14, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_SCALE_WITHOUT_ICON_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 40
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v2, 0x20a

    const/4 v4, 0x0

    .line 41
    sget-object v7, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_ALPHA_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 42
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x420a

    const/high16 v11, -0x40800000    # -1.0f

    const/16 v12, 0x64

    .line 43
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 44
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v2, 0x206

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    .line 45
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v7

    .line 46
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x1012

    const v10, 0x3f666666    # 0.9f

    const/high16 v11, 0x3f800000    # 1.0f

    const/16 v12, 0x7d

    .line 47
    sget-object v14, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_HOME_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 48
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v2, 0x1102

    const v3, 0x3f8ccccd    # 1.1f

    const/16 v5, 0x7d

    .line 49
    sget-object v7, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_WALLPAPER_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    .line 50
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const/16 v9, 0x242

    const/high16 v10, -0x40800000    # -1.0f

    const/high16 v11, -0x40800000    # -1.0f

    const/4 v12, 0x0

    .line 51
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 52
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v2, 0x1008002

    const/high16 v3, -0x40800000    # -1.0f

    const/high16 v4, -0x40800000    # -1.0f

    .line 53
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v7

    .line 54
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v9, 0x1010202

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    .line 55
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v14

    .line 56
    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v2, 0x1020202

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/16 v5, 0x4b

    .line 57
    sget-object v14, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->EXIT_WIDGET_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    move-object v7, v14

    .line 58
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v8, 0x820202

    const/4 v9, 0x0

    const v10, 0x3f666666    # 0.9f

    const/4 v11, 0x0

    .line 59
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v13

    move-object v7, p0

    .line 60
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v8, 0x1400202

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/16 v11, 0x4b

    move-object v13, v14

    .line 61
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v2, 0xc00202

    const/4 v3, 0x0

    const v4, 0x3f19999a    # 0.6f

    const/4 v5, 0x0

    .line 62
    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object v7

    .line 63
    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v8, 0x1060002

    const/high16 v9, -0x40800000    # -1.0f

    const/high16 v10, -0x40800000    # -1.0f

    const/16 v11, 0x7d

    move-object v7, p0

    .line 64
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v8, 0x10a0002

    .line 65
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v8, 0x1120002

    .line 66
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

    const v8, 0x1220002

    .line 67
    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/transition/data/LowestEndTransitionParams;->initAnimationPropertyMap(IFFIILandroid/view/animation/Interpolator;)V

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

    .line 68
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

    .line 69
    sget-object p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getToMap()Landroid/util/SparseArray;

    move-result-object p0

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_3
    const/4 p0, -0x1

    if-eq p4, p0, :cond_4

    .line 70
    sget-object p2, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getDurationMap()Landroid/util/SparseIntArray;

    move-result-object p2

    invoke-virtual {p2, p1, p4}, Landroid/util/SparseIntArray;->put(II)V

    :cond_4
    if-eq p5, p0, :cond_5

    .line 71
    sget-object p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getDelayMap()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, p1, p5}, Landroid/util/SparseIntArray;->put(II)V

    :cond_5
    if-eqz p6, :cond_6

    .line 72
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

    const-string p0, "LowestEnd"

    return-object p0
.end method
