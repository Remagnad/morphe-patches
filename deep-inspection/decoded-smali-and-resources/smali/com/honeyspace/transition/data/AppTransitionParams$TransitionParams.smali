.class public abstract Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/data/AppTransitionParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "TransitionParams"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;
    }
.end annotation


# static fields
.field private static final ACCEL_1_5:Landroid/view/animation/Interpolator;

.field private static final ACCEL_4:Landroid/view/animation/Interpolator;

.field public static final CLOSING_TRANSITION_DURATION_MS:I = 0xfa

.field public static final Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

.field private static final EXAGGERATED_EASE$delegate:Lmm/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/d;"
        }
    .end annotation
.end field

.field public static final FLAG_ADAPTIVE_WINDOW:I = 0x80

.field public static final FLAG_ALPHA:I = 0x200

.field public static final FLAG_APP_ENTER:I = 0x1

.field public static final FLAG_APP_EXIT:I = 0x2

.field public static final FLAG_APP_ICON:I = 0x4

.field public static final FLAG_APP_WINDOW:I = 0x8

.field public static final FLAG_BACKKEY:I = 0x1000000

.field public static final FLAG_BLUR:I = 0x40

.field public static final FLAG_CROP:I = 0x2000

.field public static final FLAG_DIM:I = 0x20

.field public static final FLAG_DX:I = 0x40000

.field public static final FLAG_DY:I = 0x80000

.field public static final FLAG_GESTURE:I = 0x800000

.field public static final FLAG_HEIGHT:I = 0x200000

.field public static final FLAG_HOME:I = 0x10

.field public static final FLAG_RADIUS:I = 0x400

.field public static final FLAG_SCALE:I = 0x1000

.field public static final FLAG_WALLPAPER:I = 0x100

.field public static final FLAG_WIDGET:I = 0x10000

.field public static final FLAG_WIDGET_ANIM:I = 0x8000

.field public static final FLAG_WIDGET_BACKGROUND:I = 0x20000

.field public static final FLAG_WIDGET_WINDOW:I = 0x400000

.field public static final FLAG_WIDTH:I = 0x100000

.field public static final FLAG_WITHOUT_ICON:I = 0x4000

.field public static final INVALID_FLOAT_VALUE:F = -1.0f

.field public static final INVALID_VALUE:I = -0x1

.field private static final LINEAR:Landroid/view/animation/Interpolator;

.field public static final MAX_NUM_TASKS:I = 0x5

.field public static final NO_MATCHING_ID:I = -0x80000000

.field public static final RADIUS_DURATION_MS:J = 0x177L

.field public static final STATUS_BAR_TRANSITION_DURATION:I = 0x78

.field public static final STATUS_BAR_TRANSITION_PRE_DELAY:I = 0x60

.field private static final delayMap:Landroid/util/SparseIntArray;

.field private static final durationMap:Landroid/util/SparseIntArray;

.field private static final fromMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final interpolatorMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/animation/Interpolator;",
            ">;"
        }
    .end annotation
.end field

.field private static final toMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private APP_CLOSE_APP_EXIT_ALPHA_DURATION_MS:J

.field private APP_CLOSE_APP_EXIT_ALPHA_FROM:F

.field public APP_CLOSE_APP_EXIT_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_APP_EXIT_ALPHA_START_DELAY_MS:J

.field private APP_CLOSE_APP_EXIT_ALPHA_TO:F

.field private APP_CLOSE_APP_EXIT_CROP_DURATION_MS:J

.field private APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_DURATION_MS:J

.field public APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_START_DELAY_MS:J

.field public APP_CLOSE_APP_EXIT_CROP_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_APP_EXIT_CROP_START_DELAY_MS:J

.field private APP_CLOSE_APP_EXIT_RADIUS_DURATION_MS:J

.field private APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_DURATION_MS:J

.field private APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_FROM:F

.field public APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_START_DELAY_MS:J

.field private APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_TO:F

.field private APP_CLOSE_APP_EXIT_RADIUS_FROM:F

.field public APP_CLOSE_APP_EXIT_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_APP_EXIT_RADIUS_START_DELAY_MS:J

.field private APP_CLOSE_APP_EXIT_RADIUS_TO:F

.field private APP_CLOSE_APP_EXIT_SCALE_DURATION_MS:J

.field private APP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_DURATION_MS:J

.field public APP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field public APP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS:J

.field private APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM:F

.field public APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS:J

.field private APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO:F

.field private APP_CLOSE_APP_WINDOW_EXIT_SCALE_FROM:F

.field private APP_CLOSE_APP_WINDOW_EXIT_SCALE_TO:F

.field private APP_CLOSE_BLUR_ALPHA_DURATION_MS:J

.field public APP_CLOSE_BLUR_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_HOME_ENTER_ICON_ALPHA_DURATION_MS:J

.field private APP_CLOSE_HOME_ENTER_ICON_ALPHA_FROM:F

.field public APP_CLOSE_HOME_ENTER_ICON_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_HOME_ENTER_ICON_ALPHA_START_DELAY_MS:J

.field private APP_CLOSE_HOME_ENTER_ICON_ALPHA_TO:F

.field private APP_CLOSE_HOME_ENTER_SCALE_DURATION_MS:J

.field private APP_CLOSE_HOME_ENTER_SCALE_FROM:F

.field public APP_CLOSE_HOME_ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_HOME_ENTER_SCALE_TO:F

.field private APP_CLOSE_WALLPAPER_ENTER_SCALE_DURATION_MS:J

.field private APP_CLOSE_WALLPAPER_ENTER_SCALE_FROM:F

.field public APP_CLOSE_WALLPAPER_ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_WALLPAPER_ENTER_SCALE_START_DELAY_MS:J

.field private APP_CLOSE_WALLPAPER_ENTER_SCALE_TO:F

.field private APP_CLOSE_WITHOUT_ICON_ALPHA_DURATION_MS:J

.field public APP_CLOSE_WITHOUT_ICON_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_WITHOUT_ICON_ALPHA_START_DELAY:J

