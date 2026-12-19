.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic $child:Landroid/view/View;

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1$1$1;->$child:Landroid/view/View;

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Float;
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1$1$1;->$child:Landroid/view/View;

    const-string v1, "child"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getMeasuredRatio(Landroid/view/View;)F

    move-result v0

    iget-object v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1$1$1;->$child:Landroid/view/View;

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getScaleRatio(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/view/View;)F

    move-result p0

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1$1$1;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method
