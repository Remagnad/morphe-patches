.class public final Lcom/honeyspace/ui/common/util/MotionEventUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/util/MotionEventUtils;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/util/MotionEventUtils;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/MotionEventUtils;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/MotionEventUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/MotionEventUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final isSPenButtonPressed(Landroid/view/MotionEvent;)Z
    .locals 2

    const-string p0, "<this>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getButtonState()I

    move-result p1

    and-int/lit8 p1, p1, 0x20

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    :cond_0
    return p0
.end method