.field private APP_CLOSE_WITHOUT_ICON_RADIUS_FROM:F

.field private APP_CLOSE_WITHOUT_ICON_SCALE_DURATION_MS:J

.field private APP_CLOSE_WITHOUT_ICON_SCALE_FROM:F

.field public APP_CLOSE_WITHOUT_ICON_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_CLOSE_WITHOUT_ICON_SCALE_START_DELAY_MS:J

.field private APP_CLOSE_WITHOUT_ICON_SCALE_TO:F

.field private APP_OPEN_APP_ENTER_ALPHA_DURATION_MS:J

.field private APP_OPEN_APP_ENTER_ALPHA_FROM:F

.field public APP_OPEN_APP_ENTER_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_APP_ENTER_ALPHA_START_DELAY_MS:J

.field private APP_OPEN_APP_ENTER_ALPHA_TO:F

.field private APP_OPEN_APP_ENTER_CROP_DURATION_MS:J

.field private APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_DURATION_MS:J

.field public APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_START_DELAY_MS:J

.field public APP_OPEN_APP_ENTER_CROP_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_APP_ENTER_CROP_START_DELAY_MS:J

.field private APP_OPEN_APP_ENTER_RADIUS_DURATION_MS:J

.field private APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_DURATION_MS:J

.field private APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_FROM:F

.field public APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_START_DELAY_MS:J

.field private APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_TO:F

.field private APP_OPEN_APP_ENTER_RADIUS_FROM:F

.field public APP_OPEN_APP_ENTER_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_APP_ENTER_RADIUS_START_DELAY_MS:J

.field private APP_OPEN_APP_ENTER_RADIUS_TO:F

.field private APP_OPEN_APP_ENTER_SCALE_DURATION_MS:J

.field private APP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_DURATION_MS:J

.field public APP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field public APP_OPEN_APP_ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS:J

.field private APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM:F

.field public APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS:J

.field private APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO:F

.field private APP_OPEN_APP_WINDOW_ENTER_SCALE_FROM:F

.field private APP_OPEN_APP_WINDOW_ENTER_SCALE_TO:F

.field private APP_OPEN_BLUR_ALPHA_DURATION_MS:J

.field private APP_OPEN_BLUR_ALPHA_START_DELAY_MS:J

.field private APP_OPEN_HOME_EXIT_ALPHA_DURATION_MS:J

.field public APP_OPEN_HOME_EXIT_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_HOME_EXIT_DIM_DURATION_MS:J

.field public APP_OPEN_HOME_EXIT_DIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_HOME_EXIT_ICON_ALPHA_DURATION_MS:J

.field private APP_OPEN_HOME_EXIT_ICON_ALPHA_FROM:F

.field public APP_OPEN_HOME_EXIT_ICON_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_HOME_EXIT_ICON_ALPHA_TO:F

.field private APP_OPEN_HOME_EXIT_SCALE_DURATION_MS:J

.field private APP_OPEN_HOME_EXIT_SCALE_FROM:F

.field public APP_OPEN_HOME_EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_HOME_EXIT_SCALE_TO:F

.field private APP_OPEN_WALLPAPER_EXIT_SCALE_DURATION_MS:J

.field private APP_OPEN_WALLPAPER_EXIT_SCALE_FROM:F

.field public APP_OPEN_WALLPAPER_EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_WALLPAPER_EXIT_SCALE_TO:F

.field private APP_OPEN_WITHOUT_ICON_SCALE_FROM:F

.field public APP_OPEN_WITHOUT_ICON_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private APP_OPEN_WITHOUT_ICON_SCALE_TO:F

.field private APP_RADIUS_STANDARD_WIDTH:I

.field private WIDGET_CLOSE_WIDGET_ALPHA_DELAY_KEY:J

.field private WIDGET_CLOSE_WIDGET_ALPHA_DURATION_MS_KEY:J

.field private WIDGET_CLOSE_WIDGET_ALPHA_FROM_KEY:F

.field public WIDGET_CLOSE_WIDGET_ALPHA_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

.field private WIDGET_CLOSE_WIDGET_ALPHA_TO_KEY:F

.field private WIDGET_CLOSE_WIDGET_ANIM_DURATION_MS:J

.field public WIDGET_CLOSE_WIDGET_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DELAY_KEY:J

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DURATION_MS_KEY:J

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_FROM_KEY:F

.field public WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_GESTURE:Landroid/view/animation/Interpolator;

.field public WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_LOWER_GESTURE:F

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_TO_KEY:F

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_UPPER_GESTURE:F

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_DX_DELAY_KEY:J

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_DX_DURATION_MS_KEY:J

.field public WIDGET_CLOSE_WIDGET_BACKGROUND_DX_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_DY_DELAY_KEY:J

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_DY_DURATION_MS_KEY:J

.field public WIDGET_CLOSE_WIDGET_BACKGROUND_DY_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DELAY_KEY:J

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DURATION_MS_KEY:J

.field public WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DELAY_KEY:J

.field private WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DURATION_MS_KEY:J

.field public WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

.field private WIDGET_CLOSE_WINDOW_ALPHA_DELAY_KEY:J

.field private WIDGET_CLOSE_WINDOW_ALPHA_DURATION_MS_KEY:J

.field private WIDGET_CLOSE_WINDOW_ALPHA_FROM_KEY:F

.field public WIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_GESTURE:Landroid/view/animation/Interpolator;

.field public WIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

.field private WIDGET_CLOSE_WINDOW_ALPHA_LOWER_GESTURE:F

.field private WIDGET_CLOSE_WINDOW_ALPHA_TO_KEY:F

.field private WIDGET_CLOSE_WINDOW_ALPHA_UPPER_GESTURE:F

.field private WIDGET_OPEN_WIDGET_ALPHA_DELAY:J

.field private WIDGET_OPEN_WIDGET_ALPHA_DURATION_MS:J

.field private WIDGET_OPEN_WIDGET_ALPHA_FROM:F

