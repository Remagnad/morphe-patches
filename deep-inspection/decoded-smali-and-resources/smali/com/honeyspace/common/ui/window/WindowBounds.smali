.class public final Lcom/honeyspace/common/ui/window/WindowBounds;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/ui/window/WindowBounds$Companion;,
        Lcom/honeyspace/common/ui/window/WindowBounds$WhenMappings;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/ui/window/WindowBounds$Companion;

.field private static final IMMERSIVE_NAVIGATION:Ljava/lang/String; = "immersive.navigation=*"

.field private static final LAUNCHER_CONTEXT:Ljava/lang/String; = "com.sec.android.app.launcher.Launcher"

.field private static final LAUNCHER_PACKAGE:Ljava/lang/String; = "com.sec.android.app.launcher"


# instance fields
.field private baseScreenSize:Landroid/graphics/Point;

.field private final bounds:Landroid/graphics/Rect;

.field private final cutout:Landroid/graphics/Rect;

.field private gestureActionInsets:Landroid/graphics/Insets;

.field private gestureInsets:Landroid/graphics/Insets;

.field private height:I

.field private immersiveNavigationEnabled:Z

.field private insets:Landroid/graphics/Insets;

.field private insetsIgnoreCutout:Landroid/graphics/Insets;

.field private name:Ljava/lang/String;

.field private navigationMode:Lcom/honeyspace/common/ui/window/NavigationMode;

.field private scope:Lkotlinx/coroutines/CoroutineScope;

.field private screenSizeInGesture:Landroid/graphics/Point;

.field private screenSizeIncludeCutout:Landroid/graphics/Point;

.field private systemInsets:Landroid/graphics/Insets;

.field private final tag:Ljava/lang/String;

