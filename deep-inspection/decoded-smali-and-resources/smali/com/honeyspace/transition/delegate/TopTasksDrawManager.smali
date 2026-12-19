.class public final Lcom/honeyspace/transition/delegate/TopTasksDrawManager;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

.field private static final INSTANCE$delegate:Lmm/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/d;"
        }
    .end annotation
.end field


# instance fields
.field private final anim:Lcom/honeyspace/transition/anim/RectFAnimation;

.field private currentUpdater:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final rectf:Landroid/graphics/RectF;

.field private updaterChangedListener:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    sget-object v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$INSTANCE$2;->INSTANCE:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion$INSTANCE$2;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->INSTANCE$delegate:Lmm/d;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    sget-object v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$currentUpdater$1;->INSTANCE:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$currentUpdater$1;

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->currentUpdater:Lum/c;

    .line 4
    sget-object v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$updaterChangedListener$1;->INSTANCE:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$updaterChangedListener$1;

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->updaterChangedListener:Lum/c;

    .line 5
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->rectf:Landroid/graphics/RectF;

    .line 6
    new-instance v1, Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-direct {v1, v0}, Lcom/honeyspace/transition/anim/RectFAnimation;-><init>(Landroid/graphics/RectF;)V

    .line 7
    new-instance v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$anim$1$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$anim$1$1;-><init>(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)V

    invoke-virtual {v1, v0}, Lcom/honeyspace/transition/anim/RectFAnimation;->addUpdateListener(Lum/c;)V

    .line 8
    iput-object v1, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->anim:Lcom/honeyspace/transition/anim/RectFAnimation;

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;-><init>()V

    return-void
.end method

.method public static final synthetic access$getAnim$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Lcom/honeyspace/transition/anim/RectFAnimation;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->anim:Lcom/honeyspace/transition/anim/RectFAnimation;

    return-object p0
.end method

.method public static final synthetic access$getCurrentUpdater$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Lum/c;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->currentUpdater:Lum/c;

    return-object p0
.end method

.method public static final synthetic access$getINSTANCE$delegate$cp()Lmm/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->INSTANCE$delegate:Lmm/d;

    return-object v0
.end method

.method public static final synthetic access$getRectf$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;)Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->rectf:Landroid/graphics/RectF;

    return-object p0
.end method

.method public static final synthetic access$repeatOnUpdate(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;Lum/c;Lum/c;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->repeatOnUpdate(Lum/c;Lum/c;)V

    return-void
.end method

.method public static final synthetic access$setCurrentUpdater$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;Lum/c;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->currentUpdater:Lum/c;

    return-void
.end method

.method public static final synthetic access$setUpdaterChangedListener$p(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;Lum/c;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->updaterChangedListener:Lum/c;

    return-void
.end method

.method private final animateToFinalPosition(Landroid/graphics/RectF;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->anim:Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/anim/RectFAnimation;->animateToFinalPosition(Landroid/graphics/RectF;)V

    return-void
.end method

.method private final repeatOnUpdate(Lum/c;Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            "Lum/c;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->currentUpdater:Lum/c;

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->updaterChangedListener:Lum/c;

    invoke-interface {v0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->updaterChangedListener:Lum/c;

    :cond_0
    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->currentUpdater:Lum/c;

    return-void
.end method

.method public static synthetic repeatOnUpdate$default(Lcom/honeyspace/transition/delegate/TopTasksDrawManager;Lum/c;Lum/c;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    sget-object p2, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$repeatOnUpdate$1;->INSTANCE:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$repeatOnUpdate$1;

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->repeatOnUpdate(Lum/c;Lum/c;)V

    return-void
.end method

.method private final reset(Landroid/graphics/RectF;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->rectf:Landroid/graphics/RectF;

    invoke-virtual {p0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    return-void
.end method

.method private final setPosition(Landroid/graphics/RectF;)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->anim:Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-virtual {v0, p1}, Lcom/honeyspace/transition/anim/RectFAnimation;->animateToFinalPosition(Landroid/graphics/RectF;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->anim:Lcom/honeyspace/transition/anim/RectFAnimation;

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/RectFAnimation;->skipToEnd()V

    return-void
.end method