.field public WIDGET_OPEN_WIDGET_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private WIDGET_OPEN_WIDGET_ALPHA_TO:F

.field private WIDGET_OPEN_WIDGET_ANIM_DURATION_MS:J

.field public WIDGET_OPEN_WIDGET_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DELAY:J

.field private WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DURATION_MS:J

.field private WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_FROM:F

.field public WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_TO:F

.field private WIDGET_OPEN_WIDGET_BACKGROUND_DX_DELAY:J

.field private WIDGET_OPEN_WIDGET_BACKGROUND_DX_DURATION_MS:J

.field public WIDGET_OPEN_WIDGET_BACKGROUND_DX_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private WIDGET_OPEN_WIDGET_BACKGROUND_DY_DELAY:J

.field private WIDGET_OPEN_WIDGET_BACKGROUND_DY_DURATION_MS:J

.field public WIDGET_OPEN_WIDGET_BACKGROUND_DY_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DELAY:J

.field private WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DURATION_MS:J

.field public WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DELAY:J

.field private WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DURATION_MS:J

.field private WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_FROM:F

.field public WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_TO:F

.field private WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DELAY:J

.field private WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DURATION_MS:J

.field public WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private WIDGET_OPEN_WINDOW_ALPHA_DELAY:J

.field private WIDGET_OPEN_WINDOW_ALPHA_DURATION_MS:J

.field private WIDGET_OPEN_WINDOW_ALPHA_FROM:F

.field public WIDGET_OPEN_WINDOW_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private WIDGET_OPEN_WINDOW_ALPHA_TO:F

.field private WIDGET_OPEN_WINDOW_RADIUS_DELAY:J

.field private WIDGET_OPEN_WINDOW_RADIUS_DURATION_MS:J

.field private WIDGET_OPEN_WINDOW_RADIUS_FROM:F

.field public WIDGET_OPEN_WINDOW_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private WIDGET_OPEN_WINDOW_RADIUS_TO:F

.field private appAdaptiveIconAnimEnabled:Z

.field private appEnterLauncherContentAnimEnabled:Z

.field private appEnterWidgetAnimEnabled:Z

.field private appExitLauncherContentAnimEnabled:Z

.field private appExitWidgetAnimEnabled:Z

.field private appTransitionDimAndBlurEnabled:Z

.field private floatingIconViewEnabled:Z