.field private width:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/ui/window/WindowBounds$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/ui/window/WindowBounds$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/ui/window/WindowBounds;->Companion:Lcom/honeyspace/common/ui/window/WindowBounds$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 16

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x1fff

    const/4 v15, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v15}, Lcom/honeyspace/common/ui/window/WindowBounds;-><init>(Ljava/lang/String;Landroid/graphics/Rect;IILandroid/graphics/Rect;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/graphics/Rect;IILandroid/graphics/Rect;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cutout"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bounds"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "insets"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemInsets"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gestureInsets"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gestureActionInsets"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "insetsIgnoreCutout"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "baseScreenSize"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenSizeInGesture"

    invoke-static {p12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenSizeIncludeCutout"

    invoke-static {p13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->name:Ljava/lang/String;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    .line 5
    iput p3, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->height:I

    .line 6
    iput p4, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->width:I

    .line 7
    iput-object p5, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    .line 8
    iput-object p6, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    .line 9
    iput-object p7, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->systemInsets:Landroid/graphics/Insets;

    .line 10
    iput-object p8, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    .line 11
    iput-object p9, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureActionInsets:Landroid/graphics/Insets;

    .line 12
    iput-object p10, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insetsIgnoreCutout:Landroid/graphics/Insets;

    .line 13
    iput-object p11, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->baseScreenSize:Landroid/graphics/Point;

    .line 14
    iput-object p12, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeInGesture:Landroid/graphics/Point;

    .line 15
    iput-object p13, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeIncludeCutout:Landroid/graphics/Point;

    const-string p1, "WindowBounds"

    .line 16
    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->tag:Ljava/lang/String;

    .line 17
    sget-object p1, Lcom/honeyspace/common/ui/window/NavigationMode;->BUTTON:Lcom/honeyspace/common/ui/window/NavigationMode;

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->navigationMode:Lcom/honeyspace/common/ui/window/NavigationMode;

    .line 18
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Landroid/graphics/Rect;IILandroid/graphics/Rect;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;ILkotlin/jvm/internal/f;)V
    .locals 13

    move/from16 v0, p14

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_1

    .line 19
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    goto :goto_1

    :cond_1
    move-object v2, p2

    :goto_1
    and-int/lit8 v3, v0, 0x4

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    move v3, v4

    goto :goto_2

    :cond_2
    move/from16 v3, p3

    :goto_2
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    move/from16 v4, p4

    :goto_3
    and-int/lit8 v5, v0, 0x10

    if-eqz v5, :cond_4

    .line 20
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    goto :goto_4

    :cond_4
    move-object/from16 v5, p5

    :goto_4
    and-int/lit8 v6, v0, 0x20

    const-string v7, "of(0, 0, 0, 0)"

    const/4 v8, 0x0

    if-eqz v6, :cond_5

    .line 21
    invoke-static {v8, v8, v8, v8}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v6

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_5

    :cond_5
    move-object/from16 v6, p6

    :goto_5
    and-int/lit8 v9, v0, 0x40

    if-eqz v9, :cond_6

    .line 22
    invoke-static {v8, v8, v8, v8}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v9

    invoke-static {v9, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_6

    :cond_6
    move-object/from16 v9, p7

    :goto_6
    and-int/lit16 v10, v0, 0x80

    if-eqz v10, :cond_7

    .line 23
    invoke-static {v8, v8, v8, v8}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v10

    invoke-static {v10, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_7

    :cond_7
    move-object/from16 v10, p8

    :goto_7
    and-int/lit16 v11, v0, 0x100

    if-eqz v11, :cond_8

    .line 24
    invoke-static {v8, v8, v8, v8}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v11

    invoke-static {v11, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_8

    :cond_8
    move-object/from16 v11, p9

    :goto_8
    and-int/lit16 v12, v0, 0x200

    if-eqz v12, :cond_9

    .line 25
    invoke-static {v8, v8, v8, v8}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v8

    invoke-static {v8, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_9

    :cond_9
    move-object/from16 v8, p10

    :goto_9
    and-int/lit16 v7, v0, 0x400

    if-eqz v7, :cond_a

    .line 26
    new-instance v7, Landroid/graphics/Point;

    invoke-direct {v7}, Landroid/graphics/Point;-><init>()V

    goto :goto_a

    :cond_a
    move-object/from16 v7, p11

    :goto_a
    and-int/lit16 v12, v0, 0x800

    if-eqz v12, :cond_b

    .line 27
    new-instance v12, Landroid/graphics/Point;

    invoke-direct {v12}, Landroid/graphics/Point;-><init>()V

    goto :goto_b

    :cond_b
    move-object/from16 v12, p12

    :goto_b
    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_c

    .line 28
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    goto :goto_c

    :cond_c
    move-object/from16 v0, p13

    :goto_c
    move-object p1, v1

    move-object p2, v2

    move/from16 p3, v3

    move/from16 p4, v4

    move-object/from16 p5, v5

    move-object/from16 p6, v6

    move-object/from16 p7, v9

    move-object/from16 p8, v10

    move-object/from16 p9, v11

    move-object/from16 p10, v8

    move-object/from16 p11, v7

    move-object/from16 p12, v12

    move-object/from16 p13, v0

    .line 29
    invoke-direct/range {p0 .. p13}, Lcom/honeyspace/common/ui/window/WindowBounds;-><init>(Ljava/lang/String;Landroid/graphics/Rect;IILandroid/graphics/Rect;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/common/ui/window/WindowBounds;Ljava/lang/String;Landroid/graphics/Rect;IILandroid/graphics/Rect;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;ILjava/lang/Object;)Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 14

    move-object v0, p0

    move/from16 v1, p14

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->name:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->height:I

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->width:I

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->systemInsets:Landroid/graphics/Insets;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget-object v10, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureActionInsets:Landroid/graphics/Insets;

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget-object v11, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->insetsIgnoreCutout:Landroid/graphics/Insets;

    goto :goto_9

    :cond_9
    move-object/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget-object v12, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->baseScreenSize:Landroid/graphics/Point;

    goto :goto_a

    :cond_a
    move-object/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget-object v13, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeInGesture:Landroid/graphics/Point;

    goto :goto_b

    :cond_b
    move-object/from16 v13, p12

    :goto_b
    and-int/lit16 v1, v1, 0x1000

    if-eqz v1, :cond_c

    iget-object v1, v0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeIncludeCutout:Landroid/graphics/Point;

    goto :goto_c

    :cond_c
    move-object/from16 v1, p13

    :goto_c
    move-object p1, v2

    move-object/from16 p2, v3

    move/from16 p3, v4

    move/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v12

    move-object/from16 p12, v13

    move-object/from16 p13, v1

    invoke-virtual/range {p0 .. p13}, Lcom/honeyspace/common/ui/window/WindowBounds;->copy(Ljava/lang/String;Landroid/graphics/Rect;IILandroid/graphics/Rect;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    return-object v0
.end method

.method private final getAppBound(Landroid/content/res/Configuration;)Landroid/graphics/Rect;
    .locals 3

    const-class p0, Landroid/content/res/Configuration;

    const-string v0, "windowConfiguration"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "android.app.WindowConfiguration"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    const-string v2, "getAppBounds"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, Landroid/graphics/Rect;

    goto :goto_0

    :cond_0
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    :goto_0
    return-object p0
.end method

.method private final getBottomInsetForNavigationMode(Landroid/content/Context;I)I
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->navigationMode:Lcom/honeyspace/common/ui/window/NavigationMode;

    sget-object v0, Lcom/honeyspace/common/ui/window/WindowBounds$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_5

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/honeyspace/common/R$dimen;->bottom_hard_key_height:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/honeyspace/common/R$dimen;->side_bottom_gesture_height:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/honeyspace/common/R$dimen;->side_bottom_gesture_height:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/honeyspace/common/R$dimen;->bottom_gesture_height:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/honeyspace/common/R$dimen;->bottom_gesture_height:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/honeyspace/common/R$dimen;->side_bottom_gesture_height:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    :goto_0
    return p2
.end method

.method private final getBound(Landroid/content/res/Configuration;)Landroid/graphics/Rect;
    .locals 3

    const-class p0, Landroid/content/res/Configuration;

    const-string v0, "windowConfiguration"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "android.app.WindowConfiguration"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    const-string v2, "getBounds"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, Landroid/graphics/Rect;

    goto :goto_0

    :cond_0
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    :goto_0
    return-object p0
.end method

.method private final getGlobalSettingsDataSource(Landroid/content/Context;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class p1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, p1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p0

    return-object p0
.end method

.method private final getInsetsForImmersiveSetting(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->immersiveNavigationEnabled:Z

    if-eqz p0, :cond_0

    invoke-virtual {p1, p2}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    const-string p1, "getInsets(typeMask)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p2}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p0

    const-string p1, "getInsetsIgnoringVisibility(typeMask)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    return-object p0
.end method

.method private final getPolicyControlSetting(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getGlobalSettingsDataSource(Landroid/content/Context;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getPOLICY_CONTROL()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method private final getWindowInsetsFromWM(Landroid/content/Context;)Landroid/view/WindowInsets;
    .locals 0

    const-string p0, "window"

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/WindowManager;

    invoke-interface {p0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    const-string p1, "getSystemService(Context\u2026indowMetrics.windowInsets"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final isForceImmersiveNavBarEnabled(Landroid/content/Context;)Z
    .locals 1

    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getPolicyControlSetting(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "immersive.navigation=*"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "com.sec.android.app.launcher"

    invoke-static {p0, p1, v0}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static synthetic needToUpdate$default(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/content/Context;Landroid/view/WindowInsets;ILandroid/graphics/Insets;Ljava/lang/String;ILjava/lang/Object;)Z
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const-string p5, "needToUpdate"

    :cond_0
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/common/ui/window/WindowBounds;->needToUpdate(Landroid/content/Context;Landroid/view/WindowInsets;ILandroid/graphics/Insets;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private final printUpdateLog(Landroid/content/Context;Ljava/lang/StackTraceElement;)V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->name:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "update window bounds, name = "

    const-string v3, ", context = "

    const-string v4, ", call from {"

    invoke-static {v2, v0, v3, v1, v4}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "}\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object p2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->name:Ljava/lang/String;

    const-string v0, "com.sec.android.app.launcher.Launcher"

    invoke-static {p2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object v3, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private final setInsetAndCutout(Landroid/content/Context;Landroid/view/WindowInsets;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBound(Landroid/content/res/Configuration;)Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-direct {p0, p2, v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsForImmersiveSetting(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->systemInsets:Landroid/graphics/Insets;

    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBottomInsetForNavigationMode(Landroid/content/Context;I)I

    move-result v0

    invoke-static {v1, v2, v3, v0}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v0

    const-string v1, "windowInsets.getInsetsFo\u2026(c, it.bottom))\n        }"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getMandatorySystemGestureInsets()Landroid/graphics/Insets;

    move-result-object v0

    const-string v1, "windowInsets.mandatorySystemGestureInsets"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemGestures()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v0

    const-string v1, "windowInsets.getInsetsIg\u2026ystemGestures()\n        )"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureActionInsets:Landroid/graphics/Insets;

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-direct {p0, p2, v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsForImmersiveSetting(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insetsIgnoreCutout:Landroid/graphics/Insets;

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p2

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v1

    invoke-virtual {p2}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v2

    invoke-virtual {p2}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v3

    invoke-virtual {p2}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result p2

    invoke-virtual {v0, v1, v2, v3, p2}, Landroid/graphics/Rect;->set(IIII)V

    sget-object p2, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->setEmpty()V

    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBound(Landroid/content/res/Configuration;)Landroid/graphics/Rect;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getAppBound(Landroid/content/res/Configuration;)Landroid/graphics/Rect;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setInsetAndCutout, Bounds="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", AppBounds="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final setSize()V
    .locals 4

    new-instance v0, Landroid/graphics/Point;

    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    iget v3, v2, Landroid/graphics/Insets;->left:I

    sub-int/2addr v1, v3

    iget v2, v2, Landroid/graphics/Insets;->right:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    iget v3, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v3

    iget v2, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    iget v3, v3, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->baseScreenSize:Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    iget v3, v2, Landroid/graphics/Insets;->left:I

    sub-int/2addr v1, v3

    iget v2, v2, Landroid/graphics/Insets;->right:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    iget v3, v3, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeIncludeCutout:Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    iget v3, v2, Landroid/graphics/Insets;->left:I

    sub-int/2addr v1, v3

    iget v2, v2, Landroid/graphics/Insets;->right:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    iget v3, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v3

    iget v2, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    iget v3, v3, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeInGesture:Landroid/graphics/Point;

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->height:I

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->width:I

    return-void
.end method

.method private final updateData(Landroid/content/Context;Landroid/view/WindowInsets;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->updateNavigationMode(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->updateImmersiveNavigationSetting(Landroid/content/Context;)Z

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->setInsetAndCutout(Landroid/content/Context;Landroid/view/WindowInsets;)V

    invoke-direct {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->setSize()V

    return-void
.end method

.method private final updateImmersiveNavigationSetting(Landroid/content/Context;)Z
    .locals 2

    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->isForceImmersiveNavBarEnabled(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->immersiveNavigationEnabled:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "immersiveNavigation? "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return p1
.end method

.method private final updateNavigationMode(Landroid/content/Context;)V
    .locals 4

    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getGlobalSettingsDataSource(Landroid/content/Context;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v2

    :goto_1
    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_TYPE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v3, :cond_3

    move v2, v3

    :cond_3
    :goto_2
    if-eqz v1, :cond_5

    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getHARD_KEY_MODEL()Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Lcom/honeyspace/common/ui/window/NavigationMode;->HARD_KEY:Lcom/honeyspace/common/ui/window/NavigationMode;

    goto :goto_3

    :cond_4
    sget-object p1, Lcom/honeyspace/common/ui/window/NavigationMode;->BUTTON:Lcom/honeyspace/common/ui/window/NavigationMode;

    goto :goto_3

    :cond_5
    if-eqz v2, :cond_6

    sget-object p1, Lcom/honeyspace/common/ui/window/NavigationMode;->SIDE_BOTTOM_GESTURE:Lcom/honeyspace/common/ui/window/NavigationMode;

    goto :goto_3

    :cond_6
    sget-object p1, Lcom/honeyspace/common/ui/window/NavigationMode;->BOTTOM_GESTURE:Lcom/honeyspace/common/ui/window/NavigationMode;

    :goto_3
    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->navigationMode:Lcom/honeyspace/common/ui/window/NavigationMode;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateNavigationMode? "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final component10()Landroid/graphics/Insets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insetsIgnoreCutout:Landroid/graphics/Insets;

    return-object p0
.end method

.method public final component11()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->baseScreenSize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component12()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeInGesture:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component13()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeIncludeCutout:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component2()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->height:I

    return p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->width:I

    return p0
.end method

.method public final component5()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final component6()Landroid/graphics/Insets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    return-object p0
.end method

.method public final component7()Landroid/graphics/Insets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->systemInsets:Landroid/graphics/Insets;

    return-object p0
.end method

.method public final component8()Landroid/graphics/Insets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    return-object p0
.end method

.method public final component9()Landroid/graphics/Insets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureActionInsets:Landroid/graphics/Insets;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;Landroid/graphics/Rect;IILandroid/graphics/Rect;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;)Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 15

    const-string v0, "name"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cutout"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bounds"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "insets"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemInsets"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gestureInsets"

    move-object/from16 v9, p8

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gestureActionInsets"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "insetsIgnoreCutout"

    move-object/from16 v11, p10

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "baseScreenSize"

    move-object/from16 v12, p11

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenSizeInGesture"

    move-object/from16 v13, p12

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenSizeIncludeCutout"

    move-object/from16 v14, p13

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/common/ui/window/WindowBounds;

    move-object v1, v0

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-direct/range {v1 .. v14}, Lcom/honeyspace/common/ui/window/WindowBounds;-><init>(Ljava/lang/String;Landroid/graphics/Rect;IILandroid/graphics/Rect;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/common/ui/window/WindowBounds;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/common/ui/window/WindowBounds;

    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    iget-object v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->height:I

    iget v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->height:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->width:I

    iget v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->width:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    iget-object v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    iget-object v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->systemInsets:Landroid/graphics/Insets;

    iget-object v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->systemInsets:Landroid/graphics/Insets;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    iget-object v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureActionInsets:Landroid/graphics/Insets;

    iget-object v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureActionInsets:Landroid/graphics/Insets;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insetsIgnoreCutout:Landroid/graphics/Insets;

    iget-object v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->insetsIgnoreCutout:Landroid/graphics/Insets;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    return v2

    :cond_b
    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->baseScreenSize:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->baseScreenSize:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    return v2

    :cond_c
    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeInGesture:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeInGesture:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    return v2

    :cond_d
    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeIncludeCutout:Landroid/graphics/Point;

    iget-object p1, p1, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeIncludeCutout:Landroid/graphics/Point;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    return v2

    :cond_e
    return v0
.end method

.method public final getBaseScreenSize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->baseScreenSize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getBounds()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getCutout()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getGestureActionInsets()Landroid/graphics/Insets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureActionInsets:Landroid/graphics/Insets;

    return-object p0
.end method

.method public final getGestureInsets()Landroid/graphics/Insets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    return-object p0
.end method

.method public final getHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->height:I

    return p0
.end method

.method public final getInsets()Landroid/graphics/Insets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    return-object p0
.end method

.method public final getInsetsIgnoreCutout()Landroid/graphics/Insets;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insetsIgnoreCutout:Landroid/graphics/Insets;

    return-object p0
.end method

.method public final getInsetsIgnoreCutout(Landroid/content/Context;)Landroid/graphics/Insets;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWindowInsetsFromWM(Landroid/content/Context;)Landroid/view/WindowInsets;

    move-result-object p1

    .line 3
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    .line 4
    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsForImmersiveSetting(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object p0

    return-object p0
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final getScreenSizeInGesture()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeInGesture:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getScreenSizeIncludeCutout()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeIncludeCutout:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getSystemInsets()Landroid/graphics/Insets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->systemInsets:Landroid/graphics/Insets;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getWidth()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->width:I

    return p0
.end method

.method public final hasDifferentBounds(Landroid/content/res/Configuration;)Z
    .locals 1

    const-string v0, "opposite"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBound(Landroid/content/res/Configuration;)Landroid/graphics/Rect;

    move-result-object p0

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->height:I

    const/16 v2, 0x1f

    invoke-static {v0, v1, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->width:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    invoke-virtual {v0}, Landroid/graphics/Insets;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->systemInsets:Landroid/graphics/Insets;

    invoke-virtual {v1}, Landroid/graphics/Insets;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    invoke-virtual {v0}, Landroid/graphics/Insets;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureActionInsets:Landroid/graphics/Insets;

    invoke-virtual {v1}, Landroid/graphics/Insets;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insetsIgnoreCutout:Landroid/graphics/Insets;

    invoke-virtual {v0}, Landroid/graphics/Insets;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->baseScreenSize:Landroid/graphics/Point;

    invoke-virtual {v1}, Landroid/graphics/Point;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeInGesture:Landroid/graphics/Point;

    invoke-virtual {v0}, Landroid/graphics/Point;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeIncludeCutout:Landroid/graphics/Point;

    invoke-virtual {p0}, Landroid/graphics/Point;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final isLandscape()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->baseScreenSize:Landroid/graphics/Point;

    iget v0, p0, Landroid/graphics/Point;->x:I

    iget p0, p0, Landroid/graphics/Point;->y:I

    if-le v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isNavigationButtonMode()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->navigationMode:Lcom/honeyspace/common/ui/window/NavigationMode;

    sget-object v0, Lcom/honeyspace/common/ui/window/NavigationMode;->BUTTON:Lcom/honeyspace/common/ui/window/NavigationMode;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final needToUpdate(Landroid/content/Context;Landroid/view/WindowInsets;ILandroid/graphics/Insets;Ljava/lang/String;)Z
    .locals 2

    const-string v0, "c"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "opposite"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "current"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "msg"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->updateImmersiveNavigationSetting(Landroid/content/Context;)Z

    invoke-direct {p0, p2, p3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsForImmersiveSetting(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object p2

    iget p3, p2, Landroid/graphics/Insets;->left:I

    iget v0, p2, Landroid/graphics/Insets;->top:I

    iget v1, p2, Landroid/graphics/Insets;->right:I

    iget p2, p2, Landroid/graphics/Insets;->bottom:I

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBottomInsetForNavigationMode(Landroid/content/Context;I)I

    move-result p1

    invoke-static {p3, v0, v1, p1}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " -> "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p1, p4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final setBaseScreenSize(Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->baseScreenSize:Landroid/graphics/Point;

    return-void
.end method

.method public final setGestureActionInsets(Landroid/graphics/Insets;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureActionInsets:Landroid/graphics/Insets;

    return-void
.end method

.method public final setGestureInsets(Landroid/graphics/Insets;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    return-void
.end method

.method public final setHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->height:I

    return-void
.end method

.method public final setInsets(Landroid/graphics/Insets;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    return-void
.end method

.method public final setInsetsIgnoreCutout(Landroid/graphics/Insets;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insetsIgnoreCutout:Landroid/graphics/Insets;

    return-void
.end method

.method public final setName(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->name:Ljava/lang/String;

    return-void
.end method

.method public final setScreenSizeInGesture(Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeInGesture:Landroid/graphics/Point;

    return-void
.end method

.method public final setScreenSizeIncludeCutout(Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeIncludeCutout:Landroid/graphics/Point;

    return-void
.end method

.method public final setSystemInsets(Landroid/graphics/Insets;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->systemInsets:Landroid/graphics/Insets;

    return-void
.end method

.method public final setWidth(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->width:I

    return-void
.end method

.method public final supportTouchDownInGestureActionArea(Landroid/content/Context;)Z
    .locals 3

    const-string v0, "c"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->navigationMode:Lcom/honeyspace/common/ui/window/NavigationMode;

    sget-object v1, Lcom/honeyspace/common/ui/window/NavigationMode;->BOTTOM_GESTURE:Lcom/honeyspace/common/ui/window/NavigationMode;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v2

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v2

    :goto_0
    return v2
.end method

.method public toString()Ljava/lang/String;
    .locals 14

    iget v0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->width:I

    iget v1, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->height:I

    iget-object v2, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->bounds:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insets:Landroid/graphics/Insets;

    iget-object v4, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->systemInsets:Landroid/graphics/Insets;

    iget-object v5, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->cutout:Landroid/graphics/Rect;

    iget-object v6, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureInsets:Landroid/graphics/Insets;

    iget-object v7, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->gestureActionInsets:Landroid/graphics/Insets;

    iget-object v8, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->insetsIgnoreCutout:Landroid/graphics/Insets;

    iget-object v9, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->baseScreenSize:Landroid/graphics/Point;

    iget-object v10, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeInGesture:Landroid/graphics/Point;

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/WindowBounds;->screenSizeIncludeCutout:Landroid/graphics/Point;

    const-string v11, "WindowBounds width="

    const-string v12, " height="

    const-string v13, ", bounds="

    invoke-static {v11, v0, v12, v1, v13}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " insets="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", systemInsets="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "cutout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", gestureInsets="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", gestureActionInsets="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", insetsIgnoreCutout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", baseScreenSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "screenSizeInGesture="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", screenSizeIncludeCutout: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final update(Landroid/content/Context;)V
    .locals 2

    const-string v0, "c"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWindowInsetsFromWM(Landroid/content/Context;)Landroid/view/WindowInsets;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->updateData(Landroid/content/Context;Landroid/view/WindowInsets;)V

    .line 2
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    const-string v1, "Throwable().stackTrace[1]"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->printUpdateLog(Landroid/content/Context;Ljava/lang/StackTraceElement;)V

    return-void
.end method

.method public final update(Landroid/content/Context;Landroid/view/WindowInsets;)V
    .locals 1

    const-string v0, "c"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "targetInsets"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->updateData(Landroid/content/Context;Landroid/view/WindowInsets;)V

    .line 4
    new-instance p2, Ljava/lang/Throwable;

    invoke-direct {p2}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p2

    const/4 v0, 0x1

    aget-object p2, p2, v0

    const-string v0, "Throwable().stackTrace[1]"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->printUpdateLog(Landroid/content/Context;Ljava/lang/StackTraceElement;)V

    return-void
.end method
