.class public final Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/drag/DragAnimationOperator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->$$INSTANCE:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    :cond_0
    instance-of p1, p0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-eqz p1, :cond_1

    check-cast p0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    return-object p0

    :cond_1
    const/4 p1, 0x0

    if-eqz p0, :cond_2

    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_0

    :cond_2
    move-object p0, p1

    :goto_0
    if-nez p0, :cond_0

    return-object p1
.end method
