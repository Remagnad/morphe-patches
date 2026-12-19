.class public final Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;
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
    invoke-direct {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$getFlagForIndex(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;ILjava/lang/String;)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;->getFlagForIndex(ILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method private final getFlagForIndex(ILjava/lang/String;)I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$getSTATE_NAMES$cp()[Ljava/lang/String;

    move-result-object p0

    aput-object p2, p0, p1

    const/4 p0, 0x1

    shl-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public final getFLING_INTERPOLATOR()Landroid/view/animation/PathInterpolator;
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$getFLING_INTERPOLATOR$cp()Landroid/view/animation/PathInterpolator;

    move-result-object p0

    return-object p0
.end method

.method public final getINTERPOLATOR()Landroid/view/animation/AccelerateInterpolator;
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$getINTERPOLATOR$cp()Landroid/view/animation/AccelerateInterpolator;

    move-result-object p0

    return-object p0
.end method

.method public final getSTATE_ANIMATION_ENDED()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$getSTATE_ANIMATION_ENDED$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_ANIMATION_INITIALIZED()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$getSTATE_ANIMATION_INITIALIZED$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_ANIMATION_STARTED()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$getSTATE_ANIMATION_STARTED$cp()I

    move-result p0

    return p0
.end method