.field private wallpaperScaleAnimEnabled:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->interpolatorMap:Landroid/util/SparseArray;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->fromMap:Landroid/util/SparseArray;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->toMap:Landroid/util/SparseArray;

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->durationMap:Landroid/util/SparseIntArray;

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->delayMap:Landroid/util/SparseIntArray;

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->LINEAR:Landroid/view/animation/Interpolator;

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    sput-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->ACCEL_1_5:Landroid/view/animation/Interpolator;

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {v0, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    sput-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->ACCEL_4:Landroid/view/animation/Interpolator;

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion$EXAGGERATED_EASE$2;->INSTANCE:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion$EXAGGERATED_EASE$2;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->EXAGGERATED_EASE$delegate:Lmm/d;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x5a0

    iput v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_RADIUS_STANDARD_WIDTH:I

    return-void
.end method

.method public static final synthetic access$getACCEL_1_5$cp()Landroid/view/animation/Interpolator;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->ACCEL_1_5:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public static final synthetic access$getACCEL_4$cp()Landroid/view/animation/Interpolator;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->ACCEL_4:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public static final synthetic access$getDelayMap$cp()Landroid/util/SparseIntArray;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->delayMap:Landroid/util/SparseIntArray;

    return-object v0
.end method

.method public static final synthetic access$getDurationMap$cp()Landroid/util/SparseIntArray;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->durationMap:Landroid/util/SparseIntArray;

    return-object v0
.end method

.method public static final synthetic access$getEXAGGERATED_EASE$delegate$cp()Lmm/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->EXAGGERATED_EASE$delegate:Lmm/d;

    return-object v0
.end method

.method public static final synthetic access$getFromMap$cp()Landroid/util/SparseArray;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->fromMap:Landroid/util/SparseArray;

    return-object v0
.end method

.method public static final synthetic access$getInterpolatorMap$cp()Landroid/util/SparseArray;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->interpolatorMap:Landroid/util/SparseArray;

    return-object v0
.end method

.method public static final synthetic access$getLINEAR$cp()Landroid/view/animation/Interpolator;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->LINEAR:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public static final synthetic access$getToMap$cp()Landroid/util/SparseArray;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->toMap:Landroid/util/SparseArray;

    return-object v0
.end method

.method private final getAnimDelay(I)J
    .locals 2

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->delayMap:Landroid/util/SparseIntArray;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getValueFromIntArray(Landroid/util/SparseIntArray;II)I

    move-result p0

    int-to-long p0, p0

    return-wide p0
.end method

.method private final getAnimDuration(I)J
    .locals 2

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->durationMap:Landroid/util/SparseIntArray;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getValueFromIntArray(Landroid/util/SparseIntArray;II)I

    move-result p0

    int-to-long p0, p0

    return-wide p0
.end method

.method private final getFrom(I)F
    .locals 2

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->fromMap:Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getValueFromArray(Landroid/util/SparseArray;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method

.method private final getInterpolator(I)Landroid/view/animation/Interpolator;
    .locals 2

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->interpolatorMap:Landroid/util/SparseArray;

    sget-object v1, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->LINEAR:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, v0, p1, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getValueFromArray(Landroid/util/SparseArray;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method private final getTo(I)F
    .locals 2

    sget-object v0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->toMap:Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getValueFromArray(Landroid/util/SparseArray;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method


# virtual methods
.method public final getAPP_CLOSE_APP_EXIT_ALPHA_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_ALPHA_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_FROM:F

    return p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_APP_EXIT_ALPHA_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_ALPHA_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_ALPHA_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_TO:F

    return p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_CROP_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_CROP_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_APP_EXIT_CROP_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_CROP_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_RADIUS_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_FROM:F

    return p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_TO:F

    return p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_RADIUS_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FROM:F

    return p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_RADIUS_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_APP_EXIT_RADIUS_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_RADIUS_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_RADIUS_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_TO:F

    return p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_SCALE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_SCALE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM:F

    return p0
.end method

.method public final getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO:F

    return p0
.end method

.method public final getAPP_CLOSE_APP_WINDOW_EXIT_SCALE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_EXIT_SCALE_FROM:F

    return p0
.end method

.method public final getAPP_CLOSE_APP_WINDOW_EXIT_SCALE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_EXIT_SCALE_TO:F

    return p0
.end method

.method public final getAPP_CLOSE_BLUR_ALPHA_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_BLUR_ALPHA_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_BLUR_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_BLUR_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_BLUR_ALPHA_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_FROM:F

    return p0
.end method

.method public final getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_HOME_ENTER_ICON_ALPHA_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_TO:F

    return p0
.end method

.method public final getAPP_CLOSE_HOME_ENTER_SCALE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_SCALE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_HOME_ENTER_SCALE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_SCALE_FROM:F

    return p0
.end method

.method public final getAPP_CLOSE_HOME_ENTER_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_HOME_ENTER_SCALE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_HOME_ENTER_SCALE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_SCALE_TO:F

    return p0
.end method

.method public final getAPP_CLOSE_WALLPAPER_ENTER_SCALE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_WALLPAPER_ENTER_SCALE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_FROM:F

    return p0
.end method

.method public final getAPP_CLOSE_WALLPAPER_ENTER_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_WALLPAPER_ENTER_SCALE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_WALLPAPER_ENTER_SCALE_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_WALLPAPER_ENTER_SCALE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_TO:F

    return p0
.end method

.method public final getAPP_CLOSE_WITHOUT_ICON_ALPHA_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_ALPHA_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_WITHOUT_ICON_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_WITHOUT_ICON_ALPHA_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_WITHOUT_ICON_ALPHA_START_DELAY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_ALPHA_START_DELAY:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_WITHOUT_ICON_RADIUS_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_RADIUS_FROM:F

    return p0
.end method

.method public final getAPP_CLOSE_WITHOUT_ICON_SCALE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_WITHOUT_ICON_SCALE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_FROM:F

    return p0
.end method

.method public final getAPP_CLOSE_WITHOUT_ICON_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_CLOSE_WITHOUT_ICON_SCALE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_CLOSE_WITHOUT_ICON_SCALE_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_CLOSE_WITHOUT_ICON_SCALE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_TO:F

    return p0
.end method

.method public final getAPP_OPEN_APP_ENTER_ALPHA_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_ALPHA_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_FROM:F

    return p0
.end method

.method public final getAPP_OPEN_APP_ENTER_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_APP_ENTER_ALPHA_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_APP_ENTER_ALPHA_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_ALPHA_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_TO:F

    return p0
.end method

.method public final getAPP_OPEN_APP_ENTER_CROP_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_CROP_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_APP_ENTER_CROP_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_APP_ENTER_CROP_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_RADIUS_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_FROM:F

    return p0
.end method

.method public final getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_TO:F

    return p0
.end method

.method public final getAPP_OPEN_APP_ENTER_RADIUS_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FROM:F

    return p0
.end method

.method public final getAPP_OPEN_APP_ENTER_RADIUS_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_APP_ENTER_RADIUS_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_APP_ENTER_RADIUS_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_RADIUS_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_TO:F

    return p0
.end method

.method public final getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_SCALE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_APP_ENTER_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_APP_ENTER_SCALE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM:F

    return p0
.end method

.method public final getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO:F

    return p0
.end method

.method public final getAPP_OPEN_APP_WINDOW_ENTER_SCALE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ENTER_SCALE_FROM:F

    return p0
.end method

.method public final getAPP_OPEN_APP_WINDOW_ENTER_SCALE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ENTER_SCALE_TO:F

    return p0
.end method

.method public final getAPP_OPEN_BLUR_ALPHA_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_BLUR_ALPHA_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_BLUR_ALPHA_START_DELAY_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_BLUR_ALPHA_START_DELAY_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_HOME_EXIT_ALPHA_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ALPHA_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_HOME_EXIT_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_HOME_EXIT_ALPHA_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_HOME_EXIT_DIM_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_DIM_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_HOME_EXIT_DIM_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_DIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_HOME_EXIT_DIM_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_HOME_EXIT_ICON_ALPHA_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ICON_ALPHA_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_HOME_EXIT_ICON_ALPHA_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ICON_ALPHA_FROM:F

    return p0
.end method

.method public final getAPP_OPEN_HOME_EXIT_ICON_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ICON_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_HOME_EXIT_ICON_ALPHA_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_HOME_EXIT_ICON_ALPHA_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ICON_ALPHA_TO:F

    return p0
.end method

.method public final getAPP_OPEN_HOME_EXIT_SCALE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_SCALE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_HOME_EXIT_SCALE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_SCALE_FROM:F

    return p0
.end method

.method public final getAPP_OPEN_HOME_EXIT_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_HOME_EXIT_SCALE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_HOME_EXIT_SCALE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_SCALE_TO:F

    return p0
.end method

.method public final getAPP_OPEN_WALLPAPER_EXIT_SCALE_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WALLPAPER_EXIT_SCALE_DURATION_MS:J

    return-wide v0
.end method

.method public final getAPP_OPEN_WALLPAPER_EXIT_SCALE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WALLPAPER_EXIT_SCALE_FROM:F

    return p0
.end method

.method public final getAPP_OPEN_WALLPAPER_EXIT_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WALLPAPER_EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_WALLPAPER_EXIT_SCALE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_WALLPAPER_EXIT_SCALE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WALLPAPER_EXIT_SCALE_TO:F

    return p0
.end method

.method public final getAPP_OPEN_WITHOUT_ICON_SCALE_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WITHOUT_ICON_SCALE_FROM:F

    return p0
.end method

.method public final getAPP_OPEN_WITHOUT_ICON_SCALE_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WITHOUT_ICON_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "APP_OPEN_WITHOUT_ICON_SCALE_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAPP_OPEN_WITHOUT_ICON_SCALE_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WITHOUT_ICON_SCALE_TO:F

    return p0
.end method

.method public final getAPP_RADIUS_STANDARD_WIDTH()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_RADIUS_STANDARD_WIDTH:I

    return p0
.end method

.method public final getAppAdaptiveIconAnimEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appAdaptiveIconAnimEnabled:Z

    return p0
.end method

.method public final getAppEnterLauncherContentAnimEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appEnterLauncherContentAnimEnabled:Z

    return p0
.end method

.method public final getAppEnterWidgetAnimEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appEnterWidgetAnimEnabled:Z

    return p0
.end method

.method public final getAppExitLauncherContentAnimEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appExitLauncherContentAnimEnabled:Z

    return p0
.end method

.method public final getAppExitWidgetAnimEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appExitWidgetAnimEnabled:Z

    return p0
.end method

.method public final getAppTransitionDimAndBlurEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appTransitionDimAndBlurEnabled:Z

    return p0
.end method

.method public final getFloatingIconViewEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->floatingIconViewEnabled:Z

    return p0
.end method

.method public final getValueFromArray(Landroid/util/SparseArray;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/util/SparseArray<",
            "TE;>;ITE;)TE;"
        }
    .end annotation

    const-string p0, "array"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result p0

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    :goto_0
    return-object p3
.end method

.method public final getValueFromIntArray(Landroid/util/SparseIntArray;II)I
    .locals 0

    const-string p0, "array"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result p0

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2}, Landroid/util/SparseIntArray;->get(I)I

    move-result p3

    :goto_0
    return p3
.end method

.method public final getWIDGET_CLOSE_WIDGET_ALPHA_DELAY_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_DELAY_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_ALPHA_DURATION_MS_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_DURATION_MS_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_ALPHA_FROM_KEY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_FROM_KEY:F

    return p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_ALPHA_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_CLOSE_WIDGET_ALPHA_INTERPOLATOR_KEY"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_ALPHA_TO_KEY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_TO_KEY:F

    return p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_ANIM_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ANIM_DURATION_MS:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_ANIM_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_CLOSE_WIDGET_ANIM_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DELAY_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DELAY_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DURATION_MS_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DURATION_MS_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_FROM_KEY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_FROM_KEY:F

    return p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_GESTURE()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_GESTURE:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_GESTURE"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_KEY"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_LOWER_GESTURE()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_LOWER_GESTURE:F

    return p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_TO_KEY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_TO_KEY:F

    return p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_UPPER_GESTURE()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_UPPER_GESTURE:F

    return p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_DX_DELAY_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DX_DELAY_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_DX_DURATION_MS_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DX_DURATION_MS_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_DX_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DX_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_CLOSE_WIDGET_BACKGROUND_DX_INTERPOLATOR_KEY"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_DY_DELAY_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DY_DELAY_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_DY_DURATION_MS_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DY_DURATION_MS_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_DY_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DY_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_CLOSE_WIDGET_BACKGROUND_DY_INTERPOLATOR_KEY"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DELAY_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DELAY_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DURATION_MS_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DURATION_MS_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR_KEY"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DELAY_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DELAY_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DURATION_MS_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DURATION_MS_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR_KEY"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_CLOSE_WINDOW_ALPHA_DELAY_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_DELAY_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WINDOW_ALPHA_DURATION_MS_KEY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_DURATION_MS_KEY:J

    return-wide v0
.end method

.method public final getWIDGET_CLOSE_WINDOW_ALPHA_FROM_KEY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_FROM_KEY:F

    return p0
.end method

.method public final getWIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_GESTURE()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_GESTURE:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_GESTURE"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_KEY()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_KEY"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_CLOSE_WINDOW_ALPHA_LOWER_GESTURE()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_LOWER_GESTURE:F

    return p0
.end method

.method public final getWIDGET_CLOSE_WINDOW_ALPHA_TO_KEY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_TO_KEY:F

    return p0
.end method

.method public final getWIDGET_CLOSE_WINDOW_ALPHA_UPPER_GESTURE()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_UPPER_GESTURE:F

    return p0
.end method

.method public final getWIDGET_OPEN_WIDGET_ALPHA_DELAY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_DELAY:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_ALPHA_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_DURATION_MS:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_ALPHA_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_FROM:F

    return p0
.end method

.method public final getWIDGET_OPEN_WIDGET_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_OPEN_WIDGET_ALPHA_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_OPEN_WIDGET_ALPHA_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_TO:F

    return p0
.end method

.method public final getWIDGET_OPEN_WIDGET_ANIM_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ANIM_DURATION_MS:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_ANIM_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_OPEN_WIDGET_ANIM_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DELAY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DELAY:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DURATION_MS:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_FROM:F

    return p0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_TO:F

    return p0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_DX_DELAY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DX_DELAY:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_DX_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DX_DURATION_MS:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_DX_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DX_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_OPEN_WIDGET_BACKGROUND_DX_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_DY_DELAY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DY_DELAY:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_DY_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DY_DURATION_MS:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_DY_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DY_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_OPEN_WIDGET_BACKGROUND_DY_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DELAY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DELAY:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DURATION_MS:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DELAY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DELAY:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DURATION_MS:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_FROM:F

    return p0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_TO:F

    return p0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DELAY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DELAY:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DURATION_MS:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_OPEN_WINDOW_ALPHA_DELAY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_DELAY:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WINDOW_ALPHA_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_DURATION_MS:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WINDOW_ALPHA_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_FROM:F

    return p0
.end method

.method public final getWIDGET_OPEN_WINDOW_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_OPEN_WINDOW_ALPHA_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_OPEN_WINDOW_ALPHA_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_TO:F

    return p0
.end method

.method public final getWIDGET_OPEN_WINDOW_RADIUS_DELAY()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_DELAY:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WINDOW_RADIUS_DURATION_MS()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_DURATION_MS:J

    return-wide v0
.end method

.method public final getWIDGET_OPEN_WINDOW_RADIUS_FROM()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_FROM:F

    return p0
.end method

.method public final getWIDGET_OPEN_WINDOW_RADIUS_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "WIDGET_OPEN_WINDOW_RADIUS_INTERPOLATOR"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWIDGET_OPEN_WINDOW_RADIUS_TO()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_TO:F

    return p0
.end method

.method public final getWallpaperScaleAnimEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->wallpaperScaleAnimEnabled:Z

    return p0
.end method

.method public initAnimationOptions(Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;)V
    .locals 3

    const-string v0, "params"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/transition/data/HighEndTransitionParams;

    iput-boolean v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appAdaptiveIconAnimEnabled:Z

    iput-boolean v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appEnterWidgetAnimEnabled:Z

    iput-boolean v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appExitWidgetAnimEnabled:Z

    instance-of v1, p1, Lcom/honeyspace/transition/data/LowestEndTransitionParams;

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    iput-boolean v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->floatingIconViewEnabled:Z

    if-nez v0, :cond_1

    instance-of p1, p1, Lcom/honeyspace/transition/data/LowEndTransitionParams;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    iput-boolean v2, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->wallpaperScaleAnimEnabled:Z

    iput-boolean v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appTransitionDimAndBlurEnabled:Z

    return-void
.end method

.method public final initValue()V
    .locals 4

    const/16 v0, 0x205

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_HOME_EXIT_ICON_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ICON_ALPHA_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ICON_ALPHA_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ICON_ALPHA_DURATION_MS:J

    const/16 v0, 0x2009

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_APP_ENTER_CROP_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_START_DELAY_MS:J

    const/16 v0, 0x409

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_APP_ENTER_RADIUS_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_START_DELAY_MS:J

    const/16 v0, 0x1009

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_APP_ENTER_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_SCALE_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_WITHOUT_ICON_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WITHOUT_ICON_SCALE_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WITHOUT_ICON_SCALE_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ENTER_SCALE_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ENTER_SCALE_TO:F

    const/16 v0, 0x209

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_APP_ENTER_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_START_DELAY_MS:J

    const/16 v0, 0x1011

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_HOME_EXIT_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_SCALE_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_SCALE_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_SCALE_DURATION_MS:J

    const/16 v0, 0x211

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_HOME_EXIT_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ALPHA_DURATION_MS:J

    const/16 v0, 0x221

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_HOME_EXIT_DIM_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_DIM_DURATION_MS:J

    const/16 v0, 0x2081

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_START_DELAY_MS:J

    const/16 v0, 0x481

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_START_DELAY_MS:J

    const/16 v0, 0x1081

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_DURATION_MS:J

    const/16 v0, 0x281

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS:J

    const/16 v0, 0x241

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_BLUR_ALPHA_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_BLUR_ALPHA_START_DELAY_MS:J

    const/16 v0, 0x1101

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_OPEN_WALLPAPER_EXIT_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WALLPAPER_EXIT_SCALE_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WALLPAPER_EXIT_SCALE_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WALLPAPER_EXIT_SCALE_DURATION_MS:J

    const/16 v0, 0x206

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_HOME_ENTER_ICON_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_START_DELAY_MS:J

    const/16 v0, 0x200a

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_APP_EXIT_CROP_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_START_DELAY_MS:J

    const/16 v0, 0x40a

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_APP_EXIT_RADIUS_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FROM:F

    const/high16 v1, 0x42dc0000    # 110.0f

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_RADIUS_FROM:F

    const v1, 0x44138000    # 590.0f

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_START_DELAY_MS:J

    const/16 v0, 0x100a

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_SCALE_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_EXIT_SCALE_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_EXIT_SCALE_TO:F

    const/16 v1, 0x500a

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_WITHOUT_ICON_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_FROM:F

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_TO:F

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_DURATION_MS:J

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_START_DELAY_MS:J

    const/16 v1, 0x20a

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_APP_EXIT_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_FROM:F

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_TO:F

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_DURATION_MS:J

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_START_DELAY_MS:J

    const/16 v1, 0x420a

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_WITHOUT_ICON_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_ALPHA_DURATION_MS:J

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_ALPHA_START_DELAY:J

    const/16 v1, 0x1012

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_HOME_ENTER_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_SCALE_FROM:F

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_SCALE_TO:F

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_SCALE_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_SCALE_DURATION_MS:J

    const/16 v0, 0x2082

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_START_DELAY_MS:J

    const/16 v0, 0x482

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_START_DELAY_MS:J

    const/16 v0, 0x1082

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_DURATION_MS:J

    const/16 v0, 0x282

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS:J

    const/16 v0, 0x242

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_BLUR_ALPHA_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_BLUR_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    const/16 v0, 0x1102

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setAPP_CLOSE_WALLPAPER_ENTER_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_START_DELAY_MS:J

    const v0, 0x8001

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_OPEN_WIDGET_ANIM_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ANIM_DURATION_MS:J

    const v0, 0x10201

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_OPEN_WIDGET_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_DELAY:J

    const v0, 0x20201

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DELAY:J

    const v0, 0x20401

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DELAY:J

    const v0, 0x60001

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_OPEN_WIDGET_BACKGROUND_DX_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DX_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DX_DELAY:J

    const v0, 0xa0001

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_OPEN_WIDGET_BACKGROUND_DY_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DY_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DY_DELAY:J

    const v0, 0x120001

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DELAY:J

    const v0, 0x220001

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DELAY:J

    const v0, 0x400201

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_OPEN_WINDOW_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_DELAY:J

    const v0, 0x400401

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_OPEN_WINDOW_RADIUS_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_FROM:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_TO:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_DURATION_MS:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_DELAY:J

    const v0, 0x1008002

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_CLOSE_WIDGET_ANIM_INTERPOLATOR(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ANIM_DURATION_MS:J

    const v0, 0x1010202

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_CLOSE_WIDGET_ALPHA_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_FROM_KEY:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_TO_KEY:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_DURATION_MS_KEY:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_DELAY_KEY:J

    const v0, 0x1020202

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_FROM_KEY:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_TO_KEY:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DURATION_MS_KEY:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DELAY_KEY:J

    const v0, 0x1400202

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_FROM_KEY:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_TO_KEY:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_DURATION_MS_KEY:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_DELAY_KEY:J

    const v0, 0x1060002

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_CLOSE_WIDGET_BACKGROUND_DX_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DX_DURATION_MS_KEY:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DX_DELAY_KEY:J

    const v0, 0x10a0002

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_CLOSE_WIDGET_BACKGROUND_DY_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DY_DURATION_MS_KEY:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DY_DELAY_KEY:J

    const v0, 0x1120002

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DURATION_MS_KEY:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DELAY_KEY:J

    const v0, 0x1220002

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDuration(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DURATION_MS_KEY:J

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAnimDelay(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DELAY_KEY:J

    const v0, 0x820202

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_GESTURE(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_LOWER_GESTURE:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_UPPER_GESTURE:F

    const v0, 0xc00202

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getInterpolator(I)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->setWIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_GESTURE(Landroid/view/animation/Interpolator;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getFrom(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_LOWER_GESTURE:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getTo(I)F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_UPPER_GESTURE:F

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_ALPHA_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_ALPHA_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_FROM:F

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_ALPHA_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_ALPHA_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_ALPHA_TO:F

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_CROP_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_CROP_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_CROP_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_CROP_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_RADIUS_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_FROM:F

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_TO:F

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_RADIUS_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_FROM:F

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_RADIUS_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_RADIUS_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_RADIUS_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_RADIUS_TO:F

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_SCALE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_SCALE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM:F

    return-void
.end method

.method public final setAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO:F

    return-void
.end method

.method public final setAPP_CLOSE_APP_WINDOW_EXIT_SCALE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_EXIT_SCALE_FROM:F

    return-void
.end method

.method public final setAPP_CLOSE_APP_WINDOW_EXIT_SCALE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_APP_WINDOW_EXIT_SCALE_TO:F

    return-void
.end method

.method public final setAPP_CLOSE_BLUR_ALPHA_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_BLUR_ALPHA_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_BLUR_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_BLUR_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_HOME_ENTER_ICON_ALPHA_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_HOME_ENTER_ICON_ALPHA_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_FROM:F

    return-void
.end method

.method public final setAPP_CLOSE_HOME_ENTER_ICON_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_HOME_ENTER_ICON_ALPHA_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_HOME_ENTER_ICON_ALPHA_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_ICON_ALPHA_TO:F

    return-void
.end method

.method public final setAPP_CLOSE_HOME_ENTER_SCALE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_SCALE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_HOME_ENTER_SCALE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_SCALE_FROM:F

    return-void
.end method

.method public final setAPP_CLOSE_HOME_ENTER_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_HOME_ENTER_SCALE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_HOME_ENTER_SCALE_TO:F

    return-void
.end method

.method public final setAPP_CLOSE_WALLPAPER_ENTER_SCALE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_WALLPAPER_ENTER_SCALE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_FROM:F

    return-void
.end method

.method public final setAPP_CLOSE_WALLPAPER_ENTER_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_WALLPAPER_ENTER_SCALE_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_WALLPAPER_ENTER_SCALE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WALLPAPER_ENTER_SCALE_TO:F

    return-void
.end method

.method public final setAPP_CLOSE_WITHOUT_ICON_ALPHA_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_ALPHA_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_WITHOUT_ICON_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_WITHOUT_ICON_ALPHA_START_DELAY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_ALPHA_START_DELAY:J

    return-void
.end method

.method public final setAPP_CLOSE_WITHOUT_ICON_RADIUS_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_RADIUS_FROM:F

    return-void
.end method

.method public final setAPP_CLOSE_WITHOUT_ICON_SCALE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_WITHOUT_ICON_SCALE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_FROM:F

    return-void
.end method

.method public final setAPP_CLOSE_WITHOUT_ICON_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_CLOSE_WITHOUT_ICON_SCALE_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_CLOSE_WITHOUT_ICON_SCALE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_CLOSE_WITHOUT_ICON_SCALE_TO:F

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_ALPHA_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_ALPHA_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_FROM:F

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_ALPHA_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_ALPHA_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_ALPHA_TO:F

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_CROP_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_CROP_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_CROP_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_CROP_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_RADIUS_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_FROM:F

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_TO:F

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_RADIUS_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_FROM:F

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_RADIUS_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_RADIUS_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_RADIUS_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_RADIUS_TO:F

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_SCALE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_SCALE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_APP_ENTER_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_ENTER_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM:F

    return-void
.end method

.method public final setAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO:F

    return-void
.end method

.method public final setAPP_OPEN_APP_WINDOW_ENTER_SCALE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ENTER_SCALE_FROM:F

    return-void
.end method

.method public final setAPP_OPEN_APP_WINDOW_ENTER_SCALE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_APP_WINDOW_ENTER_SCALE_TO:F

    return-void
.end method

.method public final setAPP_OPEN_BLUR_ALPHA_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_BLUR_ALPHA_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_BLUR_ALPHA_START_DELAY_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_BLUR_ALPHA_START_DELAY_MS:J

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_ALPHA_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ALPHA_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_DIM_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_DIM_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_DIM_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_DIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_ICON_ALPHA_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ICON_ALPHA_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_ICON_ALPHA_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ICON_ALPHA_FROM:F

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_ICON_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ICON_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_ICON_ALPHA_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_ICON_ALPHA_TO:F

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_SCALE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_SCALE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_SCALE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_SCALE_FROM:F

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_HOME_EXIT_SCALE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_HOME_EXIT_SCALE_TO:F

    return-void
.end method

.method public final setAPP_OPEN_WALLPAPER_EXIT_SCALE_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WALLPAPER_EXIT_SCALE_DURATION_MS:J

    return-void
.end method

.method public final setAPP_OPEN_WALLPAPER_EXIT_SCALE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WALLPAPER_EXIT_SCALE_FROM:F

    return-void
.end method

.method public final setAPP_OPEN_WALLPAPER_EXIT_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WALLPAPER_EXIT_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_WALLPAPER_EXIT_SCALE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WALLPAPER_EXIT_SCALE_TO:F

    return-void
.end method

.method public final setAPP_OPEN_WITHOUT_ICON_SCALE_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WITHOUT_ICON_SCALE_FROM:F

    return-void
.end method

.method public final setAPP_OPEN_WITHOUT_ICON_SCALE_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WITHOUT_ICON_SCALE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setAPP_OPEN_WITHOUT_ICON_SCALE_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_OPEN_WITHOUT_ICON_SCALE_TO:F

    return-void
.end method

.method public final setAPP_RADIUS_STANDARD_WIDTH(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->APP_RADIUS_STANDARD_WIDTH:I

    return-void
.end method

.method public final setAppAdaptiveIconAnimEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appAdaptiveIconAnimEnabled:Z

    return-void
.end method

.method public final setAppEnterLauncherContentAnimEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appEnterLauncherContentAnimEnabled:Z

    return-void
.end method

.method public final setAppEnterWidgetAnimEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appEnterWidgetAnimEnabled:Z

    return-void
.end method

.method public final setAppExitLauncherContentAnimEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appExitLauncherContentAnimEnabled:Z

    return-void
.end method

.method public final setAppExitWidgetAnimEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appExitWidgetAnimEnabled:Z

    return-void
.end method

.method public final setAppTransitionDimAndBlurEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->appTransitionDimAndBlurEnabled:Z

    return-void
.end method

.method public final setFloatingIconViewEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->floatingIconViewEnabled:Z

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_ALPHA_DELAY_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_DELAY_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_ALPHA_DURATION_MS_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_DURATION_MS_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_ALPHA_FROM_KEY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_FROM_KEY:F

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_ALPHA_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_ALPHA_TO_KEY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ALPHA_TO_KEY:F

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_ANIM_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ANIM_DURATION_MS:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_ANIM_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DELAY_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DELAY_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DURATION_MS_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DURATION_MS_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_FROM_KEY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_FROM_KEY:F

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_GESTURE(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_GESTURE:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_LOWER_GESTURE(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_LOWER_GESTURE:F

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_TO_KEY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_TO_KEY:F

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_UPPER_GESTURE(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_UPPER_GESTURE:F

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_DX_DELAY_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DX_DELAY_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_DX_DURATION_MS_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DX_DURATION_MS_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_DX_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DX_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_DY_DELAY_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DY_DELAY_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_DY_DURATION_MS_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DY_DURATION_MS_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_DY_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_DY_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DELAY_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DELAY_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DURATION_MS_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DURATION_MS_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DELAY_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DELAY_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DURATION_MS_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DURATION_MS_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_CLOSE_WINDOW_ALPHA_DELAY_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_DELAY_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WINDOW_ALPHA_DURATION_MS_KEY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_DURATION_MS_KEY:J

    return-void
.end method

.method public final setWIDGET_CLOSE_WINDOW_ALPHA_FROM_KEY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_FROM_KEY:F

    return-void
.end method

.method public final setWIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_GESTURE(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_GESTURE:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_KEY(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_KEY:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_CLOSE_WINDOW_ALPHA_LOWER_GESTURE(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_LOWER_GESTURE:F

    return-void
.end method

.method public final setWIDGET_CLOSE_WINDOW_ALPHA_TO_KEY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_TO_KEY:F

    return-void
.end method

.method public final setWIDGET_CLOSE_WINDOW_ALPHA_UPPER_GESTURE(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_CLOSE_WINDOW_ALPHA_UPPER_GESTURE:F

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_ALPHA_DELAY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_DELAY:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_ALPHA_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_DURATION_MS:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_ALPHA_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_FROM:F

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_ALPHA_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ALPHA_TO:F

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_ANIM_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ANIM_DURATION_MS:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_ANIM_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_ANIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DELAY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DELAY:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DURATION_MS:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_FROM:F

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_TO:F

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_DX_DELAY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DX_DELAY:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_DX_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DX_DURATION_MS:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_DX_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DX_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_DY_DELAY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DY_DELAY:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_DY_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DY_DURATION_MS:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_DY_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_DY_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DELAY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DELAY:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DURATION_MS:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DELAY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DELAY:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DURATION_MS:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_FROM:F

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_TO:F

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DELAY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DELAY:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DURATION_MS:J

    return-void
.end method

.method public final setWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_OPEN_WINDOW_ALPHA_DELAY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_DELAY:J

    return-void
.end method

.method public final setWIDGET_OPEN_WINDOW_ALPHA_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_DURATION_MS:J

    return-void
.end method

.method public final setWIDGET_OPEN_WINDOW_ALPHA_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_FROM:F

    return-void
.end method

.method public final setWIDGET_OPEN_WINDOW_ALPHA_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_OPEN_WINDOW_ALPHA_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_ALPHA_TO:F

    return-void
.end method

.method public final setWIDGET_OPEN_WINDOW_RADIUS_DELAY(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_DELAY:J

    return-void
.end method

.method public final setWIDGET_OPEN_WINDOW_RADIUS_DURATION_MS(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_DURATION_MS:J

    return-void
.end method

.method public final setWIDGET_OPEN_WINDOW_RADIUS_FROM(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_FROM:F

    return-void
.end method

.method public final setWIDGET_OPEN_WINDOW_RADIUS_INTERPOLATOR(Landroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public final setWIDGET_OPEN_WINDOW_RADIUS_TO(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->WIDGET_OPEN_WINDOW_RADIUS_TO:F

    return-void
.end method

.method public final setWallpaperScaleAnimEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->wallpaperScaleAnimEnabled:Z

    return-void
.end method
